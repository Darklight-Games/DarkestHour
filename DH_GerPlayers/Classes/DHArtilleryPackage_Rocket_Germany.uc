//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// German rocket artillery: a battery of six 15 cm Nebelwerfer 41, with six rockets each.
//==============================================================================

class DHArtilleryPackage_Rocket_Germany extends DHArtilleryPackage_Rocket
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_German
    CalibreText="15"
    GunCount=6
    RocketsPerLauncher=6
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_RocketHE',ShellClass=Class'DHArtilleryShell_Rocket158mm')
}
