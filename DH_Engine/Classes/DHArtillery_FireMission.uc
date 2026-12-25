//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Fires one mission of a support package at its location: salvoes of one
// shell per gun, until the mission's shells are spent.
//==============================================================================

class DHArtillery_FireMission extends DHArtillery
    dependson(DHArtilleryMission);

var class<DHArtilleryShell> ShellClass;
var class<DHArtilleryMunition> MunitionClass;
var class<DHArtilleryMission> MissionClass;
var DHArtilleryMission.ESheaf Sheaf;
var Vector LineDirection; // A unit vector along the guns' line.
var Vector FireDirection; // A unit vector along the line of fire, towards the mark.
var Vector AdvanceDirection; // A unit vector across the guns' line, the way a barrage advances.
var int GunCount; // The guns firing, from every battery.
var int BatteryGunCount; // The guns in each battery.
var array<Vector> BatteryOffsets; // How far each battery's centre of impact falls from the mark.
var bool bFillsMarkedLine; // Whether every gun, from every battery, is spread evenly along the marked line.
var DHArtilleryMission.SFirePattern Pattern; // What the mission's aim points are worked out from.
var int SalvoGunCount; // How many of the guns fire in each salvo.
var int RoundCount; // The shells the mission fires.
var float RangeError; // The probable errors, in Unreal units.
var float DeflectionError;

// What the package's cooldown is worked out from, so a cancelled mission can shorten it.
var class<DHArtilleryPackage> FiringPackageClass;
var int FiringPackageBatteryCount; // The package's own batteries, not those its scale adds.
var float CooldownMultiplier;
var int ArtilleryTypeIndex;
var int RequestElapsedTime;
var bool bIsLargeMission;

var int ShellCounter; // The number of shells fired so far in the current salvo.
var int RoundsFired; // The number of shells fired so far in the mission.

var DHArtilleryShell LastSpawnedShell;

var DHGameReplicationInfo GRI;

// The area the mission aims at, drawn on the team's map as a target was drawn on a fire plan trace:
// a circle for a point target, or a rectangle for one along a marked line, with the lines a
// barrage lifts through. Sizes are in Unreal units, without the shells' burst radius.
var Vector FootprintCentre;
var int FootprintYaw; // The way the guns' line runs. Replicated vectors are rounded, so it isn't a unit vector.
var float FootprintHalfLength; // For a circle, its radius.
var float FootprintHalfDepth;
var float FootprintPadding; // The burst radius drawn around the aim points.
var bool bIsFootprintCircle;
var byte FootprintLiftLineCount;

replication
{
    reliable if (bNetDirty && Role == ROLE_Authority)
        FootprintCentre, FootprintYaw, FootprintHalfLength, FootprintHalfDepth, FootprintPadding, bIsFootprintCircle,
        FootprintLiftLineCount;
}

function PostBeginPlay()
{
    super.PostBeginPlay();

    if (Level.Game != none)
    {
        GRI = DHGameReplicationInfo(Level.Game.GameReplicationInfo);
    }

    if (GRI == none)
    {
        Destroy();
    }
}

