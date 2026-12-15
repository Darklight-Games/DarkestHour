//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHCommandMenu_FireSupport extends DHCommandMenu
    dependson(DHFireSupport)
    dependson(DHGameReplicationInfo);

var localized string UnavailableText;
var localized string InvalidTargetText;
var localized string OffMapSupportExhaustedText;
var localized string AvailableArtilleryText;
var localized string AvailableParadropsText;
var localized string AvailableAirstrikesText;
var localized string MarkLineText;
var localized string MarkLineInfoText;
var localized string FinishLineText;
var localized string LineLengthText;

var float MinLineMeters; // A second end closer than this to the first starts the line again.

var array<DHGameReplicationInfo.SAvailableArtilleryInfoEntry> AvailableOffMapSupportArray; // cached available artillery support info
var bool bIsArtilleryTargetValid;

function OnSelect(int OptionIndex, Vector Location, optional Vector HitNormal)
{
    local DHPlayer PC;
    local DHGameReplicationInfo GRI;
    local Vector MapLocation;

    PC = GetPlayerController();

    if (PC == none || OptionIndex < 0 || OptionIndex >= Options.Length)
    {
        return;
    }

    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);

    if (GRI == none)
    {
        return;
    }

    GRI.GetMapCoords(Location, MapLocation.X, MapLocation.Y);

    if (IsMarkLineOption(OptionIndex))
    {
        MarkLineEnd(PC, Location);
        Interaction.Hide();
        return;
    }

    // Marking a point abandons a line being marked.
    PC.PendingArtilleryLineStart = vect(0.0, 0.0, 0.0);

    if (PC.IsArtilleryTargetValid(Location, HitNormal))
    {
        PC.AddMarker(class<DHMapMarker>(Options[OptionIndex].OptionalObject), MapLocation.X, MapLocation.Y, Location);
    }
    else
    {
        // "Not a Valid Artillery Target!"
        PC.ReceiveLocalizedMessage(Class'ROArtilleryMsg', 5);
    }

    Interaction.Hide();
}

// Marks an end of a line target. The first end waits for the second. With both, the line's middle
// becomes the off-map target. A second end too close to the first starts the line again from it,
// and one too far from it is brought in to the longest line allowed.
function MarkLineEnd(DHPlayer PC, Vector Location)
{
    local DHGameReplicationInfo GRI;
    local Vector Middle, HitLocation, HitNormal, MapLocation;

    if (PC == none)
    {
        return;
    }

    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);

    if (GRI == none)
    {
        return;
    }

    if (PC.PendingArtilleryLineStart == vect(0.0, 0.0, 0.0)
        || GetLineMeters(PC.PendingArtilleryLineStart, Location) < MinLineMeters)
    {
        PC.PendingArtilleryLineStart = Location;
        PC.ReceiveLocalizedMessage(Class'DHArtilleryMessage', 12);
        return;
    }

    Location = ClampLineEnd(PC.PendingArtilleryLineStart, Location);

    // The target is the ground under the line's middle.
    Middle = (PC.PendingArtilleryLineStart + Location) * 0.5;

    if (PC.Trace(HitLocation, HitNormal, Middle - vect(0.0, 0.0, 10000.0), Middle + vect(0.0, 0.0, 10000.0), false)
        == none
        || !PC.IsArtilleryTargetValid(HitLocation, HitNormal))
    {
        // "Not a Valid Artillery Target!"
        PC.ReceiveLocalizedMessage(Class'ROArtilleryMsg', 5);
        return;
    }

    GRI.GetMapCoords(HitLocation, MapLocation.X, MapLocation.Y);

    // While the marker is on cooldown, AddMarker says so, and the line keeps its first end.
    if (PC.GetMapMarkerLockExpiryTime(Class'DHMapMarker_FireSupport_OffMap') > GRI.ElapsedTime)
    {
        PC.AddMarker(Class'DHMapMarker_FireSupport_OffMap', MapLocation.X, MapLocation.Y, HitLocation);
        return;
    }

    PC.AddMarker(Class'DHMapMarker_FireSupport_OffMap', MapLocation.X, MapLocation.Y, HitLocation);
    // A new line has no depth, and a barrage on it advances away from the observer, until they
    // change them on the map.
    PC.SaveArtilleryLine(PC.PendingArtilleryLineStart, Location, HitLocation - PC.CalcViewLocation, 0.0);
    PC.ServerSaveArtilleryLine(PC.PendingArtilleryLineStart, Location, HitLocation - PC.CalcViewLocation, 0.0);
    PC.PendingArtilleryLineStart = vect(0.0, 0.0, 0.0);
    PC.ReceiveLocalizedMessage(Class'DHArtilleryMessage', 11);
}

