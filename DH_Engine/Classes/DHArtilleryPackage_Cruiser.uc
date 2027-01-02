//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A light cruiser's 6-inch main guns.
//==============================================================================

class DHArtilleryPackage_Cruiser extends DHArtilleryPackage_Naval
    abstract;

defaultproperties
{
    MinFallAngleDegrees=10.0
    MaxFallAngleDegrees=30.0
    MinGunRangeMeters=8500.0
    MaxGunRangeMeters=14000.0
    MinRangeFlightSeconds=15.0
    MaxRangeFlightSeconds=34.0
    MenuName="Cruiser"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_152mm')
    GunCount=12
    RoundCount=48
    RangeErrorMeters=40.0
    DeflectionErrorMeters=7.0
    DelaySeconds=50
    CooldownSeconds=180
    CooldownSecondsPerRound=3
}
