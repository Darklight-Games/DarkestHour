//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Soviet field artillery: 122 mm M-30 howitzers.
//==============================================================================

class DHArtilleryPackage_Field_USSR extends DHArtilleryPackage_Field
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_Soviet
    CalibreText="122"
    RangeErrorMeters=20.0
    DeflectionErrorMeters=5.0
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_122mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_122mm')
}
