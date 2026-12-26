//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A 152 or 155 mm HE shell, such as the M1 howitzer's or the ML-20's. Damage
// matches the on-map ISU-152's HE shell.
//==============================================================================

class DHArtilleryShell_155mm extends DHArtilleryShell;

defaultproperties
{
    BurstWidthMeters=64.0
    NormalRoundsPerMinute=1.0
    IntenseRoundsPerMinute=2.0
    MaxSweepCount=2
    EffectScale=1.45
    ExplosionDecal=Class'DHArtilleryMarkDirt_Heavy'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Heavy'
    Damage=2200.0
    DamageRadius=3500.0
    BlurEffectScalar=3.0
}
