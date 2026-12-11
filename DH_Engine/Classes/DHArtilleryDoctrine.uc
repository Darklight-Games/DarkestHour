//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// How a nation uses its off-map artillery. The multipliers apply to every
// package in the nation's artillery loadout.
//==============================================================================

class DHArtilleryDoctrine extends Object;

var float DelayMultiplier; // Scales the time from a request to the first salvo.
var float SpreadMultiplier; // Scales how far shells land from the target.

defaultproperties
{
    DelayMultiplier=1.0
    SpreadMultiplier=1.0
}
