//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// German medium artillery: 15 cm sFH 18 howitzers.
//==============================================================================

class DHArtilleryPackage_Medium_Germany extends DHArtilleryPackage_Medium
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_German
    CalibreText="15"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_150mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_150mm')
}
