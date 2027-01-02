//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHCommandMenu_Radio extends DHCommandMenu
    dependson(DHGameReplicationInfo);

var DHRadio Radio;
var Sound OnActiveSound;
var DHArtilleryOrder SendOrder; // The prepared order as it would be sent, or none if it can't be.

var localized string UnavailableText;
var localized string ExhaustedText;
var localized string UnqualifiedText;
var localized string OngoingText;
var localized string AvailableText;
var localized string CancelText;
var localized string SendPreparedOrderText;
var localized string PrepareOrderText;
var localized string MarkedLineText;
var localized string MarkedDepthText;

// Tells the server the player is using the radio, so its carrier is told to hold still.
function OnPush()
{
    super.OnPush();

    if (GetPlayerController() != none)
    {
        GetPlayerController().ServerSetRadioUser(DHRadio(MenuObject), true);
    }
}

// Called when the menu closes for any reason, including after the order is sent.
function OnPop()
{
    super.OnPop();

    if (GetPlayerController() != none)
    {
        GetPlayerController().ServerSetRadioUser(DHRadio(MenuObject), false);
    }
}

// The prepared order comes first, then the call-ins that are requested at once, and the player's own
// fire missions that they can cancel. Support packages are ordered on the fire support panel.
function Setup()
{
    local int i;
    local Option O;
    local DHPlayer PC;
    local class<DHArtillery> ArtilleryClass;
    local class<DHArtilleryPackage> PackageClass;

    PC = GetPlayerController();
    Radio = DHRadio(MenuObject);

    if (PC == none || Radio == none || Interaction.GRI == none)
    {
        return;
    }

    // Without an order, the send option shows the generic artillery icon, so it's clear what it is for.
    SendOrder = GetSendOrder(PC);
    O.SubjectText = default.SendPreparedOrderText;
    O.OptionalInteger = -1;
    O.Material = Class'DHArtillery'.default.MenuIcon;

    if (SendOrder != none && Interaction.GRI.GetArtilleryClass(SendOrder.ArtilleryTypeIndex) != none)
    {
        O.Material = Interaction.GRI.GetArtilleryClass(SendOrder.ArtilleryTypeIndex).default.MenuIcon;
    }

    Options[Options.Length] = O;

    for (i = 0; i < arraycount(Interaction.GRI.ArtilleryTypeInfos); ++i)
    {
        if (Options.Length >= arraycount(Interaction.OptionTextures))
        {
            break;
        }

        PackageClass = Interaction.GRI.GetArtilleryPackageClass(i);

        if (!Interaction.GRI.IsArtilleryTypeValid(i, PC.GetTeamNum())
            || (PackageClass != none && Interaction.GRI.GetArtilleryTypeError(PC, i) != ERROR_Cancellable))
        {
            continue;
        }

        ArtilleryClass = Interaction.GRI.ArtilleryTypeInfos[i].ArtilleryClass;
        O.OptionalObject = ArtilleryClass;
        O.SubjectText = ArtilleryClass.static.GetMenuName();

        if (PackageClass != none)
        {
            O.SubjectText = PackageClass.default.MenuName;
        }

        O.Material = ArtilleryClass.default.MenuIcon;
        O.ActionText = Interaction.GRI.ArtilleryTypeInfos[i].UsedCount $ "/"
            $ Interaction.GRI.ArtilleryTypeInfos[i].Limit;
        O.OptionalInteger = i;
        Options[Options.Length] = O;
    }

    super.Setup();
}

// Returns a copy of the player's prepared order with its choices checked against its package as it
// is now, or none if there is no order or its package is no longer the same entry for their team.
function DHArtilleryOrder GetSendOrder(DHPlayer PC)
{
    local DHArtilleryOrder Order;

    if (PC == none || Radio == none || Interaction.GRI == none)
    {
        return none;
    }

    Order = PC.GetPreparedOrder();

    if (Order == none
        || !Interaction.GRI.IsArtilleryTypeValid(Order.ArtilleryTypeIndex, PC.GetTeamNum())
        || Interaction.GRI.GetArtilleryPackageClass(Order.ArtilleryTypeIndex) != Order.PackageClass)
    {
        return none;
    }

    Order = Order.Copy();
    Order.Radio = Radio;
    Order.PackageBatteryCount = Interaction.GRI.GetArtilleryBatteryCount(Order.ArtilleryTypeIndex);
    Order.FillChoices(PC);

    return Order;
}

