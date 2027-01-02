//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A US light cruiser, such as a Cleveland class, with twelve 6"/47 guns.
//==============================================================================

class DHArtilleryPackage_Cruiser_USA extends DHArtilleryPackage_Cruiser
    abstract;

defaultproperties
{
    CalibreText="6-in"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_WP',ShellClass=Class'DHArtilleryShellSmokeWP')
    Munitions(3)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_152mm')
    Munitions(4)=(MunitionClass=Class'DHArtilleryMunition_HEVT',ShellClass=Class'DHArtilleryShell_152mm')
}
