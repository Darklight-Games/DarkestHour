//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Fires one mission of a support package at its location: salvoes of one
// shell per gun, until the mission's shells are spent. Each battery's salvo
// is a volley, which carries its shells until they arrive.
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
// Where each battery stands off the map, behind the team's side of it: the way to it from the mark,
// as a yaw, its range in metres, and how long its shells fly. The batteries stand side by side,
// BatterySpacingMeters apart, at ranges of their own.
var array<int> BatteryGunYaws;
var array<float> BatteryRangeMeters;
var array<float> BatteryFlightSeconds;
var float BatterySpacingMeters;
var float BatteryRangeSpread;
var float FlightSeconds; // The batteries' average time of flight.
var bool bFillsMarkedLine; // Whether every gun, from every battery, is spread evenly along the marked line.
var DHArtilleryMission.SFirePattern Pattern; // What the mission's aim points are worked out from.
var int SalvoGunCount; // How many of the guns fire in each salvo.
var int RoundCount; // The shells the mission fires.
var float RangeError; // The probable errors, in Unreal units.
var float FallAngleDegrees; // The angle of fall the mission's shells come down at, before each shell's jitter.
var float FallAngleJitterDegrees; // How much each shell's angle of fall varies either way.
var float ShellStartHeight; // How far above the ground a shell starts its flight, in Unreal units.
var float MaxShellPathLength; // The longest a shell's flight before it lands can be, in Unreal units.
var float DeflectionError;

// What the package's cooldown is worked out from, so a cancelled mission can shorten it.
var class<DHArtilleryPackage> FiringPackageClass;
var int FiringPackageBatteryCount; // The package's own batteries, not those its scale adds.
var float CooldownMultiplier;
var int ArtilleryTypeIndex;
var int RequestElapsedTime;
var bool bIsLargeMission;

var int RoundsFired; // The number of shells fired so far in the mission.

var DHGameReplicationInfo GRI;

// The area the mission aims at, drawn on the team's map as a target was drawn on a fire plan trace:
// a circle for a point target, or a rectangle for one along a marked line, with the lines a
// barrage lifts through. Sizes are in Unreal units, without the bursts' spread.
var Vector FootprintCentre;
var int FootprintYaw; // The way the guns' line runs. Replicated vectors are rounded, so it isn't a unit vector.
var float FootprintHalfLength; // For a circle, its radius.
var float FootprintHalfDepth;
var float FootprintPadding; // Half a burst's effective width, drawn around the aim points.
var bool bIsFootprintCircle;
var byte FootprintLiftLineCount;
var bool bIsFootprintAdvanceFlipped; // Whether a barrage advances to the right of its line's direction.
// A barrage's progress, so the map can show when each line is fired on: the salvoes that have
// arrived so far, when the next lands (in the GRI's elapsed time), and the salvoes each line gets in
// its time.
var byte FootprintFiredSalvoCount;
var int FootprintNextSalvoTime;
var byte FootprintFirstLineSalvoCount;
var byte FootprintLineSalvoCount;
var float FootprintLineSeconds;
// What the team's fire support panel shows of the mission: the requester's squad (255 for none),
// the batteries firing, and when the battery reports its first salvo on the way (in the GRI's
// elapsed time), as it fires.
var byte RequesterSquadIndex;
var byte FiredBatteryCount;
var int OnTheWayTime;