// Starts a requested fire mission of a number of shells. Destroys this actor if the mission
// can't fire the requested munition.
function StartFireMission(
    DHArtilleryRequest Request,
    class<DHArtilleryPackage> PackageClass,
    int NewRoundCount,
    float DispersionMultiplier,
    int DelaySeconds
    )
{
    local float Delay, MaxSalvoDuration, MinInterval, MaxInterval;
    local int SalvoCount;
    local Vector FireFromLocation, SightDirection;
    local float BatteryError, LineLength;
    local int i, BatteryCount;

    if (Request == none
        || Request.MissionClass == none
        || !Request.MissionClass.static.CanFire(PackageClass, Request.MunitionIndex))
    {
        Warn("Package" @ PackageClass @ "can't fire the requested mission.");
        Destroy();
        return;
    }

    FiringPackageClass = PackageClass;
    FiringPackageBatteryCount = GRI.GetArtilleryBatteryCount(Request.ArtilleryTypeIndex);
    CooldownMultiplier = Request.MissionClass.default.CooldownMultiplier
        * Request.ScaleClass.default.CooldownMultiplier;
    ArtilleryTypeIndex = Request.ArtilleryTypeIndex;
    RequestElapsedTime = GRI.ElapsedTime;
    bIsLargeMission = Request.ScaleClass.static.IsLarge();

    ShellClass = PackageClass.default.Munitions[Request.MunitionIndex].ShellClass;
    MunitionClass = PackageClass.default.Munitions[Request.MunitionIndex].MunitionClass;
    MissionClass = Request.MissionClass;
    Sheaf = Request.Sheaf;

    if (!PackageClass.default.bHasSheaf)
    {
        Sheaf = SHEAF_Converged;
    }

    BatteryGunCount = Max(1, PackageClass.default.GunCount);
    GunCount = BatteryGunCount
        * Request.ScaleClass.static.GetBatteryCount(
            GRI.GetArtilleryBatteryCount(Request.ArtilleryTypeIndex),
            Request.BatteryCount
            );
    SalvoGunCount = Clamp(MissionClass.static.GetSalvoGunCount(GunCount), 1, GunCount);
    RoundCount = Max(1, NewRoundCount);
    SalvoCount = (RoundCount + SalvoGunCount - 1) / SalvoGunCount;
    RangeError = Class'DHUnits'.static.MetersToUnreal(PackageClass.default.RangeErrorMeters) * DispersionMultiplier;
    DeflectionError = Class'DHUnits'.static.MetersToUnreal(PackageClass.default.DeflectionErrorMeters)
        * DispersionMultiplier;
    Delay = DelaySeconds
        * MissionClass.default.DelayMultiplier
        * Request.ScaleClass.default.DelayMultiplier
        * (0.85 + (FRand() * 0.3));

    // A scheduled mission lands when the caller chose, and can't be called off.
    if (MissionClass.default.bIsScheduled)
    {
        Delay = MissionClass.static.ClampSchedule(Request.ScheduleSeconds);
        bCanBeCancelled = false;
    }

    // The line of fire is taken as coming from the team's side of the map, or failing that from the
    // observer, or failing both from a random direction.
    if ((!GRI.GetTeamSideLocation(TeamIndex, FireFromLocation)
            || !GetDirectionToMark(FireFromLocation, FireDirection))
        && !GetDirectionToMark(Request.ObserverLocation, FireDirection))
    {
        FireDirection = Vector(RotRand());
        FireDirection.Z = 0.0;
        FireDirection = Normal(FireDirection);
    }

    // The guns' line follows the caller's marked line if the mission uses one. Otherwise it runs
    // across the line of fire, or across the observer's line of sight if the mission asks for it.
    LineDirection = FireDirection cross vect(0.0, 0.0, 1.0);

    if (MissionClass.default.bUsesMarkedLine && Request.LineDirection != vect(0.0, 0.0, 0.0))
    {
        LineDirection = Normal(Request.LineDirection);
    }
    else if (MissionClass.default.bIsAcrossLineOfSight && GetDirectionToMark(Request.ObserverLocation, SightDirection))
    {
        LineDirection = SightDirection cross vect(0.0, 0.0, 1.0);
    }

    // Forward is the way the caller set across their marked line. Otherwise it's away from the
    // observer, or if their position is unknown or they look along the line, along the line of
    // fire. Failing all of those, either side will do.
    if (!(MissionClass.default.bUsesMarkedLine
            && Request.LineDirection != vect(0.0, 0.0, 0.0)
            && GetDirectionAcrossLine(Request.AdvanceDirection, AdvanceDirection))
        && !(GetDirectionToMark(Request.ObserverLocation, SightDirection)
            && GetDirectionAcrossLine(SightDirection, AdvanceDirection))
        && !GetDirectionAcrossLine(FireDirection, AdvanceDirection))
    {
        AdvanceDirection = LineDirection cross vect(0.0, 0.0, 1.0);
    }

    // A mission laid along a marked line spreads every gun, from every battery, evenly along it, as
    // a troop's guns were spread across its lane. A short line closes the guns up, and a long one
    // is cut short to what they can fill at their normal spacing, and to the longest a caller can
    // mark. Otherwise each battery fires its own pattern at its normal spacing.
    BatteryCount = GunCount / BatteryGunCount;
    Pattern.GunSpacing = MissionClass.static.GetGunSpacing(Sheaf, ShellClass);
    LineLength = MissionClass.static.GetLineLength(Request.LineLength, GunCount, Sheaf, ShellClass, SalvoCount);
    bFillsMarkedLine = MissionClass.default.bUsesMarkedLine
        && Request.LineDirection != vect(0.0, 0.0, 0.0)
        && LineLength > 0.0;

    if (bFillsMarkedLine)
    {
        Pattern.SweepCount = MissionClass.static.GetSweepCount(
            Request.LineLength, GunCount, Sheaf, ShellClass, SalvoCount
            );
        Pattern.GunSpacing = LineLength / GunCount;
        Pattern.LineLength = LineLength;
    }

    // The depth the caller marked goes with their line.
    if (MissionClass.default.bUsesMarkedLine && Request.LineDirection != vect(0.0, 0.0, 0.0))
    {
        Pattern.Depth = Request.Depth;
    }

    Pattern.SalvoCount = SalvoCount;
    Pattern.LineDirection = LineDirection;
    Pattern.AdvanceDirection = AdvanceDirection;
    Pattern.ShellClass = ShellClass;
    Pattern.Seed = Rand(0x7FFFFFFF);

    // With more than one battery, each one's centre of impact scatters from the mark, as the
    // batteries of a regiment's concentration did. On a marked line they only scatter in range,
    // as the line already places them.
    for (i = 0; i < BatteryCount; ++i)
    {
        BatteryOffsets[i] = vect(0.0, 0.0, 0.0);

        if (BatteryCount > 1)
        {
            BatteryError = Class'DHUnits'.static.MetersToUnreal(Request.ScaleClass.default.BatteryErrorMeters);
            BatteryOffsets[i] = FireDirection * GetRandomError(BatteryError);

            if (!bFillsMarkedLine)
            {
                BatteryOffsets[i] += (FireDirection cross vect(0.0, 0.0, 1.0)) * GetRandomError(BatteryError);
            }
        }
    }

    SetFootprint(!(MissionClass.default.bUsesMarkedLine && Request.LineDirection != vect(0.0, 0.0, 0.0)), SalvoCount);

    // A minimum avoids setting a null timer.
    SetTimer(FMax(Delay, 1.0), false);

    // A fail-safe in case the sequence of timers is interrupted, which would leave the mission
    // live and stop the team from calling more. It lasts as long as the longest possible mission.
    MaxSalvoDuration = GetMaxShellInterval() * (SalvoGunCount - 1);
    LifeSpan = Delay + (SalvoCount * MaxSalvoDuration) + 1.0;

    for (i = 1; i < SalvoCount; ++i)
    {
        MissionClass.static.GetSalvoInterval(ShellClass, i, MinInterval, MaxInterval);
        LifeSpan += MaxInterval;
    }
}

