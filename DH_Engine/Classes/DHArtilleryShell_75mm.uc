//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A 75 mm howitzer HE shell, such as the M1A1 pack howitzer's or the Italian
// 75/27's. Damage matches the on-map M116 pack howitzer's HE shell.
//==============================================================================

class DHArtilleryShell_75mm extends DHArtilleryShell;

defaultproperties
{
    BurstWidthMeters=27.0
    IntenseRoundsPerMinute=6.0
    EffectScale=0.7
    ExplosionDecal=Class'DHArtilleryMarkDirt_Small'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Small'
    Damage=350.0
    DamageRadius=950.0
    BlurEffectScalar=1.5
    ExplosionSound(0)=SoundGroup'ProjectileSounds.OUT_HE_explode01'
    ExplosionSound(1)=SoundGroup'ProjectileSounds.OUT_HE_explode02'
    ExplosionSound(2)=SoundGroup'ProjectileSounds.OUT_HE_explode03'
    ExplosionSound(3)=SoundGroup'ProjectileSounds.OUT_HE_explode04'
}