// Returns whether an option sends the prepared order.
function bool IsSendOption(int OptionIndex)
{
    return OptionIndex >= 0 && OptionIndex < Options.Length && Options[OptionIndex].OptionalInteger < 0;
}

// Returns the radio entry an option is for. The prepared order is for its own entry.
function int GetArtilleryTypeIndex(int OptionIndex)
{
    if (OptionIndex < 0 || OptionIndex >= Options.Length)
    {
        return -1;
    }

    if (!IsSendOption(OptionIndex))
    {
        return Options[OptionIndex].OptionalInteger;
    }

    if (SendOrder == none)
    {
        return -1;
    }

    return SendOrder.ArtilleryTypeIndex;
}

// Returns the summary of the order to send, with how far along and how deep it fires through the
// target the player marked.
function string GetSendSummary(DHPlayer PC)
{
    local string Summary;
    local int Meters;

    Summary = SendOrder.GetSummary();
    Meters = SendOrder.GetMarkedLineMeters(PC);

    if (Meters > 0)
    {
        Summary = Summary $ "," @ Repl(default.MarkedLineText, "{0}", Meters);
    }

    Meters = SendOrder.GetMarkedDepthMeters(PC);

    if (Meters > 0)
    {
        Summary = Summary $ "," @ Repl(default.MarkedDepthText, "{0}", Meters);
    }

    return Summary;
}

function GetOptionRenderInfo(int OptionIndex, out OptionRenderInfo ORI)
{
    local DHGameReplicationInfo.EArtilleryTypeError Error;
    local int Index, CooldownTimeSeconds;
    local DHPlayer PC;
    local class<DHArtillery> ArtilleryClass;

    PC = GetPlayerController();

    if (OptionIndex < 0 || OptionIndex >= Options.Length)
    {
        return;
    }

    ORI.OptionName = Options[OptionIndex].SubjectText;

    if (IsSendOption(OptionIndex) && SendOrder == none)
    {
        ORI.InfoColor = Class'UColor'.default.White;
        ORI.InfoText[0] = default.PrepareOrderText;
        return;
    }

    Index = GetArtilleryTypeIndex(OptionIndex);
    Error = Interaction.GRI.GetArtilleryTypeError(PC, Index);

    if (Error == ERROR_None && IsSendOption(OptionIndex) && SendOrder.GetScaleCooldownSeconds(Interaction.GRI) > 0)
    {
        ORI.InfoColor = Class'UColor'.default.Red;
        ORI.InfoIcon = Texture'DH_GUI_tex.StopWatch';
        ORI.InfoText[0] = Class'TimeSpan'.static.ToString(SendOrder.GetScaleCooldownSeconds(Interaction.GRI));
    }
    else if (Error == ERROR_None && IsSendOption(OptionIndex))
    {
        ORI.InfoColor = Class'UColor'.default.White;
        ORI.InfoText[0] = GetSendSummary(PC);
        ORI.InfoText[1] = SendOrder.GetShellCountText(Interaction.GRI);
    }
    else if (Error == ERROR_None)
    {
        ORI.InfoColor = Class'UColor'.default.White;
        ORI.InfoText[0] = default.AvailableText @ "("
            $ Interaction.GRI.ArtilleryTypeInfos[Index].Limit - Interaction.GRI.ArtilleryTypeInfos[Index].UsedCount
            $ ")";
    }
    else if (Error == ERROR_Cancellable && !IsSendOption(OptionIndex))
    {
        ORI.InfoColor = Class'UColor'.default.Yellow;
        ORI.InfoText[0] = default.CancelText;
    }
    else
    {
        ORI.InfoColor = Class'UColor'.default.Red;

        switch (Error)
        {
            case ERROR_Exhausted:
                ORI.InfoIcon = Texture'DH_GUI_tex.spawn_point_disabled';
                ORI.InfoText[0] = default.ExhaustedText;
                break;
            case ERROR_Unqualified:
                ORI.InfoIcon = Texture'DH_GUI_tex.spawn_point_disabled';
                ORI.InfoText[0] = default.UnqualifiedText;
                break;
            case ERROR_NotEnoughSquadMembers:
                ORI.InfoIcon = Texture'DH_InterfaceArt2_tex.squad';

                if (PC != none && PC.SquadReplicationInfo != none)
                {
                    ArtilleryClass = Interaction.GRI.GetArtilleryClass(Index);

                    if (ArtilleryClass != none)
                    {
                        ORI.InfoText[0] = PC.SquadReplicationInfo.GetMemberCount(PC.GetTeamNum(), PC.GetSquadIndex())
                            $ "/" $ ArtilleryClass.default.RequiredSquadMemberCount;
                        break;
                    }
                }

                ORI.InfoText[0] = "?/?";
                break;
            case ERROR_Cooldown:
                ORI.InfoIcon = Texture'DH_GUI_tex.StopWatch';
                CooldownTimeSeconds = Interaction.GRI.ArtilleryTypeInfos[Index].NextConfirmElapsedTime
                    - Interaction.GRI.ElapsedTime;
                ORI.InfoText[0] = Class'TimeSpan'.static.ToString(CooldownTimeSeconds);
                break;
            case ERROR_Ongoing:
            case ERROR_Cancellable:
                ORI.InfoIcon = Texture'DH_GUI_tex.StopWatch';
                ORI.InfoText[0] = default.OngoingText;
                break;
            default:
                ORI.InfoIcon = Texture'DH_GUI_tex.spawn_point_disabled';
                ORI.InfoText[0] = default.UnavailableText;
                break;
        }
    }
}

