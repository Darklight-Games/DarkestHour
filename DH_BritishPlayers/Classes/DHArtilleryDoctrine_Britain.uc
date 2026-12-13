//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth artillery: adds the creeping barrage and Uncle targets. Its
// observers could order fire directly, with standard drills behind them, so
// every mission arrives sooner.
//==============================================================================

class DHArtilleryDoctrine_Britain extends DHArtilleryDoctrine
    abstract;

defaultproperties
{
    DelayMultiplier=0.75
    Missions(3)=Class'DHArtilleryMission_CreepingBarrage'
    Scales(1)=Class'DHArtilleryScale_Uncle'
}
