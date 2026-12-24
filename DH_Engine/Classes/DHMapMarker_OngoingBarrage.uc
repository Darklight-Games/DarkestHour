//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHMapMarker_OngoingBarrage extends DHMapMarker
    abstract;

var Color FootprintColor;

// Gets the team's fire mission the marker is for: the one on its location.
static function DHArtillery_FireMission GetFireMission(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker)
{
    local DHGameReplicationInfo GRI;
    local DHArtillery_FireMission Mission;
    local int i;

    if (PC == none)
    {
        return none;
    }

    GRI = DHGameReplicationInfo(PC.GameReplicationInfo);

    if (GRI == none)
    {
        return none;
    }

    // Replicated locations are rounded, so the mission only needs to be close to the marker.
    for (i = 0; i < arraycount(GRI.DHArtillery); ++i)
    {
        Mission = DHArtillery_FireMission(GRI.DHArtillery[i]);

        if (Mission != none
            && Mission.GetTeamIndex() == PC.GetTeamNum()
            && VSize(Mission.Location - Marker.WorldLocation) < Class'DHUnits'.static.MetersToUnreal(1.0))
        {
            return Mission;
        }
    }

    return none;
}

// Draws the area the mission aims at.
static function GetMapLines(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker, out array<Vector> Points)
{
    local DHArtillery_FireMission Mission;

    Mission = GetFireMission(PC, Marker);

    if (Mission != none)
    {
        Mission.GetFootprintLines(Points);
    }
}

static function Color GetBeeLineColor()
{
    return default.FootprintColor;
}

// The first letter of the caller's squad, as squad leaders are tagged on the map.
static function string GetIconText(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker)
{
    if (PC == none || PC.SquadReplicationInfo == none || Marker.SquadIndex == 255)
    {
        return "";
    }

    return Caps(Mid(PC.SquadReplicationInfo.GetSquadName(PC.GetTeamNum(), Marker.SquadIndex), 0, 1));
}

defaultproperties
{
    MarkerName="Ongoing Barrage"

    IconMaterial=Material'InterfaceArt_tex.overheadmap_Icons'
    IconCoords=(X1=0,Y1=64,X2=63,Y2=127)
    IconColor=(R=255,G=255,B=255,A=255)
    FootprintColor=(R=200,G=200,B=200,A=255)
    Type=MT_ArtilleryBarrage
    OverwritingRule=UNIQUE
    Scope=TEAM
    LifetimeSeconds=-1
    Permissions_CanSee(0)=(LevelSelector=TEAM,RoleSelector=ERS_ALL)
    Permissions_CanPlace(0)=(ERS_ARTILLERY_SPOTTER)
}
