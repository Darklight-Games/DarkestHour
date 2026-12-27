//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A British light cruiser, such as a Town class, with twelve 6-inch guns.
//==============================================================================

class DHArtilleryPackage_Cruiser_Britain extends DHArtilleryPackage_Cruiser
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_British
    CalibreText="6-in"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
    Munitions(2)=(MunitionClass=Class'DHArtilleryMunition_HETime',ShellClass=Class'DHArtilleryShell_152mm')
}
