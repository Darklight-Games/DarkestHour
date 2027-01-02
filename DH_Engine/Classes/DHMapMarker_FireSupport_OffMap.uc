//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHMapMarker_FireSupport_OffMap extends DHMapMarker
    abstract;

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

// Gets the ends of the line the player marked for their target.
static function bool GetMarkedLine(DHPlayer PC, out Vector LineStart, out Vector LineEnd)
{
    return PC != none && PC.GetArtilleryLine(LineStart, LineEnd);
}

// The target shows the line the player marked through it. The marker is personal, so it's always
// the player's own (personal markers don't record an author).
static function GetMapLines(
    DHPlayer PC,
    DHGameReplicationInfo.MapMarker Marker,
    out array<Vector> Points,
    optional out array<Color> Colors,
    optional out array<int> Widths
    )
{
    local Vector LineStart, LineEnd;

    if (GetMarkedLine(PC, LineStart, LineEnd))
    {
        Points[Points.Length] = LineStart;
        Points[Points.Length] = LineEnd;
    }
}

static function OnMapMarkerPlaced(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker)
{
    super.OnMapMarkerPlaced(PC, Marker);

    // Tell the player to find a radio so that they can call in off-map support
    PC.QueueHint(54, true);

    // The client keeps where the target was marked, and from where, too: the target can be moved
    // on the map only so far from where it was marked, and a line dragged out of it advances away
    // from the observer.
    PC.SavedArtilleryObservedCoords = Marker.WorldLocation;

    if (PC.Pawn != none)
    {
        PC.SavedArtilleryObserverLocation = PC.Pawn.Location;
    }

    PC.ServerSaveArtilleryTarget(Marker.WorldLocation);
}

static function OnMapMarkerRemoved(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker)
{
    PC.ServerSaveArtilleryTarget(vect(0, 0, 0));
}

defaultproperties
{
    MarkerName="Long-Range Fire Support"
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
