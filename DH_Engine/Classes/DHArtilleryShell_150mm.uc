//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A medium artillery HE shell of 140 to 150 mm, such as the sFH 18's, the
// 5.5-inch gun's or the 149/19's.
//==============================================================================

class DHArtilleryShell_150mm extends DHArtilleryShell;

defaultproperties
{
    NormalRoundsPerMinute=1.0
    MaxSweepCount=2
    EffectScale=1.26
    ExplosionDecal=Class'DHArtilleryMarkDirt_Large'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Large'
    Damage=1850.0
    DamageRadius=2900.0
    BlurEffectScalar=2.8
}
