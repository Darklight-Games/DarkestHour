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

// Tracks how long an enemy gun has been firing from the same position, which makes its counter-battery reports faster.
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

// The index of the team who will be notified of the sound ranging reports.
var int TeamIndex;

// Systematic error applied to every report for the round (e.g., uncorrected wind and survey errors).
var Vector TeamOffset;

var private int WeatherIndex;
var private float NoiseLevel; // How much artillery fire there has been recently, as of NoiseTime.
var private float NoiseTime;
var private array<CounterBatteryPlot> Plots;
var private array<Registration> Registrations;
var private array<PendingReport> PendingReports;

// Maximum random deviations [m], indexed by ECounterBatteryReport.
var config float CounterBatteryDeviations[4];
var config float ImpactDeviations[4];

var config float MaxTeamOffset; // [m]

// Report delays [s]. The delay shortens as a gun keeps firing.
var config float ReportDelayMax;
var config float ReportDelayMin;
var config int RoundsToMinDelay;

var config float RegistrationRadius; // [m] Impacts within this distance of the gun's previous impact keep its registration.
var config float RegisteredDeviationScale; // Impact deviation multiplier once a gun is fully registered.
var config float PlotFullResetDistance; // [m] A gun moving this far resets its plot. Shorter moves reduce the plot's weight.
var config float PlotTimeout; // [s] Plots and registrations are dropped if the gun stops firing for this long.

// Heavy artillery fire drowns out sound ranging. Above the threshold, reports start being dropped, with the chance
// growing until it reaches MaxNoiseDropChance at twice the threshold.
var config float NoiseWeights[4]; // How much noise each shot adds, indexed by ECounterBatteryReport.
var config float NoiseDecayTime; // [s] How long it takes for noise to fade to about a third.
var config float NoiseThreshold;
var config float MaxNoiseDropChance;

// Multipliers indexed by DH_LevelInfo.EWeather.
var config float WeatherOffsetScales[3];
var config float WeatherDeviationScales[3];
var config float WeatherDelayScales[3];
var config float WeatherNoiseThresholdScales[3];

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

    return Clamp(int(LI.Weather), 0, arraycount(WeatherOffsetScales) - 1);
}

function RollTeamOffset()
{
    TeamOffset = GetRandomOffset(MaxTeamOffset * WeatherOffsetScales[WeatherIndex]);
}

// Gets a random horizontal offset, uniformly distributed within a circle of the given radius.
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

// Gets how loud the weapon is, which also indexes the deviation arrays.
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
    return Lerp(Progress, ReportDelayMax, ReportDelayMin) * WeatherDelayScales[WeatherIndex];
}

// Adds the noise of an artillery shot fired by either team.
function AddNoise(DHVehicleWeapon VehicleWeapon)
{
    NoiseLevel = GetNoiseLevel() + NoiseWeights[GetReportSize(VehicleWeapon)];
    NoiseTime = Level.TimeSeconds;
}

function float GetNoiseLevel()
{
    return NoiseLevel * Exp(-(Level.TimeSeconds - NoiseTime) / FMax(NoiseDecayTime, 1.0));
}

// Randomly determines whether a sound is lost in the noise of other artillery fire.
function bool IsDrownedOut()
{
    local float Threshold;

    Threshold = NoiseThreshold * WeatherNoiseThresholdScales[WeatherIndex];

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
    local float DeviationMeters;

    ReportSize = GetReportSize(VehicleWeapon);

    if (VehicleWeapon == none || ReportSize == CBR_None || IsDrownedOut())
    {
        return;
    }

    DeviationMeters = CounterBatteryDeviations[ReportSize] * WeatherDeviationScales[WeatherIndex];

    Report.bIsCounterBattery = true;
    Report.Location = GetReportLocation(GunLocation, DeviationMeters);
    Report.ReportTime = Level.TimeSeconds + GetReportDelay(GetProgress(UpdatePlot(VehicleWeapon, GunLocation)));

    PendingReports[PendingReports.Length] = Report;
}

// Adds a fix to the gun's plot and returns the plot's weight before the fix.
function float UpdatePlot(DHVehicleWeapon VehicleWeapon, Vector GunLocation)
{
    local CounterBatteryPlot NewPlot;
    local Vector Delta;
    local float MoveDistance, PriorWeight;
    local int i;

    for (i = 0; i < Plots.Length; ++i)
    {
        if (Plots[i].VehicleWeapon == VehicleWeapon)
        {
            break;
        }
    }

    if (i < Plots.Length)
    {
        Delta = GunLocation - Plots[i].LastGunLocation;
        Delta.Z = 0.0;
        MoveDistance = Class'DHUnits'.static.UnrealToMeters(VSize(Delta));
        Plots[i].Weight *= FMax(1.0 - (MoveDistance / FMax(PlotFullResetDistance, 1.0)), 0.0);
    }
    else
    {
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
    DeviationMeters = ImpactDeviations[ReportSize] * WeatherDeviationScales[WeatherIndex];
    DeviationMeters *= Lerp(Progress, 1.0, RegisteredDeviationScale);

    Report.Location = GetReportLocation(HitLocation, DeviationMeters);
    Report.Author = Author;
    Report.ReportTime = Level.TimeSeconds + GetReportDelay(Progress);

    PendingReports[PendingReports.Length] = Report;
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
        if (Registrations[i].VehicleWeapon == none
            || Level.TimeSeconds - Registrations[i].LastImpactTime > PlotTimeout)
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

        if (PC == none || PC.GetTeamNum() != TeamIndex)
        {
            continue;
        }

        if (!Report.bIsCounterBattery
            && PC.PlayerReplicationInfo != Report.Author
            && !PC.IsSLorASL()
            && !PC.IsRadioman())
        {
            continue;
        }

        PC.ClientAddPersonalMapMarker(MarkerClass, Report.Location, Report.Author);
    }
}

defaultproperties
{
    RemoteRole=ROLE_None

    CounterBatteryDeviations(0)=0.0
    CounterBatteryDeviations(1)=50.0
    CounterBatteryDeviations(2)=37.0
    CounterBatteryDeviations(3)=25.0

    ImpactDeviations(0)=0.0
    ImpactDeviations(1)=75.0
    ImpactDeviations(2)=50.0
    ImpactDeviations(3)=35.0

    MaxTeamOffset=15.0

    ReportDelayMax=15.0
    ReportDelayMin=4.0
    RoundsToMinDelay=4

    RegistrationRadius=150.0
    RegisteredDeviationScale=0.5
    PlotFullResetDistance=150.0
    PlotTimeout=120.0

    NoiseWeights(0)=0.0
    NoiseWeights(1)=0.5
    NoiseWeights(2)=1.0
    NoiseWeights(3)=1.5
    NoiseDecayTime=10.0
    NoiseThreshold=6.0
    MaxNoiseDropChance=0.9

    // Clear
    WeatherOffsetScales(0)=1.0
    WeatherDeviationScales(0)=1.0
    WeatherDelayScales(0)=1.0
    WeatherNoiseThresholdScales(0)=1.0

    // Rainy
    WeatherOffsetScales(1)=1.75
    WeatherDeviationScales(1)=1.5
    WeatherDelayScales(1)=1.25
    WeatherNoiseThresholdScales(1)=0.75

    // Snowy
    WeatherOffsetScales(2)=1.25
    WeatherDeviationScales(2)=1.25
    WeatherDelayScales(2)=1.0
    WeatherNoiseThresholdScales(2)=1.0
}
