//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Simulates a team's sound ranging, which locates enemy guns firing
// (counter-battery) and the impacts of the team's own unobserved shells. Reports
// are less accurate than observation and share a systematic error for the round.
// Both become faster and more accurate the more a gun keeps firing.
//==============================================================================

class DHSoundRangingManager extends Actor
    dependson(DHVehicleWeapon)
    notplaceable;

const MAX_PENDING_REPORTS = 32; // Beyond this, the map is already full of reports, so new ones are dropped.

// Tracks how long an enemy gun has been firing from the same position, which makes its counter-battery reports faster
// and more accurate.
struct CounterBatteryPlot
{
    var DHVehicleWeapon VehicleWeapon;
    var Vector LastGunLocation; // The gun's true location at its last shot, used to detect it moving.
    var float Weight; // How many fixes the plot is effectively built from.
    var float LastShotTime;
};

// Tracks how long a gun has been firing into the same area, which makes its impact reports faster and more accurate.
struct Registration
{
    var DHVehicleWeapon VehicleWeapon;
    var Vector LastImpactLocation;
    var float LastImpactTime;
    var int RoundCount;
};

struct PendingReport
{
    var bool bIsCounterBattery;
    var Vector Location;
    var DHPlayerReplicationInfo Author;
    var float ReportTime;
};

// Settings for how loud a gun is, indexed by DHVehicleWeapon.ECounterBatteryReport.
struct ReportSizeValues
{
    var float CounterBatteryDeviationMeters; // Maximum random deviation of counter-battery reports.
    var float ImpactDeviationMeters; // Maximum random deviation of impact reports.
    var float NoiseWeight; // How much noise each shot adds to the noise level.
};

// Multipliers for the effect of the weather, indexed by DH_LevelInfo.EWeather.
struct WeatherEffect
{
    var float OffsetScale;
    var float DeviationScale;
    var float DelayScale;
    var float NoiseThresholdScale;
};

// The index of the team who will be notified of the sound ranging reports.
var int TeamIndex;

// Systematic error applied to every report for the round (e.g., uncorrected wind and survey errors).
var Vector TeamOffset;

var private int WeatherIndex;
// How much artillery fire there has been recently, as a count of shots weighted by their NoiseWeight. It has no unit,
// and decays over NoiseDecayTime from the value it had at NoiseLevelTimeSeconds.
var private float NoiseLevel;
var private float NoiseLevelTimeSeconds; // The Level.TimeSeconds when NoiseLevel was last updated.
var private array<CounterBatteryPlot> Plots;
var private array<Registration> Registrations;
var private array<PendingReport> PendingReports;

var config ReportSizeValues ReportSizes[4]; // Indexed by DHVehicleWeapon.ECounterBatteryReport.

var config float MaxTeamOffset; // [m]

// Report delays [s]. The delay shortens from the maximum to the minimum as a gun keeps firing.
var config Range ReportDelaySeconds;
var config int RoundsToMinDelay;

var config float RegistrationRadius; // [m] Impacts within this distance of the gun's previous impact keep its registration.
var config float RegisteredDeviationScale; // Deviation multiplier once a gun is fully plotted or registered.
var config float PlotFullResetDistance; // [m] A gun moving this far resets its plot. Shorter moves reduce the plot's weight.
var config float PlotTimeout; // [s] Plots and registrations are dropped if the gun stops firing for this long.

// Heavy artillery fire drowns out sound ranging. Above the threshold, reports start being dropped, with the chance
// growing until it reaches MaxNoiseDropChance at twice the threshold.
var config float NoiseDecayTime; // [s] How long it takes for noise to fade to about a third.
var config float NoiseThreshold; // In the same weighted shot count as NoiseLevel.
var config float MaxNoiseDropChance;

var config WeatherEffect WeatherEffects[3]; // Indexed by DH_LevelInfo.EWeather.

function PostBeginPlay()
{
    super.PostBeginPlay();

    WeatherIndex = GetWeatherIndex();
    RollTeamOffset();
    SetTimer(0.5, true);
}

