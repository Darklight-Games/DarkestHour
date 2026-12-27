//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// US heavy mortars: 4.2-inch M2 chemical mortars.
//==============================================================================

class DHArtilleryPackage_HeavyMortar_USA extends DHArtilleryPackage_HeavyMortar
    abstract;

defaultproperties
{
    CalibreText="4.2-in"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_WP',ShellClass=Class'DHArtilleryShellSmokeWP')
}
