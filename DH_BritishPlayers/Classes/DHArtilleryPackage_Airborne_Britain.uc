//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth airborne artillery: 75 mm pack howitzers.
//==============================================================================

class DHArtilleryPackage_Airborne_Britain extends DHArtilleryPackage_Airborne
    abstract;

defaultproperties
{
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke_75mm')
}
