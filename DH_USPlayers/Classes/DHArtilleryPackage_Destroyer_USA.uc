//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A US destroyer, such as a Fletcher class, with five 5"/38 guns.
//==============================================================================

class DHArtilleryPackage_Destroyer_USA extends DHArtilleryPackage_Destroyer
    abstract;

defaultproperties
{
    CalibreText="5-in"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_127mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_WP',ShellClass=Class'DHArtilleryShellSmokeWP')
    Munitions(3)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_127mm')
    Munitions(4)=(MunitionClass=Class'DHArtilleryMunition_HEVT',ShellClass=Class'DHArtilleryShell_127mm')
    GunCount=5
    RoundCount=50
}