// Gets a level unit vector from a location to the mark. Returns false if the location is unknown
// (zero) or on the mark.
function bool GetDirectionToMark(Vector FromLocation, out Vector Direction)
{
    if (FromLocation == vect(0.0, 0.0, 0.0))
    {
        return false;
    }

    Direction = Location - FromLocation;
    Direction.Z = 0.0;

    if (VSize(Direction) < 1.0)
    {
        return false;
    }

    Direction = Normal(Direction);

    return true;
}

// Returns the longest time between the shells of a salvo: 1.5 seconds for one battery, shorter for
// more, so a large salvo still lands together. Ragged salvoes shorten it less, so they land over a
// few seconds.
function float GetMaxShellInterval()
{
    local float Spread;

    Spread = float(BatteryGunCount) / GunCount;

    if (MissionClass.default.bHasRaggedSalvoes)
    {
        Spread = Sqrt(Spread);
    }

    return FMax(0.05, 1.5 * MissionClass.default.ShellIntervalMultiplier * Spread);
}

// Works out the area the mission aims at from every shell's aim point: the circle around them for a
// point target, or the rectangle along the guns' line for a marked one.
function SetFootprint(bool bIsPointTarget, int SalvoCount)
{
    local Vector Offset, MinOffset, MaxOffset;
    local float Along, Across;
    local int i;

    bIsFootprintCircle = bIsPointTarget;
    FootprintYaw = Rotator(LineDirection).Yaw;
    FootprintLiftLineCount = Min(255, MissionClass.static.GetLiftLineCount(SalvoCount, ShellClass));
    FootprintPadding = FMin(
        ShellClass.default.DamageRadius,
        Class'DHUnits'.static.MetersToUnreal(MissionClass.default.MaxBurstRadiusMeters)
        );

    if (MissionClass.static.GetScatterArea(Pattern, FootprintHalfLength, FootprintHalfDepth))
    {
        FootprintCentre = Location;
        return;
    }

    MinOffset = vect(1.0, 1.0, 0.0) * 1000000.0;
    MaxOffset = -MinOffset;

    for (i = 0; i < RoundCount; ++i)
    {
        Offset = GetAimOffset(i / SalvoGunCount, i);
        Along = Offset dot LineDirection;
        Across = Offset dot AdvanceDirection;
        MinOffset.X = FMin(MinOffset.X, Along);
        MinOffset.Y = FMin(MinOffset.Y, Across);
        MaxOffset.X = FMax(MaxOffset.X, Along);
        MaxOffset.Y = FMax(MaxOffset.Y, Across);
    }

    FootprintCentre = Location
        + (LineDirection * ((MinOffset.X + MaxOffset.X) * 0.5))
        + (AdvanceDirection * ((MinOffset.Y + MaxOffset.Y) * 0.5));
    FootprintHalfLength = (MaxOffset.X - MinOffset.X) * 0.5;
    FootprintHalfDepth = (MaxOffset.Y - MinOffset.Y) * 0.5;

    if (!bIsFootprintCircle)
    {
        return;
    }

    FootprintHalfLength = 0.0;

    for (i = 0; i < RoundCount; ++i)
    {
        Offset = Location + GetAimOffset(i / SalvoGunCount, i) - FootprintCentre;
        Offset.Z = 0.0;
        FootprintHalfLength = FMax(FootprintHalfLength, VSize(Offset));
    }
}