// Modified to clear all sound ranging data and roll a new team offset for the new round.
function Reset()
{
    super.Reset();

    Plots.Length = 0;
    Registrations.Length = 0;
    PendingReports.Length = 0;
    NoiseLevel = 0.0;
    RollTeamOffset();
}

// Gets the level's weather as an index into the weather multiplier arrays.
function int GetWeatherIndex()
{
    local DH_LevelInfo LI;

    LI = Class'DH_LevelInfo'.static.GetInstance(Level);

    if (LI == none)
    {
        return 0; // WEATHER_Clear
    }

    return Clamp(int(LI.Weather), 0, arraycount(WeatherEffects) - 1);
}

function RollTeamOffset()
{
    TeamOffset = GetRandomOffset(MaxTeamOffset * WeatherEffects[WeatherIndex].OffsetScale);
}

// Gets a random offset, uniformly distributed within a circle of the given radius [m].
function Vector GetRandomOffset(float RadiusMeters)
{
    local Vector Offset;
    local float Distance, Theta;

    Distance = Class'DHUnits'.static.MetersToUnreal(RadiusMeters * Sqrt(FRand()));
    Theta = FRand() * Pi * 2;

    Offset.X = Cos(Theta) * Distance;
    Offset.Y = Sin(Theta) * Distance;

    return Offset;
}

// Gets the location that sound ranging would report for something at the true location.
function Vector GetReportLocation(Vector TrueLocation, float DeviationMeters)
{
    return TrueLocation + TeamOffset + GetRandomOffset(DeviationMeters);
}

// Gets how loud the weapon is, which indexes ReportSizes.
function DHVehicleWeapon.ECounterBatteryReport GetReportSize(DHVehicleWeapon VehicleWeapon)
{
    if (VehicleWeapon == none)
    {
        return CBR_Medium; // Fallback value, mainly for debugging.
    }

    return VehicleWeapon.CounterBatteryReport;
}

// Gets how far sound ranging is towards its fastest and most accurate, from 0 (first round) to 1.
function float GetProgress(float PriorRounds)
{
    return FMin(PriorRounds / float(Max(RoundsToMinDelay, 1)), 1.0);
}

function float GetReportDelay(float Progress)
{
    return Lerp(Progress, ReportDelaySeconds.Max, ReportDelaySeconds.Min) * WeatherEffects[WeatherIndex].DelayScale;
}

// Adds the noise of an artillery shot fired by either team.
function AddNoise(DHVehicleWeapon VehicleWeapon)
{
    NoiseLevel = GetNoiseLevel() + ReportSizes[GetReportSize(VehicleWeapon)].NoiseWeight;
    NoiseLevelTimeSeconds = Level.TimeSeconds;
}

// Gets the noise level, decayed to the current time.
function float GetNoiseLevel()
{
    return NoiseLevel * Exp(-(Level.TimeSeconds - NoiseLevelTimeSeconds) / FMax(NoiseDecayTime, 1.0));
}

// Randomly determines whether a sound is lost in the noise of other artillery fire.
function bool IsDrownedOut()
{
    local float Threshold;

    Threshold = NoiseThreshold * WeatherEffects[WeatherIndex].NoiseThresholdScale;

    if (Threshold <= 0.0)
    {
        return false;
    }

    return FRand() < FMin((GetNoiseLevel() - Threshold) / Threshold, MaxNoiseDropChance);
}

// Queues a counter-battery report for an enemy gun that has fired, and updates its plot.
function OnArtilleryFired(DHVehicleWeapon VehicleWeapon, Vector GunLocation)
{
    local PendingReport Report;
    local DHVehicleWeapon.ECounterBatteryReport ReportSize;
    local float Progress, DeviationMeters;

    ReportSize = GetReportSize(VehicleWeapon);

    if (VehicleWeapon == none || ReportSize == CBR_None || IsDrownedOut())
    {
        return;
    }

    Progress = GetProgress(UpdatePlot(VehicleWeapon, GunLocation));
    DeviationMeters = ReportSizes[ReportSize].CounterBatteryDeviationMeters
        * WeatherEffects[WeatherIndex].DeviationScale;
    DeviationMeters *= Lerp(Progress, 1.0, RegisteredDeviationScale);

    Report.bIsCounterBattery = true;
    Report.Location = GetReportLocation(GunLocation, DeviationMeters);
    Report.ReportTime = Level.TimeSeconds + GetReportDelay(Progress);

    QueueReport(Report);
}

