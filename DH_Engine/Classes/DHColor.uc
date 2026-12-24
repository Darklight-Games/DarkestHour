//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHColor extends Object
    abstract;

var Color TeamColors[2];

var Color SquadColor;

var Color FriendlyColor;
var Color SelfColor;
var Color AdminColor;
var Color CommandColor;

// Returns the color of a player's name as seen by the viewer, e.g. on the scoreboard and when they talk.
static function Color GetPlayerNameColor(DHPlayerReplicationInfo ViewerPRI, DHPlayerReplicationInfo PRI)
{
    if (PRI == none)
    {
        return Class'UColor'.default.White;
    }

    if (PRI.bAdmin)
    {
        return default.AdminColor;
    }

    if (PRI == ViewerPRI)
    {
        return default.SelfColor;
    }

    if (Class'DHPlayerReplicationInfo'.static.IsInSameSquad(ViewerPRI, PRI))
    {
        return default.SquadColor;
    }

    return GetPlayerTeamColor(PRI);
}

// Returns the color of a player's team, or white if they have no team, e.g. a spectator.
static function Color GetPlayerTeamColor(PlayerReplicationInfo PRI)
{
    if (PRI != none
        && PRI.Team != none
        && PRI.Team.TeamIndex >= 0
        && PRI.Team.TeamIndex < arraycount(default.TeamColors))
    {
        return default.TeamColors[PRI.Team.TeamIndex];
    }

    return Class'UColor'.default.White;
}

defaultproperties
{
    TeamColors(0)=(R=200,G=72,B=72,A=255)       // Crimson
    TeamColors(1)=(R=70,G=118,B=200,A=255)      // Light Blue

    SquadColor=(R=124,G=252,B=0,A=255)          // Greenish

    FriendlyColor=(R=0,G=124,B=252,A=255)       // Blueish
    SelfColor=(R=255,G=215,B=0,A=255)           // Yellow
    AdminColor=(R=255,G=165,B=0,A=255)          // Orange
    CommandColor=(R=225,G=105,B=45,A=255)       // Burnt Orange
}
