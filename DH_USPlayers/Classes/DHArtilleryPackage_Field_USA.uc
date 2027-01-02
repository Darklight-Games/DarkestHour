//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// US field artillery: 105 mm M2A1 howitzers.
//==============================================================================

class DHArtilleryPackage_Field_USA extends DHArtilleryPackage_Field
    abstract;

defaultproperties
{
    CalibreText="105"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_WP',ShellClass=Class'DHArtilleryShellSmokeWP')
    Munitions(3)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_105mm')
    Munitions(4)=(MunitionClass=Class'DHArtilleryMunition_HEVT',ShellClass=Class'DHArtilleryShell_105mm')
}