// Adds a report to be sent once its delay has elapsed, unless too many are already waiting.
function QueueReport(PendingReport Report)
{
    if (PendingReports.Length >= MAX_PENDING_REPORTS)
    {
        return;
    }

    PendingReports[PendingReports.Length] = Report;
}

// Gets the index of the gun's plot, or -1 if it has none.
function int GetPlotIndex(DHVehicleWeapon VehicleWeapon)
{
    local int i;

    for (i = 0; i < Plots.Length; ++i)
    {
        if (Plots[i].VehicleWeapon == VehicleWeapon)
        {
            return i;
        }
    }

    return -1;
}

// Adds a fix to the gun's plot and returns the plot's weight before the fix.
function float UpdatePlot(DHVehicleWeapon VehicleWeapon, Vector GunLocation)
{
    local CounterBatteryPlot NewPlot;
    local Vector Delta;
    local float MoveDistance, PriorWeight;
    local int i;

    i = GetPlotIndex(VehicleWeapon);

    if (i != -1)
    {
        Delta = GunLocation - Plots[i].LastGunLocation;
        Delta.Z = 0.0;
        MoveDistance = Class'DHUnits'.static.UnrealToMeters(VSize(Delta));
        Plots[i].Weight *= FMax(1.0 - (MoveDistance / FMax(PlotFullResetDistance, 1.0)), 0.0);
    }
    else
    {
        i = Plots.Length;
        NewPlot.VehicleWeapon = VehicleWeapon;
        Plots[i] = NewPlot;
    }

    PriorWeight = Plots[i].Weight;
    Plots[i].Weight = PriorWeight + 1.0;
    Plots[i].LastGunLocation = GunLocation;
    Plots[i].LastShotTime = Level.TimeSeconds;

    return PriorWeight;
}

// Queues a report for an unobserved impact of this team's artillery.
function OnArtilleryImpact(DHVehicleWeapon VehicleWeapon, DHPlayerReplicationInfo Author, Vector HitLocation)
{
    local PendingReport Report;
    local DHVehicleWeapon.ECounterBatteryReport ReportSize;
    local float Progress, DeviationMeters;

    ReportSize = GetReportSize(VehicleWeapon);

    if (ReportSize == CBR_None || IsDrownedOut())
    {
        return;
    }

    Progress = GetProgress(float(UpdateRegistration(VehicleWeapon, HitLocation)));
    DeviationMeters = ReportSizes[ReportSize].ImpactDeviationMeters * WeatherEffects[WeatherIndex].DeviationScale;
    DeviationMeters *= Lerp(Progress, 1.0, RegisteredDeviationScale);

    Report.Location = GetReportLocation(HitLocation, DeviationMeters);
    Report.Author = Author;
    Report.ReportTime = Level.TimeSeconds + GetReportDelay(Progress);

    QueueReport(Report);
}

// Updates the gun's registration with a new impact and returns how many prior rounds it had registered in the area.
function int UpdateRegistration(DHVehicleWeapon VehicleWeapon, Vector HitLocation)
{
    local Registration NewRegistration;
    local Vector Delta;
    local int i, PriorRoundCount;

    if (VehicleWeapon == none)
    {
        return 0;
    }

    // Find the gun's registration, removing any that have gone stale along the way.
    for (i = Registrations.Length - 1; i >= 0; --i)
    {
        if (Registrations[i].VehicleWeapon == none || Level.TimeSeconds - Registrations[i].LastImpactTime > PlotTimeout)
        {
            Registrations.Remove(i, 1);
            continue;
        }

        if (Registrations[i].VehicleWeapon == VehicleWeapon)
        {
            break;
        }
    }

    if (i < 0)
    {
        i = Registrations.Length;
        NewRegistration.VehicleWeapon = VehicleWeapon;
        Registrations[i] = NewRegistration;
    }
    else
    {
        Delta = HitLocation - Registrations[i].LastImpactLocation;
        Delta.Z = 0.0;

        if (VSize(Delta) <= Class'DHUnits'.static.MetersToUnreal(RegistrationRadius))
        {
            PriorRoundCount = Registrations[i].RoundCount;
        }
    }

    Registrations[i].LastImpactLocation = HitLocation;
    Registrations[i].LastImpactTime = Level.TimeSeconds;
    Registrations[i].RoundCount = PriorRoundCount + 1;

    return PriorRoundCount;
}

