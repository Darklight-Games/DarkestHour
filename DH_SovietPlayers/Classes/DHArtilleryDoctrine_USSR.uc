//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Soviet artillery: wider dispersion and a slower response than the other
// nations, from less precise fire control and fewer radios forward. Adds the
// rolling barrage, which plays as a creeping barrage.
//==============================================================================

class DHArtilleryDoctrine_USSR extends DHArtilleryDoctrine
    abstract;

defaultproperties
{
    DispersionMultiplier=1.5
    DelayMultiplier=1.5
    Missions(3)=Class'DHArtilleryMission_CreepingBarrage'
}
