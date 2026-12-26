//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHMapMarker_SoundRangedHit extends DHMapMarker
    abstract;

defaultproperties
{
    IconColor=(R=150,G=190,B=255,A=255)
    IconMaterial=MaterialSequence'DH_InterfaceArt2_tex.HitMarker'
    IconCoords=(X1=0,Y1=0,X2=31,Y2=31)
    GroupIndex=8
    Type=MT_ArtilleryHit
    OverwritingRule=OFF
    Scope=PERSONAL
    LifetimeSeconds=15
    bShouldFadeOut=true
    Permissions_CanSee(0)=(LevelSelector=TEAM,RoleSelector=ERS_ALL)
    Permissions_CanPlace(0)=ERS_ALL
}
