//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A 381 mm (15-inch) battleship HE shell, such as HMS Warspite's.
//==============================================================================

class DHArtilleryShell_381mm extends DHArtilleryShell;

defaultproperties
{
    BurstWidthMeters=100.0
    NormalRoundsPerMinute=1.0
    IntenseRoundsPerMinute=2.0
    EffectScale=2.2
    LaunchEffectScale=3.0
    ExplosionDecal=Class'DHArtilleryMarkDirt_Heavy'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Heavy'
    Damage=4500.0
    DamageRadius=5500.0
    BlurEffectScalar=4.5
}
