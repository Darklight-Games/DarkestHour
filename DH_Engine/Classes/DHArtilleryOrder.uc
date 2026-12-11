//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A fire mission being ordered on the radio, built up one step at a time by
// DHCommandMenu_ArtilleryOrder. Client side: the server checks the finished
// order again when it's sent.
//==============================================================================

class DHArtilleryOrder extends Object
    dependson(DHArtilleryMission);

// The steps of an order, in the order they are asked.
enum EStep
{
    STEP_Mission,
    STEP_Munition,
    STEP_Sheaf,
    STEP_Amount,
    STEP_FireForEffect,
};

var DHRadio Radio;
var int TeamIndex;
var int ArtilleryTypeIndex;
var class<DHArtilleryPackage> PackageClass;
var class<DHArtilleryMission> MissionClass;
var int MunitionIndex;
var DHArtilleryMission.ESheaf Sheaf;
var int RoundsPerGun;
var int DurationSeconds;

var localized string SheafNames[3];
var localized string RoundPerGunText;
var localized string RoundsPerGunText;
var localized string DurationText;
var localized string ShellCountText;

// Returns a new order with the same choices.
function DHArtilleryOrder Copy()
{
    local DHArtilleryOrder Order;

    Order = new Class'DHArtilleryOrder';
    Order.Radio = Radio;
    Order.TeamIndex = TeamIndex;
    Order.ArtilleryTypeIndex = ArtilleryTypeIndex;
    Order.PackageClass = PackageClass;
    Order.MissionClass = MissionClass;
    Order.MunitionIndex = MunitionIndex;
    Order.Sheaf = Sheaf;
    Order.RoundsPerGun = RoundsPerGun;
    Order.DurationSeconds = DurationSeconds;

    return Order;
}

// Gets the missions the team's doctrine allows that can fire one of the package's munitions.
function GetMissionChoices(LevelInfo Level, out array<class<DHArtilleryMission> > Choices)
{
    local DH_LevelInfo LI;
    local class<DHArtilleryLoadout> LoadoutClass;
    local class<DHArtilleryDoctrine> DoctrineClass;
    local int i, j;

    Choices.Length = 0;
    LI = Class'DH_LevelInfo'.static.GetInstance(Level);

    if (LI == none || PackageClass == none)
    {
        return;
    }

    LoadoutClass = LI.GetTeamArtilleryLoadoutClass(TeamIndex);

    if (LoadoutClass != none)
    {
        DoctrineClass = LoadoutClass.default.DoctrineClass;
    }

    if (DoctrineClass == none)
    {
        return;
    }

    for (i = 0; i < DoctrineClass.default.Missions.Length; ++i)
    {
        if (DoctrineClass.default.Missions[i] == none)
        {
            continue;
        }

        for (j = 0; j < PackageClass.default.Munitions.Length; ++j)
        {
            if (DoctrineClass.default.Missions[i].static.CanFire(PackageClass, j))
            {
                Choices[Choices.Length] = DoctrineClass.default.Missions[i];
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
    local int i;

    Choices.Length = 0;

    if (MissionClass == none)
    {
        return;
    }

    if (MissionClass.default.bHasDuration)
    {
        for (i = MissionClass.default.MinDurationSeconds; i <= MissionClass.default.MaxDurationSeconds; i += 60)
        {
            Choices[Choices.Length] = i;
        }

        return;
    }

    for (i = 1; i <= MissionClass.default.MaxRoundsPerGun; i += 2)
    {
        Choices[Choices.Length] = i;
    }
}

// Returns the text for an amount choice.
function string GetAmountText(int Amount)
{
    if (MissionClass != none && MissionClass.default.bHasDuration)
    {
        return Repl(default.DurationText, "{0}", Amount / 60);
    }

    if (Amount == 1)
    {
        return default.RoundPerGunText;
    }

    return Repl(default.RoundsPerGunText, "{0}", Amount);
}

// Returns the shells the order would fire with an amount, given the shells the package has left.
function int GetShellCount(int Amount, int RoundsRemaining)
{
    local int SalvoCount;

    if (PackageClass == none
        || MissionClass == none
        || MunitionIndex < 0
        || MunitionIndex >= PackageClass.default.Munitions.Length)
    {
        return 0;
    }

    // The mission reads whichever of rounds per gun and duration it takes.
    SalvoCount = MissionClass.static.GetSalvoCount(
        PackageClass.default.Munitions[MunitionIndex].ShellClass,
        Amount,
        Amount
        );

    return Clamp(PackageClass.default.GunCount * SalvoCount, 0, RoundsRemaining);
}

// Returns the text for a shell count.
static function string GetShellCountText(int ShellCount)
{
    return Repl(default.ShellCountText, "{0}", ShellCount);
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

    if (PackageClass.default.Munitions[MunitionIndex].MunitionClass != none)
    {
        Summary = Summary $ "," @ PackageClass.default.Munitions[MunitionIndex].MunitionClass.default.MenuName;
    }

    if (MissionClass.default.bHasSheaf)
    {
        Summary = Summary $ "," @ default.SheafNames[Sheaf];
    }

    return Summary $ "," @ GetAmountText(GetAmount());
}

// Returns whether the caller has a choice to make at a step. A step with only one option is
// filled in, and bIsBlocked is set to 1 if a step has no options, so the order can't go on. It is
// a byte because UnrealScript doesn't allow bool out parameters.
function bool IsChoiceNeeded(EStep Step, LevelInfo Level, out byte bIsBlocked)
{
    local array<class<DHArtilleryMission> > Missions;
    local array<int> Choices;

    bIsBlocked = 0;

    switch (Step)
    {
        case STEP_Mission:
            GetMissionChoices(Level, Missions);

            if (Missions.Length == 1)
            {
                MissionClass = Missions[0];
            }

            bIsBlocked = byte(Missions.Length == 0);
            return Missions.Length > 1;
        case STEP_Munition:
            GetMunitionChoices(Choices);

            if (Choices.Length == 1)
            {
                MunitionIndex = Choices[0];
            }

            bIsBlocked = byte(Choices.Length == 0);
            return Choices.Length > 1;
        case STEP_Sheaf:
            return MissionClass != none && MissionClass.default.bHasSheaf;
        default:
            return true;
    }
}

// Pushes the menu for the first step, from FirstStep on, that has a choice to make. Steps with
// only one option are filled in and skipped.
function PushNextStep(DHCommandInteraction Interaction, int FirstStep)
{
    local int Step;
    local byte bIsBlocked;

    if (Interaction == none || Interaction.ViewportOwner == none || Interaction.ViewportOwner.Actor == none)
    {
        return;
    }

    for (Step = FirstStep; !IsChoiceNeeded(EStep(Step), Interaction.ViewportOwner.Actor.Level, bIsBlocked); ++Step)
    {
        if (bIsBlocked != 0)
        {
            return;
        }
    }

    Interaction.PushMenu("DH_Engine.DHCommandMenu_ArtilleryOrder", self, Step);
}

// Pushes the Fire For Effect step, as Repeat last mission does.
function PushFireForEffect(DHCommandInteraction Interaction)
{
    local EStep Step;

    Step = STEP_FireForEffect;

    if (Interaction != none)
    {
        Interaction.PushMenu("DH_Engine.DHCommandMenu_ArtilleryOrder", self, Step);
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
    RoundPerGunText="1 round per gun"
    RoundsPerGunText="{0} rounds per gun"
    DurationText="{0} min"
    ShellCountText="{0} shells"
}
