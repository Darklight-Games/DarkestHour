//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth artillery: adds the Stonk and the creeping barrage, and Mike and
// Uncle targets.
//==============================================================================

class DHArtilleryDoctrine_Britain extends DHArtilleryDoctrine
    abstract;

defaultproperties
{
    Missions(3)=Class'DHArtilleryMission_Stonk'
    Missions(4)=Class'DHArtilleryMission_CreepingBarrage'
    Scales(1)=Class'DHArtilleryScale_Mike'
    Scales(2)=Class'DHArtilleryScale_Uncle'
}