function OnActive()
{
    if (Interaction != none
        && Interaction.ViewportOwner != none
        && Interaction.ViewportOwner.Actor != none
        && Interaction.ViewportOwner.Actor.Pawn != none)
    {
        Interaction.ViewportOwner.Actor.Pawn.PlayOwnedSound(OnActiveSound, SLOT_Interface, 1.0);
    }
}

// Sends the prepared order, checked against its package as it is now, cancels one of the player's
// fire missions, or requests a call-in at once.
function OnSelect(int OptionIndex, Vector Location, optional Vector HitNormal)
{
    local DHPlayer PC;
    local int Index;

    PC = GetPlayerController();

    if (PC == none
        || Radio == none
        || OptionIndex < 0
        || OptionIndex >= Options.Length
        || IsOptionDisabled(OptionIndex))
    {
        return;
    }

    Index = GetArtilleryTypeIndex(OptionIndex);

    if (IsSendOption(OptionIndex))
    {
        SendOrder = GetSendOrder(PC);

        if (SendOrder == none)
        {
            return;
        }

        PC.ServerRequestArtillery(
            Radio, SendOrder.ArtilleryTypeIndex, SendOrder.MissionClass, SendOrder.MunitionIndex, SendOrder.Sheaf,
            SendOrder.RoundsPerGun, SendOrder.DurationSeconds, SendOrder.ScaleClass, SendOrder.ScheduleSeconds,
            SendOrder.BatteryCount
            );
        PC.SetPreparedOrder(SendOrder);
    }
    else if (Interaction.GRI.GetArtilleryTypeError(PC, Index) == ERROR_Cancellable)
    {
        PC.ServerCancelArtillery(Radio, Index);
    }
    else
    {
        PC.ServerRequestArtillery(Radio, Index);
    }

    Interaction.Hide();
}

