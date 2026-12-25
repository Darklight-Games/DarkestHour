//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Irregular fire for a chosen duration, to keep the enemy's heads down and
// deny them an area. Bursts from a gun, a section or the battery fall on a
// random point around the mark, with quiet gaps between them, as a German
// "lone gun" kept up harassing fire.
//==============================================================================

class DHArtilleryMission_HarassingFire extends DHArtilleryMission
    abstract;

var float TargetRadiusMeters; // How far from the mark the shells are aimed, without a marked line.
// The bursts the mission fires in turn: how many guns fire in each, and how many rounds each of them
// fires. Four guns are a battery, two a section.
var int BurstGunCounts[4];
var int BurstRoundsPerGun[4];
var float MinBurstGapSeconds; // The quiet time before each burst.
var float MaxBurstGapSeconds;
var float MinVolleySeconds; // The time between the guns' shells in a burst's volley.
var float MaxVolleySeconds;

// The bursts that fit in the duration, one for each average gap.
static function int GetSalvoCount(class<DHArtilleryShell> ShellClass, int RoundsPerGun, int DurationSeconds)
{
    local int BurstCount, ShellCount, i;

    BurstCount = Max(
        1,
        int(ClampAmount(DurationSeconds) / ((default.MinBurstGapSeconds + default.MaxBurstGapSeconds) * 0.5))
        );

    for (i = 0; i < BurstCount; ++i)
    {
        ShellCount += GetBurstShellCount(i % arraycount(default.BurstGunCounts));
    }

    return ShellCount;
}

// Each salvo is one shell, so a burst's guns fire one after another.
static function int GetSalvoGunCount(int GunCount)
{
    return 1;
}

// Returns how many shells a burst in the cycle fires.
static function int GetBurstShellCount(int CycleIndex)
{
    return Max(1, default.BurstGunCounts[CycleIndex]) * Max(1, default.BurstRoundsPerGun[CycleIndex]);
}

// Gets the burst a salvo belongs to: its index among all the bursts, the salvo's index within it,
// and how many guns fire in it.
static function GetBurst(int SalvoIndex, out int BurstIndex, out int BurstSalvoIndex, out int BurstGunCount)
{
    local int CycleShellCount, i;

    for (i = 0; i < arraycount(default.BurstGunCounts); ++i)
    {
        CycleShellCount += GetBurstShellCount(i);
    }

    BurstIndex = (SalvoIndex / CycleShellCount) * arraycount(default.BurstGunCounts);
    BurstSalvoIndex = SalvoIndex % CycleShellCount;

    for (i = 0; i < arraycount(default.BurstGunCounts); ++i)
    {
        if (BurstSalvoIndex < GetBurstShellCount(i))
        {
            BurstGunCount = Max(1, default.BurstGunCounts[i]);
            return;
        }

        BurstSalvoIndex -= GetBurstShellCount(i);
        ++BurstIndex;
    }
}

// A burst follows a quiet gap. Within it, the guns' shells of a volley follow each other closely,
// and each gun's next round follows at its intense rate.
static function GetSalvoInterval(
    class<DHArtilleryShell> ShellClass,
    int SalvoIndex,
    out float MinSeconds,
    out float MaxSeconds
    )
{
    local int BurstIndex, BurstSalvoIndex, BurstGunCount;

    GetBurst(SalvoIndex, BurstIndex, BurstSalvoIndex, BurstGunCount);

    if (BurstSalvoIndex == 0)
    {
        MinSeconds = default.MinBurstGapSeconds;
        MaxSeconds = default.MaxBurstGapSeconds;
    }
    else if (BurstSalvoIndex % BurstGunCount != 0)
    {
        MinSeconds = default.MinVolleySeconds;
        MaxSeconds = default.MaxVolleySeconds;
    }
    else if (ShellClass != none)
    {
        GetRateInterval(ShellClass.default.IntenseRoundsPerMinute, MinSeconds, MaxSeconds);
    }
    else
    {
        MinSeconds = 10.0;
        MaxSeconds = 15.0;
    }
}

// Each burst aims at its own random point in the box the caller marked, its line's length by its
// depth, or without a line, within the target radius.
static function Vector GetAimOffset(SFirePattern Pattern)
{
    local Vector Offset;
    local float Angle;
    local int BurstIndex, BurstSalvoIndex, BurstGunCount;

    GetBurst(Pattern.SalvoIndex, BurstIndex, BurstSalvoIndex, BurstGunCount);

    if (Pattern.LineLength > 0.0)
    {
        return (Pattern.LineDirection * Pattern.LineLength * (GetSeededRandom(Pattern.Seed, BurstIndex * 2) - 0.5))
            + (Pattern.AdvanceDirection
                * GetDepth(Pattern.Depth, Pattern.SalvoCount, Pattern.ShellClass)
                * (GetSeededRandom(Pattern.Seed, (BurstIndex * 2) + 1) - 0.5));
    }

    Angle = 2.0 * Pi * GetSeededRandom(Pattern.Seed, BurstIndex * 2);
    Offset.X = Cos(Angle);
    Offset.Y = Sin(Angle);

    // The square root spreads the points evenly over the area, rather than bunching them in the middle.
    return Offset
        * Class'DHUnits'.static.MetersToUnreal(default.TargetRadiusMeters)
        * Sqrt(GetSeededRandom(Pattern.Seed, (BurstIndex * 2) + 1));
}

// The map shows the whole area the bursts can fall in: the marked box, or the target radius.
static function bool GetScatterArea(SFirePattern Pattern, out float HalfLength, out float HalfDepth)
{
    if (Pattern.LineLength > 0.0)
    {
        HalfLength = Pattern.LineLength * 0.5;
        HalfDepth = GetDepth(Pattern.Depth, Pattern.SalvoCount, Pattern.ShellClass) * 0.5;
        return true;
    }

    HalfLength = Class'DHUnits'.static.MetersToUnreal(default.TargetRadiusMeters);
    HalfDepth = 0.0;

    return true;
}

// The shells cover the whole marked line, whatever the guns' number.
static function float GetLineLength(
    float MarkedLength,
    int GunCount,
    ESheaf Sheaf,
    class<DHArtilleryShell> ShellClass,
    int SalvoCount
    )
{
    return FMin(MarkedLength, Class'DHUnits'.static.MetersToUnreal(default.MaxLineMeters));
}

// The shells cover the whole marked depth, however few there are.
static function float GetDepth(float MarkedDepth, int SalvoCount, class<DHArtilleryShell> ShellClass)
{
    return FClamp(MarkedDepth, 0.0, Class'DHUnits'.static.MetersToUnreal(default.MaxDepthMeters));
}

defaultproperties
{
    MenuName="Harassing Fire"
    bHasDuration=true
    AmountChoices(0)=120
    AmountChoices(1)=240
    AmountChoices(2)=360
    TargetRadiusMeters=50.0
    BurstGunCounts(0)=2
    BurstGunCounts(1)=1
    BurstGunCounts(2)=4
    BurstGunCounts(3)=1
    BurstRoundsPerGun(0)=1
    BurstRoundsPerGun(1)=2
    BurstRoundsPerGun(2)=1
    BurstRoundsPerGun(3)=1
    MinBurstGapSeconds=30.0
    MaxBurstGapSeconds=60.0
    MinVolleySeconds=0.3
    MaxVolleySeconds=1.0
    bUsesMarkedLine=true
    bScattersOverTarget=true
    MaxDepthMeters=300.0
    Munitions(0)=Class'DHArtilleryMunition_HE'
    Munitions(1)=Class'DHArtilleryMunition_WP'
}
