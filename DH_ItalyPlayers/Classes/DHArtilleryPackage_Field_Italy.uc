//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Italian field artillery: 100/17 howitzers, the divisional artillery's heavier
// guns.
//==============================================================================

class DHArtilleryPackage_Field_Italy extends DHArtilleryPackage_Field
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_Italian
    CalibreText="(100/17)"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_100mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_100mm')
}
