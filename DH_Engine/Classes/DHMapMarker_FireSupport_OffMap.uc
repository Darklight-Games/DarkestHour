//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHMapMarker_FireSupport_OffMap extends DHMapMarker
    abstract;

var float LineHalfLengthMeters; // How far a marked line is drawn either side of the target.

static function bool CanRemoveMarker(DHPlayerReplicationInfo PRI, DHGameReplicationInfo.MapMarker Marker)
{
    local DHPlayer PC;

    PC = DHPlayer(PRI.Owner);

    return PRI != none
        && PC != none
        && !PC.IsPositionOfArtillery(Marker.WorldLocation)
        && !PC.IsPositionOfParadrop(Marker.WorldLocation);
}

static function bool CanSeeMarker(DHPlayerReplicationInfo PRI, DHGameReplicationInfo.MapMarker Marker)
{
    local DHPlayer PC;

    PC = DHPlayer(PRI.Owner);

    return PRI != none && PC != none && !PC.IsPositionOfParadrop(Marker.WorldLocation) && PC.IsSquadLeader();
}

// Gets the line the player marked through their target, centred on it. Only its direction matters
// to fire missions, so it's drawn at a fixed length.
static function bool GetMarkedLine(DHPlayer PC, Vector Target, out Vector LineStart, out Vector LineEnd)
{
    local Vector Direction, HalfLine;

    if (PC == none || !PC.GetArtilleryLineDirection(Direction))
    {
        return false;
    }

    HalfLine = Direction * Class'DHUnits'.static.MetersToUnreal(default.LineHalfLengthMeters);
    LineStart = Target - HalfLine;
    LineEnd = Target + HalfLine;

    return true;
}

// The player's own target shows the line they marked through it.
static function bool GetMapLine(
    DHPlayer PC,
    DHGameReplicationInfo.MapMarker Marker,
    out Vector LineStart,
    out Vector LineEnd
    )
{
    return PC != none
        && Marker.Author == PC.PlayerReplicationInfo
        && GetMarkedLine(PC, PC.SavedArtilleryCoords, LineStart, LineEnd);
}

static function OnMapMarkerPlaced(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker)
{
    super.OnMapMarkerPlaced(PC, Marker);

    // Tell the player to find a radio so that they can call in off-map support
    PC.QueueHint(54, true);

    PC.ServerSaveArtilleryTarget(Marker.WorldLocation);
}

static function OnMapMarkerRemoved(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker)
{
    PC.ServerSaveArtilleryTarget(vect(0, 0, 0));
}

defaultproperties
{
    MarkerName="Long-Range Fire Support"
    LineHalfLengthMeters=75.0
    IconMaterial=Material'InterfaceArt_tex.overheadmap_Icons'
    IconCoords=(X1=0,Y1=64,X2=63,Y2=127)
    IconColor=(R=255,G=255,B=255,A=128)
    Type=MT_OffMapArtilleryRequest
    Scope=PERSONAL
    OverwritingRule=UNIQUE
    GroupIndex=3
    Cooldown=3
    OnPlacedExternalNotifications(0)=(RoleSelector=ERS_RADIOMAN,Message=Class'DHFireSupportMessage',MessageIndex=2)
    OnPlacedMessage=Class'DHFireSupportMessage'
    OnPlacedMessageIndex=0
}