// Returns the level distance between two points, in metres.
static function float GetLineMeters(Vector PointA, Vector PointB)
{
    PointA.Z = 0.0;
    PointB.Z = 0.0;

    return Class'DHUnits'.static.UnrealToMeters(VSize(PointB - PointA));
}

// Returns the end of a line, brought in towards its start if the line is longer than allowed.
static function Vector ClampLineEnd(Vector LineStart, Vector LineEnd)
{
    local Vector Offset;
    local float MaxLength;

    Offset = LineEnd - LineStart;
    Offset.Z = 0.0;
    MaxLength = Class'DHUnits'.static.MetersToUnreal(Class'DHArtilleryMission'.default.MaxLineMeters);

    if (VSize(Offset) <= MaxLength)
    {
        return LineEnd;
    }

    Offset = Normal(Offset) * MaxLength;
    LineEnd.X = LineStart.X + Offset.X;
    LineEnd.Y = LineStart.Y + Offset.Y;

    return LineEnd;
}

// Returns whether an option marks an end of a line target, rather than placing a marker.
function bool IsMarkLineOption(int OptionIndex)
{
    return OptionIndex >= 0 && OptionIndex < Options.Length && Options[OptionIndex].OptionalInteger == 1;
}

function class<DHMapMarker> GetMapMarkerClass(int Index)
{
    if (Index < 0 || Index > Options.Length)
    {
        return none;
    }

    return class<DHMapMarker>(Options[Index].OptionalObject);
}

function DHFireSupport.EFireSupportError GetFireSupportError(DHPlayer PC, class<DHMapMarker> FireSupportRequestClass)
{
    local int SquadMembersCount;
    local DHGameReplicationInfo GRI;
    local DHSquadReplicationInfo SRI;

    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);
    SRI = PC.SquadReplicationInfo;

    if (GRI == none
        || SRI == none
        || FireSupportRequestClass == none
        || !(FireSupportRequestClass.default.Type == MT_OffMapArtilleryRequest
            || FireSupportRequestClass.default.Type == MT_OnMapArtilleryRequest))
    {
        return FSE_Fatal;
    }

    if (!PC.IsArtillerySpotter())
    {
        return FSE_InsufficientPrivileges;
    }

    switch (FireSupportRequestClass.default.Type)
    {
        case MT_OffMapArtilleryRequest:
            if (GRI.bOffMapArtilleryEnabled[PC.GetTeamNum()] == 0)
            {
                return FSE_Disabled;
            }

            AvailableOffMapSupportArray = GRI.GetTeamOffMapFireSupportCountRemaining(PC.GetTeamNum());

            if (AvailableOffMapSupportArray.Length == 0)
            {
                return FSE_Exhausted;
            }
            break;
        case MT_OnMapArtilleryRequest:
            if (GRI.bOnMapArtilleryEnabled[PC.GetTeamNum()] == 0)
            {
                return FSE_Disabled;
            }
            break;
        default:
            Warn("Unknown artillery type class passed to GetFireSupportError");
            return FSE_Fatal;
    }

    SquadMembersCount = SRI.GetMemberCount(PC.GetTeamNum(), PC.GetSquadIndex());

    if (SquadMembersCount < FireSupportRequestClass.default.RequiredSquadMembers)
    {
        return FSE_NotEnoughSquadmates;
    }

    return FSE_None;
}

