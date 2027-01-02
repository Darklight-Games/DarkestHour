//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Commonwealth rocket artillery: two Land Mattress projectors, with thirty-two
// 3-inch rockets each. It saw combat from November 1944.
//==============================================================================

class DHArtilleryPackage_Rocket_Britain extends DHArtilleryPackage_Rocket
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_British
    CalibreText="3-in"
    GunCount=2
    RocketsPerLauncher=32
}