// Sends any reports whose delay has elapsed and drops plots that have gone stale.
function Timer()
{
    local int i;

    for (i = PendingReports.Length - 1; i >= 0; --i)
    {
        if (Level.TimeSeconds < PendingReports[i].ReportTime)
        {
            continue;
        }

        SendReport(PendingReports[i]);
        PendingReports.Remove(i, 1);
    }

    for (i = Plots.Length - 1; i >= 0; --i)
    {
        if (Plots[i].VehicleWeapon == none || Level.TimeSeconds - Plots[i].LastShotTime > PlotTimeout)
        {
            Plots.Remove(i, 1);
        }
    }
}

// Marks the report on the map. Counter-battery reports go to the whole team. Impact
// reports go to the gunner who fired, and to all squad leaders and radiomen.
function SendReport(PendingReport Report)
{
    local Controller C;
    local DHPlayer PC;
    local class<DHMapMarker> MarkerClass;

    if (Report.bIsCounterBattery)
    {
        MarkerClass = Class'DHMapMarker_CounterBattery';
    }
    else
    {
        MarkerClass = Class'DHMapMarker_SoundRangedHit';
    }

    for (C = Level.ControllerList; C != none; C = C.NextController)
    {
        PC = DHPlayer(C);

        if (PC != none
            && PC.GetTeamNum() == TeamIndex
            && (Report.bIsCounterBattery
                || PC.PlayerReplicationInfo == Report.Author
                || PC.IsSLorASL()
                || PC.IsRadioman()))
        {
            PC.ClientAddPersonalMapMarker(MarkerClass, Report.Location, Report.Author);
        }
    }
}

defaultproperties
{
    RemoteRole=ROLE_None

    ReportSizes(0)=(CounterBatteryDeviationMeters=0.0,ImpactDeviationMeters=0.0,NoiseWeight=0.0) // CBR_None
    ReportSizes(1)=(CounterBatteryDeviationMeters=100.0,ImpactDeviationMeters=125.0,NoiseWeight=0.5) // CBR_Small
    ReportSizes(2)=(CounterBatteryDeviationMeters=74.0,ImpactDeviationMeters=100.0,NoiseWeight=1.0) // CBR_Medium
    ReportSizes(3)=(CounterBatteryDeviationMeters=50.0,ImpactDeviationMeters=70.0,NoiseWeight=1.5) // CBR_Large

    MaxTeamOffset=15.0

    ReportDelaySeconds=(Min=4.0,Max=15.0)
    RoundsToMinDelay=8

    RegistrationRadius=150.0
    RegisteredDeviationScale=0.5
    PlotFullResetDistance=150.0
    PlotTimeout=120.0

    NoiseDecayTime=10.0
    NoiseThreshold=6.0
    MaxNoiseDropChance=0.9

    WeatherEffects(0)=(OffsetScale=1.0,DeviationScale=1.0,DelayScale=1.0,NoiseThresholdScale=1.0) // Clear
    WeatherEffects(1)=(OffsetScale=1.75,DeviationScale=1.5,DelayScale=1.25,NoiseThresholdScale=0.75) // Rainy
    WeatherEffects(2)=(OffsetScale=1.25,DeviationScale=1.25,DelayScale=1.0,NoiseThresholdScale=1.0) // Snowy
}
