//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A kind of fire mission, such as a concentration or a smoke screen. It sets
// how many salvoes a mission fires, how often, and where each gun aims. A
// nation's doctrine lists the missions it can call.
//==============================================================================

class DHArtilleryMission extends Object
    abstract;

// How the guns' aim points are spread. Parallel and open sheaves place the guns along a line, as
// guns laid parallel did: the caller's marked line if they marked one, or else across the line of
// fire.
enum ESheaf
{
    SHEAF_Converged, // Every gun aims at the mark.
    SHEAF_Parallel, // The guns are half a burst's effective width apart.
    SHEAF_Open, // The guns are a burst's effective width apart.
};

// What a mission's aim points are worked out from. GunIndex and SalvoIndex change with each shell.
struct SFirePattern
{
    var int GunIndex;
    var int GunCount; // The guns sharing the pattern.
    var int SalvoIndex;
    var int SalvoCount;
    var float GunSpacing; // The distance between neighbouring guns' aim points along the line.
    // How many places across its lane each gun's salvoes fall in turn, so the guns cover a line
    // wider than their sheaf. Zero or one means they don't sweep.
    var int SweepCount;
    var float LineLength; // The length of the marked line the guns lay along, or zero.
    var float Depth; // How deep the caller marked the target, across the line, or zero.
    var Vector LineDirection; // A unit vector along the guns' line.
    var Vector AdvanceDirection; // A unit vector across it, the way a barrage advances.
    var class<DHArtilleryShell> ShellClass;
    var int Seed; // A random number for the mission, so aim points chosen at random can be found again.
};

var localized string MenuName;
var bool bHasSheaf; // Whether the caller chooses a sheaf.
// The longest line a caller can mark, about the frontage of a Commonwealth field regiment's Stonk.
var float MaxLineMeters;
var float MinLineMeters; // The shortest line a caller can drag out of a target on the map.
// How far a caller can move their target on the map from where they marked it, as an observer
// shifted fire from a point they could see.
var float MaxTargetShiftMeters;
var float MaxMarkedDepthMeters; // The deepest a caller can mark a target, across its line.
// The most places each gun sweeps through to cover a marked line wider than its sheaf, as guns
// traversed between rounds to "sweep" a frontage. One means it doesn't sweep.
var int MaxSweepCount;
// How long a mission opens at its guns' intense rate of fire before settling to their normal rate,
// as fire was opened in an intense mass for surprise and then kept up more slowly. Zero opens at
// the normal rate.
var float OpeningSeconds;
var float SalvoIntervalJitter; // How much each time between salvoes varies, as a fraction of it.
// Whether its shells scatter over whatever target the caller marks, so the target's size doesn't
// depend on its guns. Such missions don't set how large a target can be marked.
var bool bScattersOverTarget;
var bool bUsesDepth; // Whether it spreads its fire through the depth the caller marked.
// The deepest it fires. For a concentration, 200 yards, as British policy limited them from 1943.
var float MaxDepthMeters;
var bool bHasDuration; // Whether the caller chooses a duration instead of rounds per gun.
// Whether the guns' line runs across the observer's line of sight. Otherwise it runs across the
// line of fire, taken as coming from the team's side of the map.
var bool bIsAcrossLineOfSight;
var bool bUsesMarkedLine; // Whether the guns' line follows a line the caller marked, if they marked one.
var bool bHasScale; // Whether the caller chooses how many batteries fire.
var bool bFiresRockets; // Whether it fires rocket munitions. Missions fire either rockets or shells.
var bool bCanFireAirbursts; // Whether it can fire fuzed munitions that burst in the air.
var float ShellIntervalMultiplier; // Scales the time between the shells of a salvo.
// Whether a salvo from several batteries lands over a few seconds, as each battery fires on its
// own time, rather than together.
var bool bHasRaggedSalvoes;
// Whether the mission lands at a time the caller chooses, from ScheduleChoices (in seconds, lowest
// first), instead of after the package's delay. A scheduled mission can't be cancelled.
var bool bIsScheduled;
var array<int> ScheduleChoices;
// The amounts the caller can choose, lowest first: rounds per gun, or durations in seconds for
// missions with a duration. Each mission sets its own, as a subclass would inherit any entries
// past the ones it sets.
var array<int> AmountChoices;
var float DelayMultiplier; // Scales the guns' time to prepare, from the request to their first salvo.
var float CooldownMultiplier; // Scales the package's cooldown after the mission.
var array<class<DHArtilleryMunition> > Munitions; // The munitions it can fire. Empty means any.

