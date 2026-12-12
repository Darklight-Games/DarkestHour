//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// High explosive with a VT (proximity) fuze, which bursts at a steady height over
// the ground. First used against ground targets by US artillery in the Ardennes
// in December 1944, and by the British soon after.
//==============================================================================

class DHArtilleryMunition_HEVT extends DHArtilleryMunition_HE
    abstract;

defaultproperties
{
    MenuName="HE (VT)"
    BurstHeightMeters=10.0
    BurstHeightErrorMeters=2.0
    FailureChance=0.15
    FirstYear=1944
    FirstMonth=12
}
