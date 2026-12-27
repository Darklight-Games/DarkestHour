//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHCommandMenu_Radio extends DHCommandMenu
    dependson(DHGameReplicationInfo);

var DHRadio Radio;
var Sound OnActiveSound;

var localized string UnavailableText;
var localized string ExhaustedText;
var localized string UnqualifiedText;
var localized string OngoingText;
var localized string AvailableText;
var localized string CancelText;
var localized string SendPreparedOrderText;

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

    for (i = 0; i < arraycount(Interaction.GRI.ArtilleryTypeInfos); ++i)
    {
        if (Interaction.GRI.IsArtilleryTypeValid(i, PC.GetTeamNum()))
        {
            ArtilleryClass = Interaction.GRI.ArtilleryTypeInfos[i].ArtilleryClass;
            PackageClass = Interaction.GRI.GetArtilleryPackageClass(i);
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
    }

    // The prepared order comes first, if its package can still be called by the team and the menu
    // has room for it.
    if (CanSendPreparedOrder() && Options.Length < arraycount(Interaction.OptionTextures))
    {
        O.OptionalObject = none;
        O.SubjectText = default.SendPreparedOrderText;
        O.Material = Interaction.GRI.GetArtilleryClass(PC.GetPreparedOrder().ArtilleryTypeIndex).default.MenuIcon;
        O.ActionText = "";
        O.OptionalInteger = -1;
        Options.Insert(0, 1);
        Options[0] = O;
    }

    super.Setup();
}

// Returns whether the player's prepared order can be sent: its package must still be the same entry
// for their team.
function bool CanSendPreparedOrder()
{
    local DHPlayer PC;
    local DHArtilleryOrder Order;

    PC = GetPlayerController();

    if (PC == none || Interaction.GRI == none)
    {
        return false;
    }

    Order = PC.GetPreparedOrder();

    return Order != none
        && Interaction.GRI.IsArtilleryTypeValid(Order.ArtilleryTypeIndex, PC.GetTeamNum())
        && Interaction.GRI.GetArtilleryPackageClass(Order.ArtilleryTypeIndex) == Order.PackageClass;
}

// Returns the radio entry an option is for. The prepared order is for its own entry.
function int GetArtilleryTypeIndex(int OptionIndex)
{
    local DHPlayer PC;

    if (Options[OptionIndex].OptionalInteger >= 0)
    {
        return Options[OptionIndex].OptionalInteger;
    }

    PC = GetPlayerController();

    if (PC == none || PC.GetPreparedOrder() == none)
    {
        return -1;
    }

    return PC.GetPreparedOrder().ArtilleryTypeIndex;
}

