//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Simulates a team's sound ranging, which locates enemy guns firing
// (counter-battery) and the impacts of the team's own unobserved shells. Reports
// are less accurate than observation and share a systematic error for the round.
//==============================================================================

class DHSoundRangingManager extends Actor
    dependson(DHVehicleWeapon)
    notplaceable;

// Tracks how long a gun has been firing into the same area, which shortens the report delay.
struct Registration
{
    var DHVehicleWeapon VehicleWeapon;
    var Vector LastImpactLocation;
    var float LastImpactTime;
    var int RoundCount;
};

struct PendingImpactReport
{
    var Vector Location;
    var DHPlayerReplicationInfo Author;
    var float ReportTime;
};

// The index of the team who will be notified of the sound ranging reports.
var int TeamIndex;

// Systematic error applied to every report for the round (e.g., uncorrected wind and survey errors).
var Vector TeamOffset;

var private int WeatherIndex;
var private array<Registration> Registrations;
var private array<PendingImpactReport> PendingImpactReports;

// Maximum random deviations [m], indexed by ECounterBatteryReport.
var config float CounterBatteryDeviations[4];
var config float ImpactDeviations[4];

var config float MaxTeamOffset; // [m]

// Impact report delays [s]. The delay shortens as a gun keeps firing into the same area.
var config float ImpactReportDelayMax;
var config float ImpactReportDelayMin;
var config int ImpactRoundsToMinDelay;

var config float RegistrationRadius; // [m] Impacts within this distance of the gun's previous impact keep its registration.
var config float RegistrationTimeout; // [s] Registration is lost if the gun stops firing for this long.

// Multipliers indexed by DH_LevelInfo.EWeather.
var config float WeatherOffsetScales[3];
var config float WeatherDeviationScales[3];
var config float WeatherDelayScales[3];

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

    Registrations.Length = 0;
    PendingImpactReports.Length = 0;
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
    return TrueLocation + TeamOffset + GetRandomOffset(DeviationMeters * WeatherDeviationScales[WeatherIndex]);
}

// Gets how loud the weapon is, which also indexes the deviation arrays.
function DHVehicleWeapon.ECounterBatteryReport GetReportSize(class<DHVehicleWeapon> VehicleWeaponClass)
{
    if (VehicleWeaponClass == none)
    {
        return CBR_Medium; // Fallback value, mainly for debugging.
    }

    return VehicleWeaponClass.default.CounterBatteryReport;
}

function OnArtilleryFired(class<DHVehicleWeapon> VehicleWeaponClass, Vector WorldLocation)
{
    local Controller C;
    local DHPlayer PC;
    local Vector MarkerLocation;

    MarkerLocation = GetReportLocation(WorldLocation, CounterBatteryDeviations[GetReportSize(VehicleWeaponClass)]);

    for (C = Level.ControllerList; C != none; C = C.NextController)
    {
        PC = DHPlayer(C);

        if (PC == none || PC.GetTeamNum() != TeamIndex)
        {
            continue;
        }

        PC.ClientAddPersonalMapMarker(Class'DHMapMarker_CounterBattery', MarkerLocation);
    }
}

// Queues a report for an unobserved impact of this team's artillery.
function OnArtilleryImpact(DHVehicleWeapon VehicleWeapon, DHPlayerReplicationInfo Author, Vector HitLocation)
{
    local PendingImpactReport Report;
    local class<DHVehicleWeapon> VehicleWeaponClass;
    local DHVehicleWeapon.ECounterBatteryReport ReportSize;
    local float Delay, Progress;

    if (VehicleWeapon != none)
    {
        VehicleWeaponClass = VehicleWeapon.Class;
    }

    ReportSize = GetReportSize(VehicleWeaponClass);

    if (ReportSize == CBR_None)
    {
        return;
    }

    Progress = FMin(float(UpdateRegistration(VehicleWeapon, HitLocation)) / float(Max(ImpactRoundsToMinDelay, 1)), 1.0);
    Delay = ImpactReportDelayMax - ((ImpactReportDelayMax - ImpactReportDelayMin) * Progress);

    Report.Location = GetReportLocation(HitLocation, ImpactDeviations[ReportSize]);
    Report.Author = Author;
    Report.ReportTime = Level.TimeSeconds + (Delay * WeatherDelayScales[WeatherIndex]);

    PendingImpactReports[PendingImpactReports.Length] = Report;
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
            || Level.TimeSeconds - Registrations[i].LastImpactTime > RegistrationTimeout)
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

// Sends any impact reports whose delay has elapsed.
function Timer()
{
    local int i;

    for (i = PendingImpactReports.Length - 1; i >= 0; --i)
    {
        if (Level.TimeSeconds < PendingImpactReports[i].ReportTime)
        {
            continue;
        }

        SendImpactReport(PendingImpactReports[i].Location, PendingImpactReports[i].Author);
        PendingImpactReports.Remove(i, 1);
    }
}

// Sends an impact report to the gunner who fired it, and to all squad leaders and radiomen on the team.
function SendImpactReport(Vector Location, DHPlayerReplicationInfo Author)
{
    local Controller C;
    local DHPlayer PC;

    for (C = Level.ControllerList; C != none; C = C.NextController)
    {
        PC = DHPlayer(C);

        if (PC == none || PC.GetTeamNum() != TeamIndex)
        {
            continue;
        }

        if (PC.PlayerReplicationInfo != Author && !PC.IsSLorASL() && !PC.IsRadioman())
        {
            continue;
        }

        PC.ClientAddPersonalMapMarker(Class'DHMapMarker_SoundRangedHit', Location, Author);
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

    ImpactReportDelayMax=15.0
    ImpactReportDelayMin=4.0
    ImpactRoundsToMinDelay=4

    RegistrationRadius=150.0
    RegistrationTimeout=120.0

    // Clear
    WeatherOffsetScales(0)=1.0
    WeatherDeviationScales(0)=1.0
    WeatherDelayScales(0)=1.0

    // Rainy
    WeatherOffsetScales(1)=1.75
    WeatherDeviationScales(1)=1.5
    WeatherDelayScales(1)=1.25

    // Snowy
    WeatherOffsetScales(2)=1.25
    WeatherDeviationScales(2)=1.25
    WeatherDelayScales(2)=1.0
}