var localized string RoundPerGunText;
var localized string RoundsPerGunText;
var localized string DurationText;
var localized string RoundCountText; // The shells a mission fires.
// What an order costs from its package's pool: {0} is the cost, {1} what the pool has left and {2}
// the shells it fires.
var localized string CostText;

// Returns the sheaf a byte sent by a client stands for, or a parallel sheaf if it's out of range.
static function ESheaf GetSheaf(byte Value)
{
    local ESheaf LastSheaf;

    LastSheaf = SHEAF_Open;

    if (Value > LastSheaf)
    {
        return SHEAF_Parallel;
    }

    return ESheaf(Value);
}

// Returns whether the mission can fire one of a package's munitions.
static function bool CanFire(class<DHArtilleryPackage> PackageClass, int MunitionIndex)
{
    local int i;

    if (PackageClass == none
        || MunitionIndex < 0
        || MunitionIndex >= PackageClass.default.Munitions.Length
        || PackageClass.default.Munitions[MunitionIndex].ShellClass == none
        || PackageClass.default.Munitions[MunitionIndex].MunitionClass == none
        || !PackageClass.default.Munitions[MunitionIndex].MunitionClass.static.IsAvailable()
        || PackageClass.default.Munitions[MunitionIndex].MunitionClass.default.bIsRocket != default.bFiresRockets
        || (!default.bCanFireAirbursts
            && PackageClass.default.Munitions[MunitionIndex].MunitionClass.default.BurstHeightMeters > 0.0))
    {
        return false;
    }

    if (default.Munitions.Length == 0)
    {
        return true;
    }

    for (i = 0; i < default.Munitions.Length; ++i)
    {
        if (ClassIsChildOf(PackageClass.default.Munitions[MunitionIndex].MunitionClass, default.Munitions[i]))
        {
            return true;
        }
    }

    return false;
}

// Returns what firing a number of shells costs the package's pool: one each, for most missions.
static function int GetPoolCost(int ShellCount, int BatteryCount)
{
    return ShellCount;
}

// Gets what a mission costs the package's pool and how many shells it fires, given how much of
// the pool is left. A mission the pool can't fully cover fires what's left.
static function GetMissionCost(
    class<DHArtilleryPackage> PackageClass,
    int MunitionIndex,
    int RoundsPerGun,
    int DurationSeconds,
    int BatteryCount,
    int PoolRemaining,
    out int PoolCost,
    out int ShellCount
    )
{
    ShellCount = GetRoundCount(PackageClass, MunitionIndex, RoundsPerGun, DurationSeconds, BatteryCount);
    PoolCost = GetPoolCost(ShellCount, BatteryCount);

    if (PoolCost > PoolRemaining)
    {
        ShellCount = (ShellCount * Max(0, PoolRemaining)) / PoolCost;
        PoolCost = Max(0, PoolRemaining);
    }
}

// Returns an amount clamped to the mission's choices, as a client could send any amount.
static function int ClampAmount(int Amount)
{
    if (default.AmountChoices.Length == 0)
    {
        return Amount;
    }

    return Clamp(Amount, default.AmountChoices[0], default.AmountChoices[default.AmountChoices.Length - 1]);
}