function Tick()
{
    local DHPlayer PC;
    local Vector HitLocation, HitNormal;
    local DHGameReplicationInfo GRI;
    local Actor HitActor;

    PC = GetPlayerController();

    if (PC == none || PC.SpottingMarker == none)
    {
        return;
    }

    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);

    if (GRI == none)
    {
        return;
    }

    // Hide the interaction if the player somehow stops using the binoculars
    // (eg. proning, getting their weapon shot out of their hands etc.)
    if (PC.Pawn != none && PC.Pawn.Weapon != none && !PC.Pawn.Weapon.bUsingSights)
    {
        Interaction.Hide();
        return;
    }

    if (PC.SpottingMarker != none)
    {
        PC.GetEyeTraceLocation(HitLocation, HitNormal, HitActor);

        PC.SpottingMarker.SetLocation(HitLocation);
        PC.SpottingMarker.SetRotation(QuatToRotator(QuatFindBetween(HitNormal, vect(0, 0, 1))));

        if (HitActor != none)
        {
            bIsArtilleryTargetValid = PC.IsArtilleryTargetValid(HitLocation, HitNormal);

            if (bIsArtilleryTargetValid)
            {
                if (VSize(PC.Pawn.Location - HitLocation) > PC.Pawn.Region.Zone.DistanceFogEnd)
                {
                    // Don't allow marking beyond the fog distance.
                    bIsArtilleryTargetValid = false;
                }
            }
        }

        if (bIsArtilleryTargetValid)
        {
            PC.SpottingMarker.SetColor(default.SpottingMarkerEnabledColor);
        }
        else
        {
            PC.SpottingMarker.SetColor(default.SpottingMarkerDisabledColor);
        }
    }
    else
    {
        bIsArtilleryTargetValid = false;
    }
}

function GetOptionRenderInfo(int OptionIndex, out OptionRenderInfo ORI)
{
    local class<DHMapMarker> FireSupportRequestClass;
    local DHSquadReplicationInfo SRI;
    local DHPlayer PC;
    local int i, SquadMembersCount;
    local int AvailableBarrages, AvailableParadrops, AvailableAirstrikes;
    local DHGameReplicationInfo GRI;

    if (IsMarkLineOption(OptionIndex))
    {
        PC = GetPlayerController();
        ORI.OptionName = default.MarkLineText;
        ORI.InfoColor = Class'UColor'.default.White;
        ORI.InfoText[0] = default.MarkLineInfoText;

        if (PC != none && PC.PendingArtilleryLineStart != vect(0.0, 0.0, 0.0) && PC.SpottingMarker != none)
        {
            ORI.OptionName = default.FinishLineText;
            ORI.InfoText[0] = Repl(
                default.LineLengthText,
                "{0}",
                int(
                    GetLineMeters(
                        PC.PendingArtilleryLineStart,
                        ClampLineEnd(PC.PendingArtilleryLineStart, PC.SpottingMarker.Location)
                        )
                    )
                );
        }

        if (IsOptionDisabled(OptionIndex))
        {
            ORI.InfoColor = Class'UColor'.default.Red;
            ORI.InfoIcon = Texture'DH_GUI_tex.spawn_point_disabled';
            ORI.InfoText[0] = default.InvalidTargetText;

            if (bIsArtilleryTargetValid)
            {
                ORI.InfoText[0] = default.UnavailableText;
            }
        }

        return;
    }

    if (!bIsArtilleryTargetValid)
    {
        ORI.InfoColor = Class'UColor'.default.Red;
        ORI.InfoIcon = Texture'DH_GUI_tex.spawn_point_disabled';
        ORI.InfoText[0] = default.InvalidTargetText;
        return;
    }

    FireSupportRequestClass = class<DHMapMarker>(Options[OptionIndex].OptionalObject);
    PC = GetPlayerController();
    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);
    SRI = PC.SquadReplicationInfo;

    if (OptionIndex < 0
        || OptionIndex >= Options.Length
        || SRI == none
        || PC == none
        || GRI == none
        || FireSupportRequestClass == none)
    {
        return;
    }

    if (!(FireSupportRequestClass.default.Type == MT_OffMapArtilleryRequest
            || FireSupportRequestClass.default.Type == MT_OnMapArtilleryRequest))
    {
        Warn(
            "Unknown marker type passed to DHCommandMenu_FireSupport.GetOptionRenderInfo():" @ FireSupportRequestClass
            );
        return;
    }

    ORI.OptionName = FireSupportRequestClass.default.MarkerName;

    switch (GetFireSupportError(PC, FireSupportRequestClass))
    {
        case FSE_None:
            if (FireSupportRequestClass.default.Type == MT_OffMapArtilleryRequest)
            {
                ORI.InfoColor = Class'UColor'.default.White;

                for (i = 0; i < AvailableOffMapSupportArray.Length; ++i)
                {
                    switch (AvailableOffMapSupportArray[i].Type)
                    {
                        case ArtyType_Barrage:
                            AvailableBarrages = AvailableOffMapSupportArray[i].Count;
                            break;
                        case ArtyType_Paradrop:
                            AvailableParadrops = AvailableOffMapSupportArray[i].Count;
                            break;
                        case ArtyType_Airstrikes:
                            AvailableAirstrikes = AvailableOffMapSupportArray[i].Count;
                            break;
                    }
                }

                i = 0;

                if (AvailableBarrages > 0)
                {
                    ORI.InfoText[i++] = Repl(default.AvailableArtilleryText, "{0}", AvailableBarrages);
                }

                if (AvailableParadrops > 0)
                {
                    ORI.InfoText[i++] = Repl(default.AvailableParadropsText, "{0}", AvailableParadrops);
                }

                if (AvailableAirstrikes > 0)
                {
                    ORI.InfoText[i++] = Repl(default.AvailableAirstrikesText, "{0}", AvailableAirstrikes);
                }
            }
            else if (FireSupportRequestClass.default.Type == MT_OnMapArtilleryRequest)
            {
                ORI.InfoColor = Class'UColor'.default.White;
                ORI.InfoText[0] = Options[OptionIndex].SubjectText;
            }
            break;
        case FSE_Exhausted:
            ORI.InfoColor = Class'UColor'.default.Red;
            ORI.InfoText[0] = default.OffMapSupportExhaustedText;
            break;
        case FSE_NotEnoughSquadmates:
            SquadMembersCount = SRI.GetMemberCount(PC.GetTeamNum(), PC.GetSquadIndex());
            ORI.InfoColor = Class'UColor'.default.Red;
            ORI.InfoIcon = Texture'DH_InterfaceArt2_tex.squad';
            ORI.InfoText[0] = string(SquadMembersCount) @ "/" @ FireSupportRequestClass.default.RequiredSquadMembers;
            break;
        default:
            ORI.InfoColor = Class'UColor'.default.Red;
            ORI.InfoIcon = Texture'DH_GUI_tex.spawn_point_disabled';
            ORI.InfoText[0] = default.UnavailableText;
            break;
    }
}

