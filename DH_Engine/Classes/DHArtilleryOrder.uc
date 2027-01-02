//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A fire mission prepared on the fire support panel and sent from the radio.
// Client side: the server checks the order again when it's sent.
//==============================================================================

class DHArtilleryOrder extends Object
    dependson(DHArtilleryMission);

var DHRadio Radio;
var int TeamIndex;
var int ArtilleryTypeIndex;
var class<DHArtilleryPackage> PackageClass;
var int PackageBatteryCount; // The batteries the package fires together.
var class<DHArtilleryMission> MissionClass;
var class<DHArtilleryScale> ScaleClass;
var int BatteryCount; // At the Battery scale, how many of the package's batteries fire. 0 means all.
var int MunitionIndex;
var DHArtilleryMission.ESheaf Sheaf;
var int RoundsPerGun;
var int DurationSeconds;
var int ScheduleSeconds; // For scheduled missions, how long from the order until the fire lands.

var localized string SheafNames[3];
var localized string ScheduleText;

// Returns a new order with the same choices.
function DHArtilleryOrder Copy()
{
    local DHArtilleryOrder Order;

    Order = new Class'DHArtilleryOrder';
    Order.Radio = Radio;
    Order.TeamIndex = TeamIndex;
    Order.ArtilleryTypeIndex = ArtilleryTypeIndex;
    Order.PackageClass = PackageClass;
    Order.PackageBatteryCount = PackageBatteryCount;
    Order.MissionClass = MissionClass;
    Order.ScaleClass = ScaleClass;
    Order.BatteryCount = BatteryCount;
    Order.MunitionIndex = MunitionIndex;
    Order.Sheaf = Sheaf;
    Order.RoundsPerGun = RoundsPerGun;
    Order.DurationSeconds = DurationSeconds;
    Order.ScheduleSeconds = ScheduleSeconds;

    return Order;
}

// Returns the team's artillery doctrine, or none if it can't be found.
function class<DHArtilleryDoctrine> GetDoctrineClass(LevelInfo Level)
{
    local DH_LevelInfo LI;
    local class<DHArtilleryLoadout> LoadoutClass;

    LI = Class'DH_LevelInfo'.static.GetInstance(Level);

    if (LI == none)
    {
        return none;
    }

    LoadoutClass = LI.GetTeamArtilleryLoadoutClass(TeamIndex);

    if (LoadoutClass == none)
    {
        return none;
    }

    return LoadoutClass.default.DoctrineClass;
}

// Gets the scales the player can order the mission at, with the batteries each choice fires. The
// package's own batteries come first, from one to all of them, then the larger scales.
function GetScaleChoices(DHPlayer PC, out array<class<DHArtilleryScale> > Choices, out array<int> BatteryCounts)
{
    local class<DHArtilleryDoctrine> DoctrineClass;
    local int i, j;

    Choices.Length = 0;
    BatteryCounts.Length = 0;

    if (PC == none || MissionClass == none || PackageClass == none)
    {
        return;
    }

    DoctrineClass = GetDoctrineClass(PC.Level);

    if (DoctrineClass == none)
    {
        return;
    }

    for (i = 0; i < DoctrineClass.default.Scales.Length; ++i)
    {
        if (DoctrineClass.default.Scales[i] == none
            || !DoctrineClass.static.CanOrderScale(PC, DoctrineClass.default.Scales[i]))
        {
            continue;
        }

        // Missions without a scale choice and packages outside the doctrine are fired by the
        // package's own batteries, a larger scale must add batteries, and some scales are for
        // scheduled missions only.
        if ((!(MissionClass.default.bHasScale && PackageClass.default.bUsesDoctrine)
                && DoctrineClass.default.Scales[i].default.BatteryCount > 1)
            || !DoctrineClass.default.Scales[i].static.CanBeFiredBy(PackageClass, PackageBatteryCount)
            || (DoctrineClass.default.Scales[i].default.bRequiresSchedule && !MissionClass.default.bIsScheduled))
        {
            continue;
        }

        if (DoctrineClass.default.Scales[i].default.BatteryCount > 1)
        {
            BatteryCounts[Choices.Length] = 0;
            Choices[Choices.Length] = DoctrineClass.default.Scales[i];
            continue;
        }

        for (j = 1; j <= Max(1, PackageBatteryCount); ++j)
        {
            BatteryCounts[Choices.Length] = j;
            Choices[Choices.Length] = DoctrineClass.default.Scales[i];
        }
    }
}

