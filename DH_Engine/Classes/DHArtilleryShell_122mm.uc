//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A 122 mm howitzer HE shell, such as the M-30's.
//==============================================================================

class DHArtilleryShell_122mm extends DHArtilleryShell;

defaultproperties
{
    BurstWidthMeters=40.0
    EffectScale=1.19
    ExplosionDecal=Class'DHArtilleryMarkDirt_Large'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Large'
    Damage=1550.0
    DamageRadius=2350.0
    BlurEffectScalar=2.5
}