// Gets the strokes that draw the mission's footprint on the map, as pairs of world locations.
simulated function GetFootprintLines(out array<Vector> Points)
{
    local Vector Along, Across, Offset, Direction;
    local float Radius;
    local int i;

    const CIRCLE_SEGMENT_COUNT = 24;

    if (bIsFootprintCircle)
    {
        Radius = FootprintHalfLength + FootprintPadding;

        for (i = 0; i < CIRCLE_SEGMENT_COUNT; ++i)
        {
            Points[Points.Length] = FootprintCentre
                + Vector(rot(0, 1, 0) * (65536.0 * i / CIRCLE_SEGMENT_COUNT)) * Radius;
            Points[Points.Length] = FootprintCentre
                + Vector(rot(0, 1, 0) * (65536.0 * (i + 1) / CIRCLE_SEGMENT_COUNT)) * Radius;
        }

        return;
    }

    Direction = Vector(rot(0, 1, 0) * FootprintYaw);
    Along = Direction * (FootprintHalfLength + FootprintPadding);
    Across = (Direction cross vect(0.0, 0.0, 1.0)) * (FootprintHalfDepth + FootprintPadding);
    Points[Points.Length] = FootprintCentre - Along - Across;
    Points[Points.Length] = FootprintCentre + Along - Across;
    Points[Points.Length] = FootprintCentre + Along - Across;
    Points[Points.Length] = FootprintCentre + Along + Across;
    Points[Points.Length] = FootprintCentre + Along + Across;
    Points[Points.Length] = FootprintCentre - Along + Across;
    Points[Points.Length] = FootprintCentre - Along + Across;
    Points[Points.Length] = FootprintCentre - Along - Across;

    // The lines a barrage lifts through, evenly through its depth.
    if (FootprintLiftLineCount < 2)
    {
        return;
    }

    for (i = 0; i < FootprintLiftLineCount; ++i)
    {
        Offset = (Direction cross vect(0.0, 0.0, 1.0))
            * FootprintHalfDepth
            * (((2.0 * i) / (FootprintLiftLineCount - 1)) - 1.0);
        Points[Points.Length] = FootprintCentre + Offset - Along;
        Points[Points.Length] = FootprintCentre + Offset + Along;
    }
}

