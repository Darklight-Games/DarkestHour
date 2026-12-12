//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// How a nation uses its off-map artillery. The multipliers apply to every
// package in the nation's artillery loadout.
//==============================================================================

class DHArtilleryDoctrine extends Object;

var float DelayMultiplier; // Scales the time from a request to the first salvo.
var float DispersionMultiplier; // Scales every package's range and deflection errors.
var array<class<DHArtilleryMission> > Missions; // The fire missions the nation can call.

// Returns whether the nation can call a mission.
static function bool HasMission(class<DHArtilleryMission> MissionClass)
{
    local int i;

    if (MissionClass == none)
    {
        return false;
    }

    for (i = 0; i < default.Missions.Length; ++i)
    {
        if (MissionClass == default.Missions[i])
        {
            return true;
        }
    }

    return false;
}

defaultproperties
{
    DelayMultiplier=1.0
    DispersionMultiplier=1.0
    Missions(0)=Class'DHArtilleryMission_Concentration'
    Missions(1)=Class'DHArtilleryMission_SmokeScreen'
    Missions(2)=Class'DHArtilleryMission_HarassingFire'
}
