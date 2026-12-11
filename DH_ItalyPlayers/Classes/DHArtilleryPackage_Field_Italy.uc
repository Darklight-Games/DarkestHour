//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Italian field artillery: 75/27 guns and 100/17 howitzers. It fires 75 mm
// shells for now.
//==============================================================================

class DHArtilleryPackage_Field_Italy extends DHArtilleryPackage_Field
    abstract;

defaultproperties
{
    RangeErrorMeters=15.0
    DeflectionErrorMeters=4.0
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_75mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke_75mm')
}
