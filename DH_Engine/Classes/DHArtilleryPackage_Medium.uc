//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Medium artillery, such as the US 155 mm M1 or the German 15 cm sFH 18.
//==============================================================================

class DHArtilleryPackage_Medium extends DHArtilleryPackage
    abstract;

defaultproperties
{
    SymbolWeight=WEIGHT_Medium
    MinFallAngleDegrees=25.0
    MaxFallAngleDegrees=40.0
    MinGunRangeMeters=6000.0
    MaxGunRangeMeters=12000.0
    MinRangeFlightSeconds=25.0
    MaxRangeFlightSeconds=40.0
    RangeErrorMeters=25.0
    DeflectionErrorMeters=6.0
    Munitions(0)=(MunitionClass=Class'DHArtilleryMunition_HE',ShellClass=Class'DHArtilleryShell_155mm')
    MenuName="Medium Artillery"
    RoundCount=32
    DelaySeconds=45
    bCanFireLargerScales=true
}
