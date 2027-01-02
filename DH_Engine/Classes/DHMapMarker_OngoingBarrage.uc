//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHMapMarker_OngoingBarrage extends DHMapMarker
    abstract;

var Color FootprintColor;
var Color ActiveLineColor; // The number of the line under fire.
var Color FiredLineColor;
// The widths of the line under fire and the one after it, in pixels. The other lines are a pixel
// wide, so the lines thicken towards the front.
var int FrontLineWidth;
var int NextLineWidth;
var int AxisHeadWidth; // The width of the axis of advance's arrowhead, so its direction reads at a glance.
var Color LaterLineColor; // The lines after the one after the line under fire, a little dimmer.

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

// Draws the area the mission aims at. A barrage's lines are coloured and widened by where they stand
// from the line under fire, and its axis of advance is a pixel wide with a bolder arrowhead.
static function GetMapLines(
    DHPlayer PC,
    DHGameReplicationInfo.MapMarker Marker,
    out array<Vector> Points,
    optional out array<Color> Colors,
    optional out array<int> Widths
    )
{
    local DHArtillery_FireMission Mission;
    local array<int> LineIndices;
    local int i;

    Mission = GetFireMission(PC, Marker);

    if (Mission == none)
    {
        return;
    }

    Mission.GetFootprintLines(Points, LineIndices);

    for (i = 0; i < LineIndices.Length; ++i)
    {
        Colors[i] = GetLiftLineColor(Mission, LineIndices[i]);
        Widths[i] = GetLiftLineWidth(Mission, LineIndices[i]);
    }
}

// Returns the width of a barrage's line in pixels: widest at the line under fire (the opening line
// before the first salvo), then the line after it, and a pixel for the rest and the axis, whose
// arrowhead (-2) is bolder.
static function int GetLiftLineWidth(DHArtillery_FireMission Mission, int LineIndex)
{
    if (LineIndex == -2)
    {
        return default.AxisHeadWidth;
    }

    if (Mission == none || LineIndex < 0)
    {
        return 1;
    }

    if (LineIndex == Mission.GetFrontLiftLine())
    {
        return default.FrontLineWidth;
    }

    if (LineIndex == Mission.GetFrontLiftLine() + 1)
    {
        return default.NextLineWidth;
    }

    return 1;
}

// Returns the colour of a barrage's line: dimmed once fired on, brightest at the line under fire (the
// opening line before the first salvo), and a little dimmer from two lines past it. The axis takes the
// footprint's colour.
static function Color GetLiftLineColor(DHArtillery_FireMission Mission, int LineIndex)
{
    if (Mission == none || LineIndex < 0 || LineIndex == Mission.GetFrontLiftLine() + 1)
    {
        return default.FootprintColor;
    }

    if (LineIndex > Mission.GetFrontLiftLine() + 1)
    {
        return default.LaterLineColor;
    }

    if (LineIndex < Mission.GetFrontLiftLine())
    {
        return default.FiredLineColor;
    }

    return default.ActiveLineColor;
}

static function Color GetBeeLineColor()
{
    return default.FootprintColor;
}

// Numbers a barrage's lines from its opening line, as on a barrage trace, each in its line's colour.
static function GetMapLineLabels(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker, out array<SMapLineLabel> Labels)
{
    local DHArtillery_FireMission Mission;
    local SMapLineLabel Label;
    local int i;

    Mission = GetFireMission(PC, Marker);

    if (Mission == none)
    {
        return;
    }

    for (i = 0; i < Mission.GetLiftLineCount(); ++i)
    {
        Mission.GetLiftLine(i, Label.Start, Label.End);
        Label.NumberText = string(i + 1);
        Label.NumberColor = GetLiftLineColor(Mission, i);
        Labels[Labels.Length] = Label;
    }
}

static function Actor GetMapLinesActor(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker)
{
    return GetFireMission(PC, Marker);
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
    ActiveLineColor=(R=255,G=255,B=255,A=255)
    FiredLineColor=(R=200,G=200,B=200,A=140)
    FrontLineWidth=3
    NextLineWidth=2
    AxisHeadWidth=2
    LaterLineColor=(R=160,G=160,B=160,A=255)
    Type=MT_ArtilleryBarrage
    OverwritingRule=UNIQUE
    Scope=TEAM
    LifetimeSeconds=-1
    Permissions_CanSee(0)=(LevelSelector=TEAM,RoleSelector=ERS_ALL)
    Permissions_CanPlace(0)=(ERS_ARTILLERY_SPOTTER)
}
