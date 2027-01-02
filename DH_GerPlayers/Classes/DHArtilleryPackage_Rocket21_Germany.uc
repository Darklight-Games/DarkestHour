//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// German heavy rocket artillery: a battery of six 21 cm Nebelwerfer 42, with five
// rockets each, in service from 1942. Its rockets fly further and scatter far
// wider than the 15 cm's, over about 500 by 130 m for half of them (Lexikon der
// Wehrmacht). Maps choose it instead of the 15 cm.
//==============================================================================

class DHArtilleryPackage_Rocket21_Germany extends DHArtilleryPackage_Rocket
    abstract;

defaultproperties
{
    SymbolStyle=SYMBOL_German
    SymbolWeight=WEIGHT_Medium
    CalibreText="21"
    GunCount=6
    RocketsPerLauncher=5
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_RocketHE',ShellClass=Class'DHArtilleryShell_Rocket210mm')
    MaxFallAngleDegrees=40.0
    MinGunRangeMeters=5100.0
    MaxGunRangeMeters=7500.0
    MinRangeFlightSeconds=19.0
    MaxRangeFlightSeconds=34.0
    RangeErrorMeters=160.0
    DeflectionErrorMeters=42.0
}
