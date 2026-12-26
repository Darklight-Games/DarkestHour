//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// One step of ordering a fire mission on the radio: the mission, scale,
// munition, sheaf, rounds per gun or duration, schedule, then Fire For Effect,
// which sends the order. Steps that offer no choice are skipped. MenuObject is
// the DHArtilleryOrder and MenuInteger is the step.
//==============================================================================

class DHCommandMenu_ArtilleryOrder extends DHCommandMenu
    dependson(DHArtilleryMission)
    dependson(DHArtilleryOrder);

var DHArtilleryOrder Order;
var DHArtilleryOrder.EStep Step;

var localized string FireForEffectText;
var localized string MarkedLineText;
var localized string MarkedDepthText;

// Builds the options for the step.
function Setup()
{
    local array<class<DHArtilleryMission> > Missions;
    local array<class<DHArtilleryScale> > Scales;
    local array<int> Choices;
    local Option O;
    local int i;

    Order = DHArtilleryOrder(MenuObject);
    Step = EStep(MenuInteger);

    if (Order == none || Order.PackageClass == none || GetPlayerController() == none)
    {
        super.Setup();
        return;
    }

    switch (Step)
    {
        case STEP_Mission:
            Order.GetMissionChoices(GetPlayerController().Level, Missions);

            for (i = 0; i < Missions.Length; ++i)
            {
                O.ActionText = Missions[i].default.MenuName;
                O.OptionalObject = Missions[i];
                Options[Options.Length] = O;
            }
            break;
        case STEP_Scale:
            Order.GetScaleChoices(GetPlayerController(), Scales, Choices);

            for (i = 0; i < Scales.Length; ++i)
            {
                O.ActionText = Scales[i].static.GetMenuName(
                    Order.PackageClass,
                    Scales[i].static.GetBatteryCount(Order.PackageBatteryCount, Choices[i])
                    );
                O.OptionalObject = Scales[i];
                O.OptionalInteger = Choices[i];
                Options[Options.Length] = O;
            }
            break;
        case STEP_Munition:
            Order.GetMunitionChoices(Choices);

            for (i = 0; i < Choices.Length; ++i)
            {
                O.ActionText = "";

                if (Order.PackageClass.default.Munitions[Choices[i]].MunitionClass != none)
                {
                    O.ActionText = Order.PackageClass.default.Munitions[Choices[i]].MunitionClass.default.MenuName;
                }

                O.OptionalInteger = Choices[i];
                Options[Options.Length] = O;
            }
            break;
        case STEP_Sheaf:
            for (i = 0; i < arraycount(Order.SheafNames); ++i)
            {
                O.ActionText = Order.default.SheafNames[i];
                O.OptionalInteger = i;
                Options[Options.Length] = O;
            }
            break;
        case STEP_Schedule:
            for (i = 0; i < Order.MissionClass.default.ScheduleChoices.Length; ++i)
            {
                O.ActionText = Order.GetScheduleText(Order.MissionClass.default.ScheduleChoices[i]);
                O.OptionalInteger = Order.MissionClass.default.ScheduleChoices[i];
                Options[Options.Length] = O;
            }
            break;
        case STEP_Amount:
            Order.GetAmountChoices(Choices);

            for (i = 0; i < Choices.Length; ++i)
            {
                O.ActionText = Order.GetAmountText(Choices[i]);
                O.OptionalInteger = Choices[i];
                Options[Options.Length] = O;
            }
            break;
        default:
            O.ActionText = default.FireForEffectText;
            Options[Options.Length] = O;
            break;
    }

    super.Setup();
}

// Returns the shells the package has left.
function int GetRoundsRemaining()
{
    if (Order == none
        || Interaction == none
        || Interaction.GRI == none
        || Order.ArtilleryTypeIndex < 0
        || Order.ArtilleryTypeIndex >= arraycount(Interaction.GRI.ArtilleryTypeInfos))
    {
        return 0;
    }

    return Interaction.GRI.ArtilleryTypeInfos[Order.ArtilleryTypeIndex].Limit
        - Interaction.GRI.ArtilleryTypeInfos[Order.ArtilleryTypeIndex].UsedCount;
}

