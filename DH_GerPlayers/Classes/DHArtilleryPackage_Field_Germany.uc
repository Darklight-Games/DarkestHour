//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// German field artillery: 10.5 cm leFH 18 howitzers.
//==============================================================================

class DHArtilleryPackage_Field_Germany extends DHArtilleryPackage_Field
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_German
    CalibreText="10,5"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_105mm')
}