replication
{
    reliable if (bNetDirty && Role == ROLE_Authority)
        FootprintCentre, FootprintYaw, FootprintHalfLength, FootprintHalfDepth, FootprintPadding, bIsFootprintCircle,
        FootprintLiftLineCount, bIsFootprintAdvanceFlipped, FootprintFiredSalvoCount, FootprintNextSalvoTime,
        FootprintFirstLineSalvoCount, FootprintLineSalvoCount, FootprintLineSeconds, FiringPackageClass, MissionClass,
        MunitionClass, RoundCount, RequesterSquadIndex, FiredBatteryCount, OnTheWayTime;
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
    RequesterSquadIndex = 255;

    if (Controller(Owner) != none
        && DHPlayerReplicationInfo(Controller(Owner).PlayerReplicationInfo) != none
        && DHPlayerReplicationInfo(Controller(Owner).PlayerReplicationInfo).SquadIndex >= 0)
    {
        RequesterSquadIndex = Min(254, DHPlayerReplicationInfo(Controller(Owner).PlayerReplicationInfo).SquadIndex);
    }
    CooldownMultiplier = Request.MissionClass.default.CooldownMultiplier
        * Request.ScaleClass.default.CooldownMultiplier;
    ArtilleryTypeIndex = Request.ArtilleryTypeIndex;
    RequestElapsedTime = GRI.ElapsedTime;
    bIsLargeMission = Request.ScaleClass.static.IsLarge();

    ShellClass = PackageClass.default.Munitions[Request.MunitionIndex].ShellClass;
    FallAngleDegrees = RandRange(PackageClass.default.MinFallAngleDegrees, PackageClass.default.MaxFallAngleDegrees);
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

    if (MunitionClass != none)
    {
        DispersionMultiplier *= MunitionClass.default.DispersionScale;
    }

    RangeError = Class'DHUnits'.static.MetersToUnreal(PackageClass.default.RangeErrorMeters) * DispersionMultiplier;
    DeflectionError = Class'DHUnits'.static.MetersToUnreal(PackageClass.default.DeflectionErrorMeters)
        * DispersionMultiplier;
    Delay = ((DelaySeconds * MissionClass.default.DelayMultiplier) + Request.ScaleClass.default.ExtraDelaySeconds)
        * (0.85 + (FRand() * 0.3));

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
    FiredBatteryCount = Clamp(BatteryCount, 1, 255);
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

    SetBatteryPositions(PackageClass, BatteryCount);

    // The delay is the guns' time to prepare, and their shells then fly. A scheduled mission fires
    // so that it lands when the caller chose, and can't be called off.
    if (MissionClass.default.bIsScheduled)
    {
        Delay = MissionClass.static.ClampSchedule(Request.ScheduleSeconds) - FlightSeconds;
        bCanBeCancelled = false;
    }

    // A minimum avoids setting a null timer.
    Delay = FMax(Delay, 1.0);
    SetTimer(Delay, false);
    FootprintNextSalvoTime = GRI.ElapsedTime + Round(Delay + FlightSeconds);
    OnTheWayTime = GRI.ElapsedTime + Round(Delay);

    // A fail-safe in case the sequence of timers is interrupted, which would leave the mission
    // live and stop the team from calling more. It lasts as long as the longest possible mission.
    MaxSalvoDuration = GetMaxShellInterval() * (SalvoGunCount - 1);
    LifeSpan = Delay + (SalvoCount * MaxSalvoDuration) + GetMaxFlightSeconds() + 1.0;

    for (i = 1; i < SalvoCount; ++i)
    {
        MissionClass.static.GetSalvoInterval(ShellClass, i, MinInterval, MaxInterval);
        LifeSpan += MaxInterval;
    }
}

// Places each battery off the map and works out its shells' time of flight. A battery's range
// follows the mission's angle of fall if the package's does, give or take BatteryRangeSpread of its
// band, and is otherwise anywhere in the band.
function SetBatteryPositions(class<DHArtilleryPackage> PackageClass, int BatteryCount)
{
    local Vector GunOffset;
    local float Across, RangeAlpha, Range;
    local int i;

    FlightSeconds = 0.0;
    RangeAlpha = -1.0;

    if (PackageClass.default.bRangeFollowsFallAngle
        && PackageClass.default.MaxFallAngleDegrees > PackageClass.default.MinFallAngleDegrees)
    {
        RangeAlpha = (FallAngleDegrees - PackageClass.default.MinFallAngleDegrees)
            / (PackageClass.default.MaxFallAngleDegrees - PackageClass.default.MinFallAngleDegrees);
    }

    for (i = 0; i < BatteryCount; ++i)
    {
        Across = ((i - ((BatteryCount - 1) * 0.5)) + (0.25 * ((2.0 * FRand()) - 1.0))) * BatterySpacingMeters;

        if (RangeAlpha >= 0.0)
        {
            Range = Lerp(
                FClamp(RangeAlpha + (BatteryRangeSpread * ((2.0 * FRand()) - 1.0)), 0.0, 1.0),
                PackageClass.default.MinGunRangeMeters,
                PackageClass.default.MaxGunRangeMeters
                );
        }
        else
        {
            Range = RandRange(PackageClass.default.MinGunRangeMeters, PackageClass.default.MaxGunRangeMeters);
        }

        GunOffset = (FireDirection * -Range) + ((FireDirection cross vect(0.0, 0.0, 1.0)) * Across);
        BatteryGunYaws[i] = Rotator(GunOffset).Yaw;
        BatteryRangeMeters[i] = VSize(GunOffset);
        BatteryFlightSeconds[i] = PackageClass.static.GetFlightSeconds(BatteryRangeMeters[i]);
        FlightSeconds += BatteryFlightSeconds[i] / BatteryCount;
    }
}

