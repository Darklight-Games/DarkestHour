//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A destroyer's main guns.
//==============================================================================

class DHArtilleryPackage_Destroyer extends DHArtilleryPackage_Naval
    abstract;

defaultproperties
{
    MinFallAngleDegrees=8.0
    MaxFallAngleDegrees=20.0
    MinGunRangeMeters=6000.0
    MaxGunRangeMeters=10000.0
    MinRangeFlightSeconds=12.0
    MaxRangeFlightSeconds=22.0
    MenuName="Destroyer"
    RangeErrorMeters=35.0
    DeflectionErrorMeters=6.0
    DelaySeconds=40
    CooldownSeconds=120
    CooldownSecondsPerRound=3
}