// Draws a support package as its nation's battery symbol, with a bar for each battery above it and
// its calibre below, stacked to fit the option's slot. Other call-ins keep their icon.
function bool DrawOptionIcon(Canvas C, int OptionIndex, float X, float Y, float GUIScale)
{
    local class<DHArtilleryPackage> PackageClass;
    local Font SavedFont;
    local Color IconColor;
    local float Size, XL, YL, Spacing, Top, ShadowOffset;
    local int Index, BatteryCount, i;

    if (C == none || Interaction == none || Interaction.GRI == none || OptionIndex < 0 || OptionIndex >= Options.Length)
    {
        return false;
    }

    Index = GetArtilleryTypeIndex(OptionIndex);
    PackageClass = Interaction.GRI.GetArtilleryPackageClass(Index);

    if (PackageClass == none)
    {
        return false;
    }

    // The bars, the symbol and the calibre are stacked as one block centred on the slot. The ring is
    // 63 units thick, so the symbol shrinks until the block fits in 56, as the calibre's font doesn't
    // scale with the menu. The calibre uses the small font one size down, the one picked for a screen
    // three quarters as tall, to leave the symbol room.
    Spacing = 2.0 * GUIScale;
    SavedFont = C.Font;
    C.Font = Class'DHFonts'.static.GetDHSmallFontByResolution(C.ClipX * 0.75, C.ClipY * 0.75);
    XL = 0.0;
    YL = 0.0;

    if (PackageClass.default.CalibreText != "")
    {
        C.TextSize(PackageClass.default.CalibreText, XL, YL);
    }

    Size = FMin(34.0 * GUIScale, ((56.0 * GUIScale) - (2.0 * Spacing) - YL) / 1.25);
    Top = Y - (((Size * 0.25) + Spacing + Size + Spacing + YL) * 0.5);
    BatteryCount = Interaction.GRI.GetArtilleryBatteryCount(Index);

    // A dark border around the block, as the other icons in the menu have, drawn as the block in
    // translucent black offset in eight directions.
    IconColor = C.DrawColor;
    C.DrawColor = Class'UColor'.default.Black;
    C.DrawColor.A = byte(IconColor.A * 0.7);
    ShadowOffset = FMax(1.0, GUIScale);

    for (i = 0; i < 9; ++i)
    {
        if (i == 4)
        {
            continue;
        }

        DrawPackageIcon(
            C, PackageClass, BatteryCount, X + ((i % 3) - 1) * ShadowOffset, Top + ((i / 3) - 1) * ShadowOffset, Size,
            Spacing, XL
            );
    }

    C.DrawColor = IconColor;
    DrawPackageIcon(C, PackageClass, BatteryCount, X, Top, Size, Spacing, XL);
    C.Font = SavedFont;

    return true;
}

// Draws a package's battery bars, symbol and calibre in the canvas's colour, as a block centred on X
// whose top is at Top. XL is the calibre's width.
function DrawPackageIcon(
    Canvas C,
    class<DHArtilleryPackage> PackageClass,
    int BatteryCount,
    float X,
    float Top,
    float Size,
    float Spacing,
    float XL
    )
{
    local float BarHeight;

    if (C == none || PackageClass == none)
    {
        return;
    }

    BarHeight = Size * 0.25;
    Class'DHBatterySymbol'.static.DrawBatteryBars(C, X, Top + BarHeight, Size, BatteryCount);
    Class'DHBatterySymbol'.static.DrawPackageSymbol(C, X - (Size * 0.5), Top + BarHeight + Spacing, Size, PackageClass);

    if (PackageClass.default.CalibreText != "")
    {
        C.SetPos(X - (XL * 0.5), Top + BarHeight + Spacing + Size + Spacing);
        C.DrawText(PackageClass.default.CalibreText);
    }
}

// The prepared order is disabled while there is none, its package can't be called or its scale isn't
// ready. A support package is listed only to cancel its fire mission.
function bool IsOptionDisabled(int OptionIndex)
{
    local DHGameReplicationInfo.EArtilleryTypeError Error;
    local int Index;

    if (Interaction == none || Interaction.GRI == none || OptionIndex < 0 || OptionIndex >= Options.Length)
    {
        return true;
    }

    Index = GetArtilleryTypeIndex(OptionIndex);
    Error = Interaction.GRI.GetArtilleryTypeError(GetPlayerController(), Index);

    if (IsSendOption(OptionIndex))
    {
        return SendOrder == none || Error != ERROR_None || SendOrder.GetScaleCooldownSeconds(Interaction.GRI) > 0;
    }

    if (Interaction.GRI.GetArtilleryPackageClass(Index) != none)
    {
        return Error != ERROR_Cancellable;
    }

    return Error != ERROR_None && Error != ERROR_Cancellable;
}

function bool ShouldHideMenu()
{
    local DHPlayer PC;

    PC = GetPlayerController();

    return Radio == none || PC == none || Radio.GetRadioUsageError(PC.Pawn) != ERROR_None;
}

defaultproperties
{
    SlotCountOverride=4
    OnActiveSound=Sound'DH_SundrySounds.RadioClick'

    UnavailableText="Unavailable"
    ExhaustedText="Exhausted"
    UnqualifiedText="Unqualified"
    AvailableText="Available"
    OngoingText="Ongoing"
    CancelText="Ongoing (Cancel)"
    SendPreparedOrderText="Send Prepared Order"
    PrepareOrderText="Prepare an order on the situation map"
    MarkedLineText="{0} m along marked line"
    MarkedDepthText="{0} m deep"
}