// Returns a schedule clamped to the mission's choices, as a client could send any.
static function int ClampSchedule(int ScheduleSeconds)
{
    if (default.ScheduleChoices.Length == 0)
    {
        return ScheduleSeconds;
    }

    return Clamp(
        ScheduleSeconds,
        default.ScheduleChoices[0],
        default.ScheduleChoices[default.ScheduleChoices.Length - 1]
        );
}

// Returns the number of salvoes the mission fires.
static function int GetSalvoCount(class<DHArtilleryShell> ShellClass, int RoundsPerGun, int DurationSeconds)
{
    return Max(1, ClampAmount(RoundsPerGun));
}

// Returns how many of a battery's guns fire in each salvo.
static function int GetSalvoGunCount(int GunCount)
{
    return GunCount;
}

// Returns how much the time between the shells of a salvo is scaled, for a shell.
static function float GetShellIntervalMultiplier(class<DHArtilleryShell> ShellClass)
{
    return default.ShellIntervalMultiplier;
}

// Returns the shells a mission of a package's munition fires at a number of batteries, before the
// package's shells left are taken into account. The mission reads whichever of rounds per gun
// and duration it takes.
static function int GetRoundCount(
    class<DHArtilleryPackage> PackageClass,
    int MunitionIndex,
    int RoundsPerGun,
    int DurationSeconds,
    int BatteryCount
    )
{
    if (PackageClass == none || MunitionIndex < 0 || MunitionIndex >= PackageClass.default.Munitions.Length)
    {
        return 0;
    }

    return GetSalvoGunCount(PackageClass.default.GunCount * Max(1, BatteryCount))
        * GetSalvoCount(PackageClass.default.Munitions[MunitionIndex].ShellClass, RoundsPerGun, DurationSeconds);
}

// Gets the range of times before a salvo: short, at the guns' intense rate, while the mission opens,
// then at their normal rate.
static function GetSalvoInterval(
    class<DHArtilleryShell> ShellClass,
    int SalvoIndex,
    out float MinSeconds,
    out float MaxSeconds
    )
{
    local float RoundsPerMinute;

    if (ShellClass == none)
    {
        MinSeconds = 10.0;
        MaxSeconds = 20.0;
        return;
    }

    RoundsPerMinute = ShellClass.default.NormalRoundsPerMinute;

    if (SalvoIndex < GetOpeningSalvoCount(ShellClass))
    {
        RoundsPerMinute = ShellClass.default.IntenseRoundsPerMinute;
    }

    GetRateInterval(RoundsPerMinute, MinSeconds, MaxSeconds);
}

// Returns how many salvoes a mission opens with at its guns' intense rate.
static function int GetOpeningSalvoCount(class<DHArtilleryShell> ShellClass)
{
    if (ShellClass == none || default.OpeningSeconds <= 0.0)
    {
        return 0;
    }

    return Round(ShellClass.default.IntenseRoundsPerMinute * default.OpeningSeconds / 60.0);
}

// Gets the range of times between salvoes fired at a rate of fire.
static function GetRateInterval(float RoundsPerMinute, out float MinSeconds, out float MaxSeconds)
{
    local float Seconds;

    Seconds = 60.0 / FMax(RoundsPerMinute, 0.1);
    MinSeconds = Seconds * (1.0 - default.SalvoIntervalJitter);
    MaxSeconds = Seconds * (1.0 + default.SalvoIntervalJitter);
}

// Returns the text for an amount choice: rounds per gun, or a duration for missions with one.
static function string GetAmountText(int Amount)
{
    if (default.bHasDuration)
    {
        return Repl(default.DurationText, "{0}", Amount / 60);
    }

    if (Amount == 1)
    {
        return default.RoundPerGunText;
    }

    return Repl(default.RoundsPerGunText, "{0}", Amount);
}

// Returns the text for the shells a mission fires.
static function string GetRoundCountText(int ShellCount)
{
    return Repl(default.RoundCountText, "{0}", ShellCount);
}

// Returns the text for what an order costs from its package's pool, given what the pool has left.
static function string GetCostText(int PoolCost, int PoolLeft, int ShellCount)
{
    return Repl(Repl(Repl(default.CostText, "{0}", PoolCost), "{1}", PoolLeft), "{2}", ShellCount);
}

