//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A British destroyer, such as an O class, with four 4.7-inch guns.
//==============================================================================

class DHArtilleryPackage_Destroyer_Britain extends DHArtilleryPackage_Destroyer
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_British
    CalibreText="4.7-in"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_120mm')
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_120mm')
    GunCount=4
    RoundCount=40
}
