//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// US artillery: adds the creeping barrage, and battalion and division
// concentrations.
//==============================================================================

class DHArtilleryDoctrine_USA extends DHArtilleryDoctrine
    abstract;

defaultproperties
{
    Missions(3)=Class'DHArtilleryMission_CreepingBarrage'
    Scales(1)=Class'DHArtilleryScale_Battalion'
    Scales(2)=Class'DHArtilleryScale_Division'
}
