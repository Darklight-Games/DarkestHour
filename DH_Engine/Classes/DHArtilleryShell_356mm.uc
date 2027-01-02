//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A 356 mm (14-inch) battleship HE shell, such as USS Texas's.
//==============================================================================

class DHArtilleryShell_356mm extends DHArtilleryShell;

defaultproperties
{
    BurstWidthMeters=90.0
    NormalRoundsPerMinute=1.0
    IntenseRoundsPerMinute=2.0
    EffectScale=2.0
    LaunchEffectScale=3.0
    ExplosionDecal=Class'DHArtilleryMarkDirt_Heavy'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Heavy'
    Damage=4000.0
    DamageRadius=5000.0
    BlurEffectScalar=4.0
}