// Shows the shell cost of each amount, and the summary of the order at Fire For Effect.
function GetOptionRenderInfo(int OptionIndex, out OptionRenderInfo ORI)
{
    local int LineMeters, DepthMeters;

    super.GetOptionRenderInfo(OptionIndex, ORI);

    if (Order == none || OptionIndex < 0 || OptionIndex >= Options.Length)
    {
        return;
    }

    switch (Step)
    {
        case STEP_Scale:
            if (GetScaleCooldownSeconds(class<DHArtilleryScale>(Options[OptionIndex].OptionalObject)) > 0)
            {
                ORI.InfoColor = Class'UColor'.default.Red;
                ORI.InfoIcon = Texture'DH_GUI_tex.StopWatch';
                ORI.InfoText[0] = Class'TimeSpan'.static.ToString(
                    GetScaleCooldownSeconds(class<DHArtilleryScale>(Options[OptionIndex].OptionalObject))
                    );
            }
            break;
        case STEP_Amount:
            ORI.InfoText[0] = Order.GetShellCountText(
                Order.GetShellCount(Options[OptionIndex].OptionalInteger, GetRoundsRemaining())
                );
            break;
        case STEP_FireForEffect:
            ORI.InfoText[0] = Order.GetSummary();

            LineMeters = GetMarkedLineMeters();

            if (LineMeters > 0)
            {
                ORI.InfoText[0] = ORI.InfoText[0] $ "," @ Repl(default.MarkedLineText, "{0}", LineMeters);
            }

            DepthMeters = GetMarkedDepthMeters();

            if (DepthMeters > 0)
            {
                ORI.InfoText[0] = ORI.InfoText[0] $ "," @ Repl(default.MarkedDepthText, "{0}", DepthMeters);
            }

            ORI.InfoText[1] = Order.GetShellCountText(Order.GetShellCount(Order.GetAmount(), GetRoundsRemaining()));
            break;
        default:
            break;
    }
}

// Returns how long the team must wait to fire at a large scale, or zero if it can now.
function int GetScaleCooldownSeconds(class<DHArtilleryScale> ScaleClass)
{
    if (ScaleClass == none || !ScaleClass.static.IsLarge() || Order == none || Interaction.GRI == none)
    {
        return 0;
    }

    return Max(0, Interaction.GRI.GetNextLargeMissionElapsedTime(Order.TeamIndex) - Interaction.GRI.ElapsedTime);
}

// Gets the length of the line the player marked and the shell the order fires, for the order's
// mission. Returns false if the mission won't follow a marked line.
function bool GetMarkedLine(out float MarkedLength, out class<DHArtilleryShell> ShellClass)
{
    local Vector Direction;

    if (Order == none
        || Order.MissionClass == none
        || !Order.MissionClass.default.bUsesMarkedLine
        || Order.PackageClass == none
        || Order.MunitionIndex < 0
        || Order.MunitionIndex >= Order.PackageClass.default.Munitions.Length
        || GetPlayerController() == none
        || !GetPlayerController().GetArtilleryLineDirection(Direction, MarkedLength))
    {
        return false;
    }

    ShellClass = Order.PackageClass.default.Munitions[Order.MunitionIndex].ShellClass;

    return true;
}

// Returns how long a line, in metres, the order's guns will lay along the line the player marked,
// as the fire mission works it out. Zero means they won't spread along it.
function int GetMarkedLineMeters()
{
    local float MarkedLength;
    local class<DHArtilleryShell> ShellClass;
    local DHArtilleryMission.ESheaf Sheaf;

    if (!GetMarkedLine(MarkedLength, ShellClass))
    {
        return 0;
    }

    Sheaf = Order.Sheaf;

    if (!Order.PackageClass.default.bHasSheaf)
    {
        Sheaf = SHEAF_Converged;
    }

    return int(
        Class'DHUnits'.static.UnrealToMeters(
            Order.MissionClass.static.GetLineLength(
                MarkedLength, Max(1, Order.PackageClass.default.GunCount) * Order.GetBatteryCount(), Sheaf, ShellClass,
                Order.MissionClass.static.GetSalvoCount(ShellClass, Order.RoundsPerGun, Order.DurationSeconds)
                )
            )
        );
}

