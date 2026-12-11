//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// US airborne artillery: 75 mm M1A1 pack howitzers.
//==============================================================================

class DHArtilleryPackage_Airborne_USA extends DHArtilleryPackage_Airborne
    abstract;

defaultproperties
{
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke_75mm')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_WP',ShellClass=Class'DHArtilleryShellSmokeWP_75mm')
}