function GetOptionRenderInfo(int OptionIndex, out OptionRenderInfo ORI)
{
    local DHGameReplicationInfo.EArtilleryTypeError Error;
    local int Index, CooldownTimeSeconds;
    local DHPlayer PC;
    local class<DHArtillery> ArtilleryClass;

    PC = GetPlayerController();

    ORI.OptionName = Options[OptionIndex].SubjectText;

    Index = GetArtilleryTypeIndex(OptionIndex);
    Error = Interaction.GRI.GetArtilleryTypeError(PC, Index);

    if (Error == ERROR_None && Options[OptionIndex].OptionalInteger < 0)
    {
        ORI.InfoColor = Class'UColor'.default.White;
        ORI.InfoText[0] = PC.GetPreparedOrder().GetSummary();
    }
    else if (Error == ERROR_None)
    {
        ORI.InfoColor = Class'UColor'.default.White;
        ORI.InfoText[0] = default.AvailableText @ "("
            $ Interaction.GRI.ArtilleryTypeInfos[Index].Limit - Interaction.GRI.ArtilleryTypeInfos[Index].UsedCount
            $ ")";
    }
    else if (Error == ERROR_Cancellable && Options[OptionIndex].OptionalInteger >= 0)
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

// A support package starts an order, and other call-ins are requested at once. The prepared order
// goes straight to Fire For Effect with its choices, checked against the package as it is now.
function OnSelect(int OptionIndex, Vector Location, optional Vector HitNormal)
{
    local DHPlayer PC;
    local int Index;
    local DHGameReplicationInfo.EArtilleryTypeError Error;
    local DHArtilleryOrder Order;

    PC = GetPlayerController();

    if (PC == none || Radio == none || OptionIndex < 0 || OptionIndex >= Options.Length)
    {
        return;
    }

    Index = GetArtilleryTypeIndex(OptionIndex);
    Error = Interaction.GRI.GetArtilleryTypeError(PC, Index);

    if (Error == ERROR_Cancellable && Options[OptionIndex].OptionalInteger >= 0)
    {
        PC.ServerCancelArtillery(Radio, Index);
        Interaction.Hide();
        return;
    }

    if (Error != ERROR_None)
    {
        return;
    }

    if (Options[OptionIndex].OptionalInteger < 0)
    {
        Order = PC.GetPreparedOrder().Copy();
        Order.Radio = Radio;
        Order.PackageBatteryCount = Interaction.GRI.GetArtilleryBatteryCount(Index);
        Order.FillChoices(PC);
        Order.PushFireForEffect(Interaction);
        return;
    }

    if (Interaction.GRI.GetArtilleryPackageClass(Index) == none)
    {
        PC.ServerRequestArtillery(Radio, Index);
        Interaction.Hide();
        return;
    }

    Order = new Class'DHArtilleryOrder';
    Order.Radio = Radio;
    Order.TeamIndex = PC.GetTeamNum();
    Order.ArtilleryTypeIndex = Index;
    Order.PackageClass = Interaction.GRI.GetArtilleryPackageClass(Index);
    Order.PackageBatteryCount = Interaction.GRI.GetArtilleryBatteryCount(Index);
    Order.PushNextStep(Interaction, 0);
}

// Draws a support package as its nation's battery symbol, with a bar for each battery above it and
// its calibre below, stacked to fit the option's slot. Other call-ins keep their icon.
function bool DrawOptionIcon(Canvas C, int OptionIndex, float X, float Y, float GUIScale)
{
    local class<DHArtilleryPackage> PackageClass;
    local Font SavedFont;
    local float Size, XL, YL, BarHeight, Spacing, Top;
    local int Index;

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

    // The bars, the symbol and the calibre are stacked as one block centred on the slot, so it stays
    // inside the ring wherever the slot sits.
    Size = 34.0 * GUIScale;
    BarHeight = Size * 0.25;
    Spacing = 2.0 * GUIScale;
    SavedFont = C.Font;
    C.Font = Class'DHFonts'.static.GetDHSmallFontByResolution(C.ClipX, C.ClipY);
    XL = 0.0;
    YL = 0.0;

    if (PackageClass.default.CalibreText != "")
    {
        C.TextSize(PackageClass.default.CalibreText, XL, YL);
    }

    Top = Y - ((BarHeight + Spacing + Size + Spacing + YL) * 0.5);
    Class'DHBatterySymbol'.static.DrawBatteryBars(
        C, X, Top + BarHeight, Size, Interaction.GRI.GetArtilleryBatteryCount(Index)
        );
    Class'DHBatterySymbol'.static.DrawPackageSymbol(C, X - (Size * 0.5), Top + BarHeight + Spacing, Size, PackageClass);

    if (PackageClass.default.CalibreText != "")
    {
        C.SetPos(X - (XL * 0.5), Top + BarHeight + Spacing + Size + Spacing);
        C.DrawText(PackageClass.default.CalibreText);
    }

    C.Font = SavedFont;

    return true;
}

function bool IsOptionDisabled(int OptionIndex)
{
    local DHGameReplicationInfo.EArtilleryTypeError Error;

    Error = Interaction.GRI.GetArtilleryTypeError(GetPlayerController(), GetArtilleryTypeIndex(OptionIndex));

    return Error != ERROR_None && (Error != ERROR_Cancellable || Options[OptionIndex].OptionalInteger < 0);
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
}
