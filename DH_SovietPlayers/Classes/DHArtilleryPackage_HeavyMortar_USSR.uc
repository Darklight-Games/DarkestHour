//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Soviet heavy mortars: 120 mm PM-38 mortars.
//==============================================================================

class DHArtilleryPackage_HeavyMortar_USSR extends DHArtilleryPackage_HeavyMortar
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_Soviet
    CalibreText="120"
    Munitions(1)=(MunitionClass=Class'DHArtilleryMunition_Smoke',ShellClass=Class'DHArtilleryShellSmoke')
}