function bool IsOptionDisabled(int OptionIndex)
{
    local DHPlayer PC;

    // A line's ends are marked like an off-map target.
    if (IsMarkLineOption(OptionIndex))
    {
        PC = GetPlayerController();

        return PC == none
            || !bIsArtilleryTargetValid
            || GetFireSupportError(PC, Class'DHMapMarker_FireSupport_OffMap') != FSE_None;
    }

    if (OptionIndex < 0
        || OptionIndex >= Options.Length
        || Options[OptionIndex].OptionalObject == none
        || !bIsArtilleryTargetValid)
    {
        return true;
    }

    PC = GetPlayerController();

    if (PC != none && PC.SpottingMarker != none)
    {
        return GetFireSupportError(PC, GetMapMarkerClass(OptionIndex)) != FSE_None;
    }

    return true;
}

defaultproperties
{
    // HACK: Because engine doesn't handle arrays of empty structs properly, we have to force the array to have at least one element, otherwise
    //  it will be deserialized as an array with one less element than it should have. In future this will be handled by a post-processing
    //  pass on the translation files.
    Options(0)=(ActionText=" ",OptionalObject=Class'DHMapMarker_FireSupport_OffMap',Material=Texture'DH_InterfaceArt2_tex.Artillery')
    Options(1)=(ActionText=" ",OptionalObject=Class'DHMapMarker_FireSupport_Smoke',Material=Texture'DH_InterfaceArt2_tex.FireSupportSmoke')
    Options(2)=(ActionText=" ",OptionalObject=Class'DHMapMarker_FireSupport_HE',Material=Texture'DH_InterfaceArt2_tex.FireSupportHE')
    Options(3)=(ActionText=" ",OptionalInteger=1,Material=Texture'DH_InterfaceArt2_tex.Calipers')

    UnavailableText="Unavailable"
    InvalidTargetText="Invalid target"
    OffMapSupportExhaustedText="Exhausted"
    AvailableArtilleryText="Artillery: {0}"
    AvailableParadropsText="Paradrops: {0}"
    AvailableAirstrikesText="Airstrikes: {0}"
    MarkLineText="Mark Line"
    MarkLineInfoText="First end here"
    FinishLineText="Finish Line"
    LineLengthText="{0} m line"
    MinLineMeters=20.0

    bShouldTick=true
    bUsesSpottingMarker=true
}
