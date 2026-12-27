//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// US medium artillery: 155 mm M1 howitzers.
//==============================================================================

class DHArtilleryPackage_Medium_USA extends DHArtilleryPackage_Medium
    abstract;

defaultproperties
{
    CalibreText="155"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_WP',ShellClass=Class'DHArtilleryShellSmokeWP')
    Munitions(3)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_155mm')
    Munitions(4)=(MunitionClass=Class'DHArtilleryMunition_HEVT',ShellClass=Class'DHArtilleryShell_155mm')
}
