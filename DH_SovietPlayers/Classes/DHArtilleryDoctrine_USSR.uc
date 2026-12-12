//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Soviet artillery: wider dispersion and a slower response than the other
// nations, from less precise fire control and fewer radios forward. Adds the
// rolling barrage, which plays as a creeping barrage, and scheduled fire, the only
// way to fire at battalion or regiment scale.
//==============================================================================

class DHArtilleryDoctrine_USSR extends DHArtilleryDoctrine
    abstract;

defaultproperties
{
    DispersionMultiplier=1.5
    DelayMultiplier=1.5
    Missions(3)=Class'DHArtilleryMission_CreepingBarrage'
    Missions(4)=Class'DHArtilleryMission_ScheduledFire'
    Scales(1)=Class'DHArtilleryScale_SovietBattalion'
    Scales(2)=Class'DHArtilleryScale_SovietRegiment'
}
