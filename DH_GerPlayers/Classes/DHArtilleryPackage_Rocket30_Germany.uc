//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// German heavy rocket artillery: a battery of six 30 cm Nebelwerfer 42, with six
// rockets each, in service from July 1943. Its slow, heavy rockets reach only
// about 4.5 km and come down steeply. Maps choose it instead of the 15 cm.
//==============================================================================

class DHArtilleryPackage_Rocket30_Germany extends DHArtilleryPackage_Rocket
    abstract;

defaultproperties
{
    MenuName="Heavy Rocket Artillery"
    SymbolStyle=SYMBOL_German
    SymbolWeight=WEIGHT_Heavy
    CalibreText="30"
    GunCount=6
    RocketsPerLauncher=6
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_RocketHE',ShellClass=Class'DHArtilleryShell_Rocket300mm')
    MaxFallAngleDegrees=45.0
    MinGunRangeMeters=2950.0
    MaxGunRangeMeters=4550.0
    MinRangeFlightSeconds=14.0
    MaxRangeFlightSeconds=29.0
}