// Returns the longest time of flight of any of the batteries.
function float GetMaxFlightSeconds()
{
    local float Seconds;
    local int i;

    for (i = 0; i < BatteryFlightSeconds.Length; ++i)
    {
        Seconds = FMax(Seconds, BatteryFlightSeconds[i]);
    }

    return Seconds;
}

// Returns the index of the battery whose gun fires a shell.
function int GetShellBatteryIndex(int ShellIndex)
{
    return Clamp((ShellIndex % GunCount) / BatteryGunCount, 0, BatteryGunYaws.Length - 1);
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

    return FMax(0.05, 1.5 * MissionClass.static.GetShellIntervalMultiplier(ShellClass) * Spread);
}

// Works out the area the mission aims at from every shell's aim point: the circle around them for a
// point target, or the rectangle along the guns' line for a marked one.
function SetFootprint(bool bIsPointTarget, int SalvoCount)
{
    local Vector Offset, MinOffset, MaxOffset;
    local float Along, Across;
    local int i, FirstLineSalvoCount, LineSalvoCount;

    bIsFootprintCircle = bIsPointTarget;
    FootprintYaw = Rotator(LineDirection).Yaw;
    FootprintLiftLineCount = Min(255, MissionClass.static.GetLiftLineCount(SalvoCount, ShellClass));
    bIsFootprintAdvanceFlipped = (AdvanceDirection dot (LineDirection cross vect(0.0, 0.0, 1.0))) < 0.0;

    if (FootprintLiftLineCount >= 2)
    {
        MissionClass.static.GetLiftTiming(ShellClass, FirstLineSalvoCount, LineSalvoCount, FootprintLineSeconds);
        FootprintFirstLineSalvoCount = Clamp(FirstLineSalvoCount, 1, 255);
        FootprintLineSalvoCount = Clamp(LineSalvoCount, 1, 255);
    }
    FootprintPadding = Class'DHUnits'.static.MetersToUnreal(ShellClass.default.BurstWidthMeters) * 0.5;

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

// Returns whether the mission has yet to fire its first salvo.
simulated function bool IsAwaitingFirstSalvo()
{
    return FootprintFiredSalvoCount == 0;
}

// Returns how many lines the footprint shows a barrage lifting through, or zero if it doesn't lift.
simulated function int GetLiftLineCount()
{
    if (bIsFootprintCircle || FootprintLiftLineCount < 2)
    {
        return 0;
    }

    return FootprintLiftLineCount;
}

// Returns the way a barrage advances, across its lines.
simulated function Vector GetFootprintAdvanceDirection()
{
    local Vector Advance;

    Advance = Vector(rot(0, 1, 0) * FootprintYaw) cross vect(0.0, 0.0, 1.0);

    if (bIsFootprintAdvanceFlipped)
    {
        return -Advance;
    }

    return Advance;
}

// Gets the ends of one of a barrage's lines, counting from its opening line.
simulated function GetLiftLine(int LineIndex, out Vector Start, out Vector End)
{
    local Vector Along;

    Along = Vector(rot(0, 1, 0) * FootprintYaw) * (FootprintHalfLength + FootprintPadding);
    Start = FootprintCentre
        + (GetFootprintAdvanceDirection()
            * FootprintHalfDepth
            * (((2.0 * LineIndex) / Max(1, FootprintLiftLineCount - 1)) - 1.0))
        - Along;
    End = Start + (2.0 * Along);
}

// Returns how many salvoes a barrage's line gets.
simulated function int GetLiftLineSalvoCount(int LineIndex)
{
    if (LineIndex == 0)
    {
        return Max(1, FootprintFirstLineSalvoCount);
    }

    return Max(1, FootprintLineSalvoCount);
}

// Returns the index of a barrage line's first salvo.
simulated function int GetLiftLineFirstSalvo(int LineIndex)
{
    if (LineIndex <= 0)
    {
        return 0;
    }

    return GetLiftLineSalvoCount(0) + ((LineIndex - 1) * GetLiftLineSalvoCount(1));
}

// Returns the barrage line a salvo falls on.
simulated function int GetLiftLineOfSalvo(int SalvoIndex)
{
    if (SalvoIndex < GetLiftLineSalvoCount(0))
    {
        return 0;
    }

    return Min(FootprintLiftLineCount - 1, 1 + ((SalvoIndex - GetLiftLineSalvoCount(0)) / GetLiftLineSalvoCount(1)));
}

// Returns the barrage line under fire, or -1 before the first salvo.
simulated function int GetActiveLiftLine()
{
    if (FootprintFiredSalvoCount == 0)
    {
        return -1;
    }

    return GetLiftLineOfSalvo(FootprintFiredSalvoCount - 1);
}

// Returns how many seconds are left before fire reaches a barrage line, given the GRI's elapsed time.
simulated function int GetSecondsUntilLiftLine(int LineIndex, int ElapsedTime)
{
    local float Seconds;
    local int i;

    Seconds = FootprintNextSalvoTime - ElapsedTime;

    for (i = FootprintFiredSalvoCount; i < GetLiftLineFirstSalvo(LineIndex); ++i)
    {
        Seconds += FootprintLineSeconds / GetLiftLineSalvoCount(GetLiftLineOfSalvo(i));
    }

    return Max(0, Round(Seconds));
}

// Gets the strokes that draw a barrage as on a barrage trace: its lines with ticks at their ends,
// those already fired on dashed, and an axis of advance from behind the opening line to an arrowhead
// past the final one. LineIndices gets the line each stroke belongs to, -1 for the axis or -2 for its
// arrowhead.
simulated function GetLiftLinePoints(out array<Vector> Points, optional out array<int> LineIndices)
{
    local Vector Start, End, Along, Advance, Tick, AxisStart, AxisEnd;
    local float Length, Distance, DashLength, GapLength, HeadLength;
    local int i, ActiveLine;

    ActiveLine = GetActiveLiftLine();
    Advance = GetFootprintAdvanceDirection();
    Tick = Advance * Class'DHUnits'.static.MetersToUnreal(6.0);
    DashLength = Class'DHUnits'.static.MetersToUnreal(12.0);
    GapLength = Class'DHUnits'.static.MetersToUnreal(8.0);

    for (i = 0; i < FootprintLiftLineCount; ++i)
    {
        GetLiftLine(i, Start, End);
        Length = VSize(End - Start);

        if (Length <= 0.0)
        {
            continue;
        }

        Along = (End - Start) / Length;
        AddLiftLineStroke(Points, LineIndices, Start - Tick, Start + Tick, i);
        AddLiftLineStroke(Points, LineIndices, End - Tick, End + Tick, i);

        if (i >= ActiveLine)
        {
            AddLiftLineStroke(Points, LineIndices, Start, End, i);
            continue;
        }

        for (Distance = 0.0; Distance < Length; Distance += DashLength + GapLength)
        {
            AddLiftLineStroke(
                Points, LineIndices, Start + (Along * Distance), Start + (Along * FMin(Distance + DashLength, Length)),
                i
                );
        }
    }

    if (FootprintLiftLineCount == 0)
    {
        return;
    }

    // The axis runs through the middle of the lines, from a little behind the opening line to a
    // little past the final one.
    GetLiftLine(0, Start, End);
    Along = Normal(End - Start);
    AxisStart = ((Start + End) * 0.5) - (Advance * Class'DHUnits'.static.MetersToUnreal(15.0));
    GetLiftLine(FootprintLiftLineCount - 1, Start, End);
    AxisEnd = ((Start + End) * 0.5) + (Advance * Class'DHUnits'.static.MetersToUnreal(25.0));
    HeadLength = Class'DHUnits'.static.MetersToUnreal(20.0);
    AddLiftLineStroke(Points, LineIndices, AxisStart, AxisEnd, -1);
    AddLiftLineStroke(Points, LineIndices, AxisEnd, AxisEnd - (Advance * HeadLength) + (Along * HeadLength * 0.6), -2);
    AddLiftLineStroke(Points, LineIndices, AxisEnd, AxisEnd - (Advance * HeadLength) - (Along * HeadLength * 0.6), -2);
}

// Adds a stroke to a barrage's strokes, with the line it belongs to.
simulated function AddLiftLineStroke(
    out array<Vector> Points,
    out array<int> LineIndices,
    Vector Start,
    Vector End,
    int LineIndex
    )
{
    LineIndices[Points.Length / 2] = LineIndex;
    Points[Points.Length] = Start;
    Points[Points.Length] = End;
}

// Returns the line a barrage's lines brighten towards: the line under fire, or the opening line
// before the first salvo.
simulated function int GetFrontLiftLine()
{
    return Max(0, GetActiveLiftLine());
}

// Gets the strokes that draw the mission's footprint on the map, as pairs of world locations. For a
// barrage, LineIndices gets the line each stroke belongs to, as GetLiftLinePoints gives them.
simulated function GetFootprintLines(out array<Vector> Points, optional out array<int> LineIndices)
{
    local Vector Along, Across, Offset, Direction;
    local float Radius;
    local int i;

    const CIRCLE_SEGMENT_COUNT = 24;

    if (GetLiftLineCount() > 0)
    {
        GetLiftLinePoints(Points, LineIndices);
        return;
    }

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

// Returns the way a shell falls: from its battery, at the mission's angle of fall, a little steeper
// or flatter for each shell.
function Vector GetFallDirection(int BatteryIndex)
{
    local Vector FromGuns;
    local float Angle;

    FromGuns = FireDirection;

    if (BatteryIndex >= 0 && BatteryIndex < BatteryGunYaws.Length)
    {
        FromGuns = -Vector(rot(0, 1, 0) * BatteryGunYaws[BatteryIndex]);
    }

    Angle = FClamp(FallAngleDegrees + (FallAngleJitterDegrees * ((2.0 * FRand()) - 1.0)), 1.0, 90.0) * Pi / 180.0;

    return (FromGuns * Cos(Angle)) - (vect(0.0, 0.0, 1.0) * Sin(Angle));
}

// Gets where a shell starts its flight: back along its trajectory from the ground at its aim point,
// or from its burst height above it, so it starts as high as shells start. Anything in the way of
// its trajectory, such as a crest or a building, then stops it short. Returns false if the ground
// below the aim point can't be found.
function bool GetShellStartLocation(
    Vector AimLocation,
    Vector FallDirection,
    float BurstHeight,
    out Vector StartLocation
    )
{
    local Vector GroundLocation, HitNormal;

    if (FallDirection.Z >= 0.0
        || Trace(
            GroundLocation, HitNormal, AimLocation - vect(0.0, 0.0, 50000.0),
            AimLocation + (vect(0.0, 0.0, 1.0) * ShellStartHeight), false
            )
            == none)
    {
        return false;
    }

    StartLocation = GroundLocation
        + (vect(0.0, 0.0, 1.0) * BurstHeight)
        - (FallDirection * FMin(FMax(ShellStartHeight - BurstHeight, 500.0) / -FallDirection.Z, MaxShellPathLength));

    return true;
}

// Fires the next salvo, then sets the timer for the salvo after it, or once every shell is fired, for
// when the last of them arrive, when the mission ends. Each battery's shells in the salvo go to its
// volley, which spawns them a little before they land.
function Timer()
{
    local array<DHArtilleryVolley> Volleys;
    local float FireSeconds, NextSalvoSeconds, MinInterval, MaxInterval;
    local int SalvoIndex, BatteryIndex, i;

    if (IsInvalid())
    {
        Destroy();
        return;
    }

    if (RoundsFired >= RoundCount)
    {
        Destroy();
        return;
    }

    SalvoIndex = RoundsFired / SalvoGunCount;
    Volleys.Length = BatteryGunYaws.Length;

    for (i = 0; i < SalvoGunCount && RoundsFired < RoundCount; ++i)
    {
        if (i > 0)
        {
            FireSeconds += 0.05 + (FRand() * (GetMaxShellInterval() - 0.05));
        }

        BatteryIndex = GetShellBatteryIndex(RoundsFired);

        if (BatteryIndex >= 0 && Volleys[BatteryIndex] == none)
        {
            Volleys[BatteryIndex] = SpawnVolley(BatteryIndex, SalvoIndex);
        }

        // A shell that can't be fired still counts, so the mission always ends.
        if (BatteryIndex >= 0)
        {
            FireShot(Volleys[BatteryIndex], BatteryIndex, FireSeconds);
        }

        RoundsFired++;
    }

    NextSalvoSeconds = FireSeconds + GetMaxFlightSeconds() + 1.0;

    if (RoundsFired < RoundCount)
    {
        MissionClass.static.GetSalvoInterval(ShellClass, SalvoIndex + 1, MinInterval, MaxInterval);
        NextSalvoSeconds = FireSeconds + FMax(MinInterval + (FRand() * (MaxInterval - MinInterval)), 0.1);
    }

    for (i = 0; i < Volleys.Length; ++i)
    {
        if (Volleys[i] != none)
        {
            if (RoundsFired < RoundCount)
            {
                Volleys[i].NextSalvoSeconds = NextSalvoSeconds;
            }

            Volleys[i].StartFlight();
        }
    }

    SetTimer(NextSalvoSeconds, false);
}

// Spawns a battery's volley for a salvo. Returns none if it can't.
function DHArtilleryVolley SpawnVolley(int BatteryIndex, int SalvoIndex)
{
    local DHArtilleryVolley Volley;

    if (BatteryIndex < 0 || BatteryIndex >= BatteryGunYaws.Length)
    {
        return none;
    }

    Volley = Spawn(Class'DHArtilleryVolley', self,, Location);

    if (Volley == none)
    {
        return none;
    }

    Volley.ShellClass = ShellClass;
    Volley.GunYaw = BatteryGunYaws[BatteryIndex];
    Volley.GunRangeMeters = BatteryRangeMeters[BatteryIndex];
    Volley.FlightSeconds = BatteryFlightSeconds[BatteryIndex];
    Volley.InstigatorController = Controller(Owner);
    Volley.SalvoIndex = SalvoIndex;

    return Volley;
}

// Aims the next shell and adds it to its battery's volley, fired a number of seconds into the salvo.
// It comes in along its trajectory, and starts about 50 m above the ground it aims at, or straight
// above it if it can't.
function FireShot(DHArtilleryVolley Volley, int BatteryIndex, float FireSeconds)
{
    local Vector Dispersion, AimLocation, FallDirection, StartLocation, FallbackLocation;
    local Rotator StartRotation;
    local float BurstHeight;

    if (Volley == none)
    {
        return;
    }

    // Range errors fall along the line of fire, and deflection errors across it.
    Dispersion = (FireDirection * GetRandomError(RangeError))
        + ((FireDirection cross vect(0.0, 0.0, 1.0)) * GetRandomError(DeflectionError));
    AimLocation = Location + Dispersion + GetAimOffset(RoundsFired / SalvoGunCount, RoundsFired);
    BurstHeight = 0.0;

    if (MunitionClass != none)
    {
        BurstHeight = MunitionClass.static.GetBurstHeight();
    }

    FallDirection = GetFallDirection(BatteryIndex);
    FallbackLocation = AimLocation + (vect(0.0, 0.0, 1.0) * ShellStartHeight);
    StartRotation = Rotator(FallDirection);

    if (!GetShellStartLocation(AimLocation, FallDirection, BurstHeight, StartLocation))
    {
        StartLocation = FallbackLocation;
        StartRotation = Rotator(PhysicsVolume.Gravity);
    }

    Volley.AddShot(FireSeconds, StartLocation, StartRotation, FallbackLocation, BurstHeight);
}

// Shows a salvo as arrived once its first shell spawns, and when the next one lands, in a number of
// seconds from the first, if there is one.
function OnSalvoArriving(int SalvoIndex, float NextSalvoSeconds)
{
    if (SalvoIndex < FootprintFiredSalvoCount || ShellClass == none)
    {
        return;
    }

    FootprintFiredSalvoCount = Min(255, SalvoIndex + 1);

    if (NextSalvoSeconds > 0.0)
    {
        FootprintNextSalvoTime = GRI.ElapsedTime + Round(NextSalvoSeconds + ShellClass.static.GetArrivalSeconds());
    }
}

defaultproperties
{
    FallAngleJitterDegrees=1.5
    ShellStartHeight=3000.0
    MaxShellPathLength=15000.0
    BatterySpacingMeters=400.0
    BatteryRangeSpread=0.1
    ActiveArtilleryMarkerClass=Class'DHMapMarker_OngoingBarrage'
    ArtilleryType=ArtyType_Barrage
}