// Returns the number of batteries the order fires.
function int GetBatteryCount()
{
    if (ScaleClass == none)
    {
        return Max(1, PackageBatteryCount);
    }

    return ScaleClass.static.GetBatteryCount(PackageBatteryCount, BatteryCount);
}

// Returns whether the caller chooses a sheaf, which both the mission and the package must allow.
function bool HasSheaf()
{
    return MissionClass != none
        && MissionClass.default.bHasSheaf
        && PackageClass != none
        && PackageClass.default.bHasSheaf;
}

// Gets the missions the team's doctrine allows that can fire one of the package's munitions.
function GetMissionChoices(LevelInfo Level, out array<class<DHArtilleryMission> > Choices)
{
    local class<DHArtilleryDoctrine> DoctrineClass;
    local class<DHArtilleryMission> Candidate;
    local int i, j;

    Choices.Length = 0;
    DoctrineClass = GetDoctrineClass(Level);

    if (DoctrineClass == none || PackageClass == none)
    {
        return;
    }

    // The doctrine's missions, then the package's own.
    for (i = 0; i < DoctrineClass.default.Missions.Length + PackageClass.default.Missions.Length; ++i)
    {
        if (i >= DoctrineClass.default.Missions.Length)
        {
            Candidate = PackageClass.default.Missions[i - DoctrineClass.default.Missions.Length];
        }
        else if (PackageClass.default.bUsesDoctrine)
        {
            Candidate = DoctrineClass.default.Missions[i];
        }
        else
        {
            continue;
        }

        if (Candidate == none)
        {
            continue;
        }

        for (j = 0; j < PackageClass.default.Munitions.Length; ++j)
        {
            if (Candidate.static.CanFire(PackageClass, j))
            {
                Choices[Choices.Length] = Candidate;
                break;
            }
        }
    }
}

// Gets the indices of the package's munitions that the mission can fire.
function GetMunitionChoices(out array<int> Choices)
{
    local int i;

    Choices.Length = 0;

    if (PackageClass == none || MissionClass == none)
    {
        return;
    }

    for (i = 0; i < PackageClass.default.Munitions.Length; ++i)
    {
        if (MissionClass.static.CanFire(PackageClass, i))
        {
            Choices[Choices.Length] = i;
        }
    }
}

// Gets the amounts the caller can choose: rounds per gun, or durations in seconds.
function GetAmountChoices(out array<int> Choices)
{
    local int i, Amount;

    Choices.Length = 0;

    if (MissionClass == none)
    {
        return;
    }

    // Larger scales limit the rounds per gun, so choices outside the limits become the nearest limit.
    for (i = 0; i < MissionClass.default.AmountChoices.Length; ++i)
    {
        Amount = MissionClass.default.AmountChoices[i];

        if (!MissionClass.default.bHasDuration && ScaleClass != none)
        {
            Amount = ScaleClass.static.ClampRoundsPerGun(Amount);
        }

        if (Choices.Length == 0 || Choices[Choices.Length - 1] != Amount)
        {
            Choices[Choices.Length] = Amount;
        }
    }
}

// Returns the text for an amount choice.
function string GetAmountText(int Amount)
{
    if (MissionClass == none)
    {
        return "";
    }

    return MissionClass.static.GetAmountText(Amount);
}

// Returns the shells the order would fire with an amount, given the shells the package has left.
function int GetShellCount(int Amount, int RoundsRemaining)
{
    local int PoolCost, ShellCount;

    if (MissionClass == none)
    {
        return 0;
    }

    // The mission reads whichever of rounds per gun and duration it takes.
    MissionClass.static.GetMissionCost(
        PackageClass, MunitionIndex, Amount, Amount, GetBatteryCount(), RoundsRemaining, PoolCost, ShellCount
        );

    return ShellCount;
}

// Returns the shells left in the pool of the order's package.
function int GetRoundsLeft(DHGameReplicationInfo GRI)
{
    if (GRI == none || ArtilleryTypeIndex < 0 || ArtilleryTypeIndex >= arraycount(GRI.ArtilleryTypeInfos))
    {
        return 0;
    }

    return Max(
        0,
        GRI.ArtilleryTypeInfos[ArtilleryTypeIndex].Limit - GRI.ArtilleryTypeInfos[ArtilleryTypeIndex].UsedCount
        );
}

