//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHMapMarker_SoundRangedHit extends DHMapMarker
    abstract;

// Shows the name of the gunner who fired the shell, unless it was the viewing player.
static function string GetCaptionString(DHPlayer PC, DHGameReplicationInfo.MapMarker Marker)
{
    if (PC == none || Marker.Author == none || Marker.Author == PC.PlayerReplicationInfo)
    {
        return "";
    }

    return Marker.Author.PlayerName;
}

defaultproperties
{
    MarkerName="Sound Ranged Hit"
    IconColor=(R=255,G=220,B=120,A=255)
    IconMaterial=MaterialSequence'DH_InterfaceArt2_tex.HitMarker'
    IconCoords=(X1=0,Y1=0,X2=31,Y2=31)
    GroupIndex=8
    Type=MT_ArtilleryHit
    OverwritingRule=OFF
    Scope=PERSONAL
    LifetimeSeconds=30
    bShouldFadeOut=true
    Permissions_CanSee(0)=(LevelSelector=TEAM,RoleSelector=ERS_ALL)
    Permissions_CanPlace(0)=ERS_ALL
}
