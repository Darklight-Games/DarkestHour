//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth artillery: adds the Stonk and the creeping barrage.
//==============================================================================

class DHArtilleryDoctrine_Britain extends DHArtilleryDoctrine
    abstract;

defaultproperties
{
    Missions(3)=Class'DHArtilleryMission_Stonk'
    Missions(4)=Class'DHArtilleryMission_CreepingBarrage'
}
