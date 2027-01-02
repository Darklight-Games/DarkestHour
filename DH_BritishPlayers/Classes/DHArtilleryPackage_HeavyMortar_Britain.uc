//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth heavy mortars: 4.2-inch ML mortars.
//==============================================================================

class DHArtilleryPackage_HeavyMortar_Britain extends DHArtilleryPackage_HeavyMortar
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_British
    SymbolWeight=WEIGHT_Medium
    CalibreText="4.2-in"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_WP',ShellClass=Class'DHArtilleryShellSmokeWP')
}