// Returns how long the team must wait to fire the order's scale, or zero if it can now.
function int GetScaleCooldownSeconds(DHGameReplicationInfo GRI)
{
    if (ScaleClass == none || !ScaleClass.static.IsLarge() || GRI == none)
    {
        return 0;
    }

    return Max(0, GRI.GetNextLargeMissionElapsedTime(TeamIndex) - GRI.ElapsedTime);
}

// Gets the length of the line the player marked and the shell the order fires, and the sheaf it
// fires in. Returns false if the mission won't follow a marked line.
function bool GetMarkedLine(
    DHPlayer PC,
    out float MarkedLength,
    out class<DHArtilleryShell> ShellClass,
    out DHArtilleryMission.ESheaf FiredSheaf
    )
{
    local Vector Direction;

    if (PC == none
        || MissionClass == none
        || !MissionClass.default.bUsesMarkedLine
        || PackageClass == none
        || MunitionIndex < 0
        || MunitionIndex >= PackageClass.default.Munitions.Length
        || !PC.GetArtilleryLineDirection(Direction, MarkedLength))
    {
        return false;
    }

    ShellClass = PackageClass.default.Munitions[MunitionIndex].ShellClass;
    FiredSheaf = Sheaf;

    if (!PackageClass.default.bHasSheaf)
    {
        FiredSheaf = SHEAF_Converged;
    }

    return true;
}

// Returns how long a line, in metres, the order's guns will lay along the line the player marked,
// as the fire mission works it out. Zero means they won't spread along it.
function int GetMarkedLineMeters(DHPlayer PC)
{
    local float MarkedLength;
    local class<DHArtilleryShell> ShellClass;
    local DHArtilleryMission.ESheaf FiredSheaf;

    if (!GetMarkedLine(PC, MarkedLength, ShellClass, FiredSheaf))
    {
        return 0;
    }

    return int(
        Class'DHUnits'.static.UnrealToMeters(
            MissionClass.static.GetLineLength(
                MarkedLength, Max(1, PackageClass.default.GunCount) * GetBatteryCount(), FiredSheaf, ShellClass,
                MissionClass.static.GetSalvoCount(ShellClass, RoundsPerGun, DurationSeconds)
                )
            )
        );
}

// Returns how deep, in metres, the order will fire through the depth the player marked, as the fire
// mission works it out.
function int GetMarkedDepthMeters(DHPlayer PC)
{
    local float MarkedLength;
    local class<DHArtilleryShell> ShellClass;
    local DHArtilleryMission.ESheaf FiredSheaf;

    if (!GetMarkedLine(PC, MarkedLength, ShellClass, FiredSheaf))
    {
        return 0;
    }

    return int(
        Class'DHUnits'.static.UnrealToMeters(
            MissionClass.static.GetFiredDepth(
                PC.SavedArtilleryDepth, MarkedLength, Max(1, PackageClass.default.GunCount) * GetBatteryCount(),
                FiredSheaf, ShellClass, MissionClass.static.GetSalvoCount(ShellClass, RoundsPerGun, DurationSeconds)
                )
            )
        );
}

// Returns the text for the shells the order would fire, given what its package has left.
function string GetShellCountText(DHGameReplicationInfo GRI)
{
    if (MissionClass == none)
    {
        return "";
    }

    return MissionClass.static.GetRoundCountText(GetShellCount(GetAmount(), GetRoundsLeft(GRI)));
}

// Returns the text for what the order costs from its package's pool, and the shells it fires.
function string GetCostText(DHGameReplicationInfo GRI)
{
    local int RoundsLeft, PoolCost, ShellCount;

    if (MissionClass == none)
    {
        return "";
    }

    RoundsLeft = GetRoundsLeft(GRI);
    MissionClass.static.GetMissionCost(
        PackageClass, MunitionIndex, GetAmount(), GetAmount(), GetBatteryCount(), RoundsLeft, PoolCost, ShellCount
        );

    return MissionClass.static.GetCostText(PoolCost, RoundsLeft, ShellCount);
}

// Returns the text for a schedule, such as "lands in 3 min".
static function string GetScheduleText(int Seconds)
{
    return Repl(default.ScheduleText, "{0}", Seconds / 60);
}

// Returns the chosen amount: rounds per gun, or the duration for missions that take one.
function int GetAmount()
{
    if (MissionClass != none && MissionClass.default.bHasDuration)
    {
        return DurationSeconds;
    }

    return RoundsPerGun;
}

