//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A battleship's main guns. It fires only HE, a few heavy salvos at a time, so it has no smoke screens.
//==============================================================================

class DHArtilleryPackage_Battleship extends DHArtilleryPackage_Naval
    abstract;

defaultproperties
{
    SymbolWeight=WEIGHT_Heavy
    MinFallAngleDegrees=6.0
    MaxFallAngleDegrees=18.0
    MinGunRangeMeters=9000.0
    MaxGunRangeMeters=18000.0
    MinRangeFlightSeconds=13.0
    MaxRangeFlightSeconds=32.0
    MenuName="Battleship"
    RangeErrorMeters=60.0
    DeflectionErrorMeters=10.0
    DelaySeconds=90
    CooldownSeconds=300
    CooldownSecondsPerRound=10
}