// Returns where a shell's gun aims, relative to the mark: its place among every gun on a marked
// line, or otherwise in its own battery's pattern, plus its battery's error. The guns take turns,
// so a mission that fires fewer shells a salvo than it has guns still uses every battery.
function Vector GetAimOffset(int SalvoIndex, int ShellIndex)
{
    local int GunIndex;

    GunIndex = ShellIndex % GunCount;
    Pattern.SalvoIndex = SalvoIndex;
    Pattern.GunIndex = GunIndex;
    Pattern.GunCount = GunCount;

    if (!bFillsMarkedLine)
    {
        Pattern.GunIndex = GunIndex % BatteryGunCount;
        Pattern.GunCount = BatteryGunCount;
    }

    return BatteryOffsets[Min(GunIndex / BatteryGunCount, BatteryOffsets.Length - 1)]
        + MissionClass.static.GetAimOffset(Pattern);
}

// Gets the part of a direction that runs across the guns' line, as a unit vector. Returns false if
// the direction runs along the line.
function bool GetDirectionAcrossLine(Vector Direction, out Vector AcrossDirection)
{
    AcrossDirection = Direction - (LineDirection * (Direction dot LineDirection));
    AcrossDirection.Z = 0.0;

    if (VSize(AcrossDirection) < 0.1)
    {
        return false;
    }

    AcrossDirection = Normal(AcrossDirection);

    return true;
}

// Returns a random error with a probable error of ProbableError: normally distributed, and cut
// off at 4 probable errors, the 100% zone of a firing table.
static function float GetRandomError(float ProbableError)
{
    local float StandardNormal;

    // Box-Muller transform. The minimum avoids the logarithm of zero.
    StandardNormal = Sqrt(-2.0 * Loge(FMax(FRand(), 0.0001))) * Cos(2.0 * Pi * FRand());

    // A probable error is 0.6745 standard deviations.
    return FClamp(StandardNormal / 0.6745, -4.0, 4.0) * ProbableError;
}

// The mission counts as started once the first shell has been fired.
function bool HasStarted()
{
    return RoundsFired > 0;
}

// A cancelled mission refunds the shells it hasn't fired.
function int GetRefundCount()
{
    return Clamp(UsedCount - RoundsFired, 0, UsedCount);
}

// Returns the package's cooldown after the mission fires a number of shells. It grows with the
// shells each of the package's own batteries fired.
function int GetCooldownSeconds(int ShellCount)
{
    if (FiringPackageClass == none)
    {
        return 0;
    }

    return Round(
        FiringPackageClass.static.GetCooldownSeconds(ShellCount / Max(1, FiringPackageBatteryCount))
            * CooldownMultiplier
        );
}

