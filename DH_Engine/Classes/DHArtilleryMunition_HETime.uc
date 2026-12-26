//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// High explosive with a time fuze, set to burst in the air over the target. Time
// fuzes were erratic, so burst heights vary widely: some shells burst on the
// ground and some too high to do much.
//==============================================================================

class DHArtilleryMunition_HETime extends DHArtilleryMunition_HE
    abstract;

defaultproperties
{
    MenuName="HE (Time)"
    BurstHeightMeters=15.0
    BurstHeightErrorMeters=8.0
}
