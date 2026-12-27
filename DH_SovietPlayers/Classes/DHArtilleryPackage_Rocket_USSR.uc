//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Soviet rocket artillery: a battery of four BM-13 Katyushas, with sixteen 132 mm
// rockets each.
//==============================================================================

class DHArtilleryPackage_Rocket_USSR extends DHArtilleryPackage_Rocket
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_Soviet
    CalibreText="132"
    GunCount=4
    RocketsPerLauncher=16
}