// Sets the chosen amount.
function SetAmount(int Amount)
{
    if (MissionClass != none && MissionClass.default.bHasDuration)
    {
        DurationSeconds = Amount;
    }
    else
    {
        RoundsPerGun = Amount;
    }
}

// Returns a one-line summary, such as "Field Artillery, Concentration, HE, Parallel, 3 rounds per gun".
function string GetSummary()
{
    local string Summary;

    if (PackageClass == none
        || MissionClass == none
        || MunitionIndex < 0
        || MunitionIndex >= PackageClass.default.Munitions.Length)
    {
        return "";
    }

    Summary = PackageClass.default.MenuName $ "," @ MissionClass.default.MenuName;

    if (ScaleClass != none && GetBatteryCount() > 1)
    {
        Summary = Summary $ "," @ ScaleClass.static.GetMenuName(PackageClass, GetBatteryCount());
    }

    if (PackageClass.default.Munitions[MunitionIndex].MunitionClass != none)
    {
        Summary = Summary $ "," @ PackageClass.default.Munitions[MunitionIndex].MunitionClass.default.MenuName;
    }

    if (HasSheaf())
    {
        Summary = Summary $ "," @ default.SheafNames[Sheaf];
    }

    Summary = Summary $ "," @ GetAmountText(GetAmount());

    if (MissionClass.default.bIsScheduled)
    {
        Summary = Summary $ "," @ GetScheduleText(MissionClass.static.ClampSchedule(ScheduleSeconds));
    }

    return Summary;
}

// Makes every choice one the order can still take, after an earlier choice changed or the
// package's batteries did: a choice that is no longer offered becomes the first one offered, except
// a scale, which becomes all of the package's own batteries if it can, and an amount becomes the
// nearest one.
function FillChoices(DHPlayer PC)
{
    local array<class<DHArtilleryMission> > Missions;
    local array<class<DHArtilleryScale> > Scales;
    local array<int> Choices;
    local int i, Nearest;

    if (PC == none)
    {
        return;
    }

    GetMissionChoices(PC.Level, Missions);

    for (i = 0; i < Missions.Length; ++i)
    {
        if (Missions[i] == MissionClass)
        {
            break;
        }
    }

    if (i == Missions.Length)
    {
        MissionClass = none;

        if (Missions.Length > 0)
        {
            MissionClass = Missions[0];
        }
    }

    GetScaleChoices(PC, Scales, Choices);

    for (i = 0; i < Scales.Length; ++i)
    {
        if (Scales[i] == ScaleClass && Choices[i] == BatteryCount)
        {
            break;
        }
    }

    if (i == Scales.Length)
    {
        ScaleClass = none;
        BatteryCount = 0;

        if (Scales.Length > 0)
        {
            Nearest = 0;

            for (i = 1; i < Scales.Length; ++i)
            {
                if (Choices[i] == Max(1, PackageBatteryCount))
                {
                    Nearest = i;
                }
            }

            ScaleClass = Scales[Nearest];
            BatteryCount = Choices[Nearest];
        }
    }

    GetMunitionChoices(Choices);

    for (i = 0; i < Choices.Length; ++i)
    {
        if (Choices[i] == MunitionIndex)
        {
            break;
        }
    }

    if (i == Choices.Length && Choices.Length > 0)
    {
        MunitionIndex = Choices[0];
    }

    GetAmountChoices(Choices);

    if (Choices.Length > 0)
    {
        Nearest = 0;

        for (i = 1; i < Choices.Length; ++i)
        {
            if (Abs(Choices[i] - GetAmount()) < Abs(Choices[Nearest] - GetAmount()))
            {
                Nearest = i;
            }
        }

        SetAmount(Choices[Nearest]);
    }

    if (MissionClass != none && MissionClass.default.bIsScheduled && MissionClass.default.ScheduleChoices.Length > 0)
    {
        for (i = 0; i < MissionClass.default.ScheduleChoices.Length; ++i)
        {
            if (MissionClass.default.ScheduleChoices[i] == ScheduleSeconds)
            {
                break;
            }
        }

        if (i == MissionClass.default.ScheduleChoices.Length)
        {
            ScheduleSeconds = MissionClass.default.ScheduleChoices[0];
        }
    }
}

defaultproperties
{
    Sheaf=SHEAF_Parallel
    RoundsPerGun=3
    DurationSeconds=120

    SheafNames(0)="Converged"
    SheafNames(1)="Parallel"
    SheafNames(2)="Open"
    ScheduleText="lands in {0} min"
    ScheduleSeconds=180
}
