//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth field artillery: 25-pounder gun-howitzers.
//==============================================================================

class DHArtilleryPackage_Field_Britain extends DHArtilleryPackage_Field
    abstract;

defaultproperties
{
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_88mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    GunCount=8
    RoundCount=144
}