// A cancelled mission's cooldown only counts the shells it fired, and one that fired none frees
// the team for its next large mission.
function OnCancelled()
{
    if (GRI == none || ArtilleryTypeIndex < 0 || ArtilleryTypeIndex >= arraycount(GRI.ArtilleryTypeInfos))
    {
        return;
    }

    GRI.ArtilleryTypeInfos[ArtilleryTypeIndex].NextConfirmElapsedTime = RequestElapsedTime
        + GetCooldownSeconds(RoundsFired);

    if (bIsLargeMission
        && RoundsFired == 0
        && TeamIndex >= 0
        && TeamIndex < arraycount(GRI.NextLargeMissionElapsedTimes))
    {
        GRI.NextLargeMissionElapsedTimes[TeamIndex] = GRI.ElapsedTime;
    }
}

// Removes the team's ongoing barrage marker when the mission ends.
function Destroyed()
{
    LastSpawnedShell = none;

    if (GRI != none)
    {
        GRI.InvalidateOngoingBarrageMarker(TeamIndex);
    }
}

// Returns whether the mission must stop: the requester has left or changed team, the round
// is over, or the target is now in a no-artillery volume.
function bool IsInvalid()
{
    local DHVolumeTest VT;
    local bool bIsInNoArtyVolume;

    if (Controller(Owner) == none
        || Controller(Owner).GetTeamNum() != TeamIndex
        || ROTeamGame(Level.Game) == none
        || !ROTeamGame(Level.Game).IsInState('RoundInPlay'))
    {
        return true;
    }

    VT = Spawn(Class'DHVolumeTest', self,, Location);

    if (VT == none)
    {
        return false;
    }

    bIsInNoArtyVolume = VT.DHIsInNoArtyVolume(GRI);
    VT.Destroy();

    if (bIsInNoArtyVolume && PlayerController(Owner) != none)
    {
        PlayerController(Owner).ReceiveLocalizedMessage(Class'ROArtilleryMsg', 5); // Not a valid artillery target.
    }

    return bIsInNoArtyVolume;
}

// Fires the next shell, then sets the timer for the shell after it, or for the next salvo.
// Shells are spawned about 50 m above the target. The requester is set as the shell's
// instigator rather than its owner, so the shell isn't always relevant to them.
function Timer()
{
    local Vector Dispersion;
    local float MinInterval, MaxInterval;

    if (IsInvalid())
    {
        if (LastSpawnedShell != none && !LastSpawnedShell.bDeleteMe)
        {
            LastSpawnedShell.Destroy();
        }

        Destroy();
        return;
    }

    if (ShellCounter < SalvoGunCount && RoundsFired < RoundCount)
    {
        // Range errors fall along the line of fire, and deflection errors across it.
        Dispersion = (FireDirection * GetRandomError(RangeError))
            + ((FireDirection cross vect(0.0, 0.0, 1.0)) * GetRandomError(DeflectionError));

        LastSpawnedShell = Spawn(
            ShellClass,,,
            Location + vect(0.0, 0.0, 3000.0) + Dispersion + GetAimOffset(RoundsFired / SalvoGunCount, RoundsFired),
            Rotator(PhysicsVolume.Gravity)
            );

        if (LastSpawnedShell != none)
        {
            LastSpawnedShell.SetInstigatorController(Controller(Owner));

            if (MunitionClass != none)
            {
                LastSpawnedShell.BurstHeight = MunitionClass.static.GetBurstHeight();
            }
        }

        // A shell that fails to spawn still counts, so the mission always ends.
        ShellCounter++;
        RoundsFired++;

        if (ShellCounter < SalvoGunCount && RoundsFired < RoundCount)
        {
            SetTimer(0.05 + (FRand() * (GetMaxShellInterval() - 0.05)), false);
            return;
        }
    }

    if (RoundsFired < RoundCount)
    {
        ShellCounter = 0;
        MissionClass.static.GetSalvoInterval(ShellClass, RoundsFired / SalvoGunCount, MinInterval, MaxInterval);
        SetTimer(FMax(MinInterval + (FRand() * (MaxInterval - MinInterval)), 0.1), false);
    }
    else
    {
        Destroy();
    }
}

defaultproperties
{
    ActiveArtilleryMarkerClass=Class'DHMapMarker_OngoingBarrage'
    ArtilleryType=ArtyType_Barrage
}
