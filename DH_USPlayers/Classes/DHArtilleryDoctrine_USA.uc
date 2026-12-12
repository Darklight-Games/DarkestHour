//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// US artillery: adds the creeping barrage.
//==============================================================================

class DHArtilleryDoctrine_USA extends DHArtilleryDoctrine
    abstract;

defaultproperties
{
    Missions(3)=Class'DHArtilleryMission_CreepingBarrage'
}