// Returns where a gun aims, relative to the mark: evenly spaced along the guns' line. Sweeping guns
// move across their lane with each salvo, and once they have swept it, move to the next row. With a
// marked depth, the rows spread through it, as fire "searched" a target in range. Both start on
// the mark and work outwards, alternating sides, as in "search 200 by hundreds": the current
// range, then 100 yards over, 100 short, 200 over and 200 short.
static function Vector GetAimOffset(SFirePattern Pattern)
{
    local int Sweeps, Rows;

    Sweeps = Max(1, Pattern.SweepCount);
    Rows = GetSearchRowCount(Pattern.SalvoCount, Sweeps);

    return (Pattern.LineDirection
            * Pattern.GunSpacing
            * ((Pattern.GunIndex - ((Pattern.GunCount - 1) * 0.5))
                + (((GetCentreOutIndex(Pattern.SalvoIndex % Sweeps, Sweeps) + 0.5) / Sweeps) - 0.5)))
        + (Pattern.AdvanceDirection
            * GetDepth(Pattern.Depth, Rows, Pattern.ShellClass)
            * (((GetCentreOutIndex((Pattern.SalvoIndex / Sweeps) % Rows, Rows) + 0.5) / Rows) - 0.5));
}

// Returns which of Count evenly spaced places, numbered from one side, the Nth round falls on when
// rounds start in the middle and work outwards, alternating sides and the far side first. With an
// even count, the middle two places come first.
static function int GetCentreOutIndex(int N, int Count)
{
    local int Middle, Step;

    Middle = Count / 2;

    if (Count % 2 == 1)
    {
        Step = (N + 1) / 2;

        if (N % 2 == 1)
        {
            return Middle + Step;
        }

        return Middle - Step;
    }

    Step = N / 2;

    if (N % 2 == 0)
    {
        return Middle + Step;
    }

    return Middle - 1 - Step;
}

// Returns how many rows a mission's salvoes search through, once each sweep across the lane has
// taken its salvoes.
static function int GetSearchRowCount(int SalvoCount, int SweepCount)
{
    SweepCount = Max(1, SweepCount);

    return Max(1, (SalvoCount + SweepCount - 1) / SweepCount);
}

// Returns how many places each gun sweeps through to fill a marked line wider than its sheaf: as
// few as fill it, up to the most the mission allows, and no more than it has salvoes.
static function int GetSweepCount(
    float MarkedLength,
    int GunCount,
    ESheaf Sheaf,
    class<DHArtilleryShell> ShellClass,
    int SalvoCount
    )
{
    local float SheafWidth;

    SheafWidth = GunCount * GetGunSpacing(Sheaf, ShellClass);

    if (SheafWidth <= 0.0 || default.MaxSweepCount < 2)
    {
        return 1;
    }

    return Clamp(
        int(Ceil(FMin(MarkedLength, Class'DHUnits'.static.MetersToUnreal(default.MaxLineMeters)) / SheafWidth)),
        1,
        Min(Min(default.MaxSweepCount, ShellClass.default.MaxSweepCount), Max(1, SalvoCount))
        );
}

// Returns the sheaf that spreads the guns widest: open, if the caller can choose one.
static function ESheaf GetWidestSheaf(bool bHasSheaf)
{
    if (bHasSheaf)
    {
        return SHEAF_Open;
    }

    return SHEAF_Converged;
}

// Returns how deep the mission fires, in Unreal units, through the depth the caller marked, once
// any sweep along the marked line has taken its salvoes.
static function float GetFiredDepth(
    float MarkedDepth,
    float MarkedLength,
    int GunCount,
    ESheaf Sheaf,
    class<DHArtilleryShell> ShellClass,
    int SalvoCount
    )
{
    return GetDepth(
        MarkedDepth,
        GetSearchRowCount(SalvoCount, GetSweepCount(MarkedLength, GunCount, Sheaf, ShellClass, SalvoCount)),
        ShellClass
        );
}