// Returns how deep, in metres, the order will fire through the depth the player marked, as the
// fire mission works it out.
function int GetMarkedDepthMeters()
{
    local float MarkedLength;
    local class<DHArtilleryShell> ShellClass;
    local DHArtilleryMission.ESheaf Sheaf;

    if (!GetMarkedLine(MarkedLength, ShellClass))
    {
        return 0;
    }

    Sheaf = Order.Sheaf;

    if (!Order.PackageClass.default.bHasSheaf)
    {
        Sheaf = SHEAF_Converged;
    }

    return int(
        Class'DHUnits'.static.UnrealToMeters(
            Order.MissionClass.static.GetFiredDepth(
                GetPlayerController().SavedArtilleryDepth, MarkedLength,
                Max(1, Order.PackageClass.default.GunCount) * Order.GetBatteryCount(), Sheaf, ShellClass,
                Order.MissionClass.static.GetSalvoCount(ShellClass, Order.RoundsPerGun, Order.DurationSeconds)
                )
            )
        );
}

// Records the choice and moves to the next step, or sends the order at Fire For Effect.
function OnSelect(int OptionIndex, Vector Location, optional Vector HitNormal)
{
    local DHPlayer PC;

    PC = GetPlayerController();

    if (PC == none || Order == none || OptionIndex < 0 || OptionIndex >= Options.Length)
    {
        return;
    }

    switch (Step)
    {
        case STEP_Mission:
            Order.MissionClass = class<DHArtilleryMission>(Options[OptionIndex].OptionalObject);
            break;
        case STEP_Scale:
            Order.ScaleClass = class<DHArtilleryScale>(Options[OptionIndex].OptionalObject);
            Order.BatteryCount = Options[OptionIndex].OptionalInteger;
            break;
        case STEP_Munition:
            Order.MunitionIndex = Options[OptionIndex].OptionalInteger;
            break;
        case STEP_Sheaf:
            Order.Sheaf = ESheaf(Options[OptionIndex].OptionalInteger);
            break;
        case STEP_Schedule:
            Order.ScheduleSeconds = Options[OptionIndex].OptionalInteger;
            break;
        case STEP_Amount:
            Order.SetAmount(Options[OptionIndex].OptionalInteger);
            break;
        default:
            PC.ServerRequestArtillery(
                Order.Radio, Order.ArtilleryTypeIndex, Order.MissionClass, Order.MunitionIndex, Order.Sheaf,
                Order.RoundsPerGun, Order.DurationSeconds, Order.ScaleClass, Order.ScheduleSeconds, Order.BatteryCount
                );
            // The radio is set again when the order is repeated, so the copy doesn't keep it.
            PC.LastArtilleryOrder = Order.Copy();
            PC.LastArtilleryOrder.Radio = none;
            Interaction.Hide();
            return;
    }

    Order.PushNextStep(Interaction, MenuInteger + 1);
}

// A large scale is disabled while the team waits for its next large mission, and Fire For Effect
// while the package can't be called or the scale isn't ready.
function bool IsOptionDisabled(int OptionIndex)
{
    if (Order == none || Interaction.GRI == none || OptionIndex < 0 || OptionIndex >= Options.Length)
    {
        return true;
    }

    switch (Step)
    {
        case STEP_Scale:
            return GetScaleCooldownSeconds(class<DHArtilleryScale>(Options[OptionIndex].OptionalObject)) > 0;
        case STEP_FireForEffect:
            return Interaction.GRI.GetArtilleryTypeError(GetPlayerController(), Order.ArtilleryTypeIndex)
                != ERROR_None
                || GetScaleCooldownSeconds(Order.ScaleClass) > 0;
        default:
            return false;
    }
}

function bool ShouldHideMenu()
{
    local DHPlayer PC;

    PC = GetPlayerController();

    return Order == none || Order.Radio == none || PC == none || Order.Radio.GetRadioUsageError(PC.Pawn) != ERROR_None;
}

defaultproperties
{
    SlotCountOverride=3
    FireForEffectText="Fire For Effect"
    MarkedLineText="{0} m along marked line"
    MarkedDepthText="{0} m deep"
}
