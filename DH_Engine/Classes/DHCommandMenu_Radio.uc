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

    super.Setup();
}

function GetOptionRenderInfo(int OptionIndex, out OptionRenderInfo ORI)
{
    local DHGameReplicationInfo.EArtilleryTypeError Error;
    local int Index, CooldownTimeSeconds;
    local DHPlayer PC;
    local class<DHArtillery> ArtilleryClass;

    PC = GetPlayerController();

    ORI.OptionName = Options[OptionIndex].SubjectText;

    Index = Options[OptionIndex].OptionalInteger;
    Error = Interaction.GRI.GetArtilleryTypeError(PC, Index);

    if (Error == ERROR_None)
    {
        ORI.InfoColor = Class'UColor'.default.White;
        ORI.InfoText[0] = default.AvailableText @ "("
            $ Interaction.GRI.ArtilleryTypeInfos[Index].Limit - Interaction.GRI.ArtilleryTypeInfos[Index].UsedCount
            $ ")";
    }
    else if (Error == ERROR_Cancellable)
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

function OnSelect(int OptionIndex, Vector Location, optional Vector HitNormal)
{
    local DHPlayer PC;
    local int Index;
    local DHGameReplicationInfo.EArtilleryTypeError Error;

    PC = GetPlayerController();

    if (PC != none && Radio != none)
    {
        Index = Options[OptionIndex].OptionalInteger;
        Error = Interaction.GRI.GetArtilleryTypeError(GetPlayerController(), Index);

        if (Error == ERROR_None)
        {
            PC.ServerRequestArtillery(Radio, Options[OptionIndex].OptionalInteger);
            Interaction.Hide();
        }
        else if (Error == ERROR_Cancellable)
        {
            PC.ServerCancelArtillery(Radio, Options[OptionIndex].OptionalInteger);
            Interaction.Hide();
        }
    }
}

function bool IsOptionDisabled(int OptionIndex)
{
    local DHGameReplicationInfo.EArtilleryTypeError Error;

    Error = Interaction.GRI.GetArtilleryTypeError(GetPlayerController(), Options[OptionIndex].OptionalInteger);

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
}