// Returns how many lines a barrage lifts through, to draw on the map, or zero if it doesn't lift.
static function int GetLiftLineCount(int SalvoCount, class<DHArtilleryShell> ShellClass);
// Gets how a barrage that lifts times its lines: the salvoes on its first line and on each line after
// it, and how long each line is fired on.
static function GetLiftTiming(
    class<DHArtilleryShell> ShellClass,
    out int FirstLineSalvoCount,
    out int LineSalvoCount,
    out float SecondsPerLine
    );
// Gets the area a mission's shells scatter over, to draw on the map: half its length along the line
// and half its depth, or for a circle, its radius as the half length. Returns false for missions
// whose area is worked out from their aim points.
static function bool GetScatterArea(SFirePattern Pattern, out float HalfLength, out float HalfDepth);

// Returns a number from 0 up to 1 that looks random, but is the same each time for the same seed
// and index.
static function float GetSeededRandom(int Seed, int Index)
{
    local int Hash;

    Hash = Seed ^ (Index * 73856093);
    Hash = (Hash ^ (Hash >>> 13)) * 1274126177;
    Hash = Hash ^ (Hash >>> 16);

    return float(Hash & 0xFFFFFF) / 16777216.0;
}

// Returns how deep the mission fires, in Unreal units, given the depth the caller marked: up to its
// most, and only with at least two salvoes to spread through it.
static function float GetDepth(float MarkedDepth, int SalvoCount, class<DHArtilleryShell> ShellClass)
{
    if (!default.bUsesDepth || SalvoCount < 2)
    {
        return 0.0;
    }

    return FClamp(MarkedDepth, 0.0, Class'DHUnits'.static.MetersToUnreal(default.MaxDepthMeters));
}

// Returns how long a line the guns lay along a marked line, in Unreal units: the marked length,
// cut to what the guns can fill, sweeping if the mission can, and to the longest line a caller can
// mark. Zero means they don't spread along it.
static function float GetLineLength(
    float MarkedLength,
    int GunCount,
    ESheaf Sheaf,
    class<DHArtilleryShell> ShellClass,
    int SalvoCount
    )
{
    return FMin(
        FMin(MarkedLength, Class'DHUnits'.static.MetersToUnreal(default.MaxLineMeters)),
        GunCount
            * GetGunSpacing(Sheaf, ShellClass)
            * GetSweepCount(MarkedLength, GunCount, Sheaf, ShellClass, SalvoCount)
        );
}

// Returns the distance between neighbouring guns' aim points along the line, in Unreal units, or
// zero if every gun aims at the mark.
static function float GetGunSpacing(ESheaf Sheaf, class<DHArtilleryShell> ShellClass)
{
    local float BurstWidth;

    if (ShellClass == none)
    {
        return 0.0;
    }

    BurstWidth = Class'DHUnits'.static.MetersToUnreal(ShellClass.default.BurstWidthMeters);

    switch (Sheaf)
    {
        case SHEAF_Parallel:
            return 0.5 * BurstWidth;
        case SHEAF_Open:
            return BurstWidth;
        default:
            return 0.0;
    }
}

defaultproperties
{
    MenuName="Fire Mission"
    DelayMultiplier=1.0
    CooldownMultiplier=1.0
    ShellIntervalMultiplier=1.0
    MaxLineMeters=500.0
    MinLineMeters=20.0
    MaxTargetShiftMeters=100.0
    MaxMarkedDepthMeters=300.0
    MaxSweepCount=1
    OpeningSeconds=60.0
    SalvoIntervalJitter=0.15
    bUsesDepth=true
    MaxDepthMeters=200.0
    bCanFireAirbursts=true
    RoundPerGunText="1 round per gun"
    RoundsPerGunText="{0} rounds per gun"
    DurationText="{0} min"
    RoundCountText="{0} rounds"
    CostText="{2} of {1} rounds"
}
