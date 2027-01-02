//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// US light artillery: 75 mm M1A1 pack howitzers, as airborne units used.
//==============================================================================

class DHArtilleryPackage_Light_USA extends DHArtilleryPackage_Light
    abstract;

defaultproperties
{
    CalibreText="75"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke_75mm')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_WP',ShellClass=Class'DHArtilleryShellSmokeWP_75mm')
}
