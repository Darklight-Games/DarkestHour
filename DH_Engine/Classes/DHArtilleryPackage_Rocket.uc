//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Rocket artillery, such as the German 15 cm Nebelwerfer 41 or the Soviet
// BM-13. It fires only whole salvos, and its pool counts salvos rather than
// rockets. No nation has it by default, so only maps that list it get it.
//==============================================================================

class DHArtilleryPackage_Rocket extends DHArtilleryPackage
    abstract;

defaultproperties
{
    SymbolWeapon=WEAPON_Rocket
    MinFallAngleDegrees=20.0
    MaxFallAngleDegrees=35.0
    MinGunRangeMeters=4000.0
    MaxGunRangeMeters=7000.0
    MinRangeFlightSeconds=15.0
    MaxRangeFlightSeconds=28.0
    MenuName="Rocket Artillery"
    PoolText="{0}/{1} salvos"
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_RocketHE',ShellClass=Class'DHArtilleryShell_Rocket')
    Missions(0)=Class'DHArtilleryMission_RocketSalvo'
    RoundCount=2
    GunCount=6
    RocketsPerLauncher=6
    RangeErrorMeters=60.0
    DeflectionErrorMeters=40.0
    DelaySeconds=25
    CooldownSeconds=300
    CooldownSecondsPerRound=0
}
