//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A personal note that players can place to record a sound ranging fix, such as
// a counter-battery report, so they can triangulate a position themselves.
// Any role can use it, and it lasts until removed.

class DHMapMarker_SoundFix extends DHMapMarker
    abstract;

defaultproperties
{
    MarkerName="Sound Fix"
    IconMaterial=Texture'DH_InterfaceArt2_tex.artillery'
    IconColor=(R=180,G=110,B=255,A=255)
    IconCoords=(X1=0,Y1=0,X2=31,Y2=31)
    GroupIndex=4
    Type=MT_CounterBattery
    OverwritingRule=OFF
    Scope=PERSONAL
    LifetimeSeconds=-1
    bCanClearAll=true
    Permissions_CanSee(0)=(LevelSelector=TEAM,RoleSelector=ERS_ALL)
    Permissions_CanRemove(0)=(LevelSelector=TEAM,RoleSelector=ERS_ALL)
    Permissions_CanPlace(0)=ERS_ALL
}
