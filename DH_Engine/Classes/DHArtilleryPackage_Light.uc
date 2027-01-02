//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Light artillery of 75 to 76 mm, such as pack howitzers or light field guns.
// No nation has it by default, so only maps that list it get it.
//==============================================================================

class DHArtilleryPackage_Light extends DHArtilleryPackage
    abstract;

defaultproperties
{
    RangeErrorMeters=15.0
    DeflectionErrorMeters=4.0
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_75mm')
    MenuName="Light Artillery"
    RoundCount=32
    MinGunRangeMeters=3000.0
    MaxGunRangeMeters=7000.0
    MinRangeFlightSeconds=16.0
    MaxRangeFlightSeconds=27.0
}
