//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// How a nation uses its off-map artillery. The multipliers apply to every
// package in the nation's artillery loadout.
//==============================================================================

class DHArtilleryDoctrine extends Object;

var float DelayMultiplier; // Scales the guns' time to prepare, from a request to their first salvo.
var float DispersionMultiplier; // Scales every package's range and deflection errors.
var array<class<DHArtilleryMission> > Missions; // The fire missions the nation can call.
var array<class<DHArtilleryScale> > Scales; // The scales its missions can be fired at, smallest first.

// Returns whether a player can order a mission at a scale. Every player can for now; a future
// Artillery Officer role could be the only one allowed the larger scales.
static function bool CanOrderScale(DHPlayer PC, class<DHArtilleryScale> ScaleClass)
{
    return PC != none && HasScale(ScaleClass);
}

// Returns whether the nation's missions can be fired at a scale.
static function bool HasScale(class<DHArtilleryScale> ScaleClass)
{
    local int i;

    for (i = 0; i < default.Scales.Length; ++i)
    {
        if (ScaleClass != none && ScaleClass == default.Scales[i])
        {
            return true;
        }
    }

    return false;
}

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
    Scales(0)=Class'DHArtilleryScale_Battery'
}
