//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// An 87.6 mm 25-pounder HE shell. It carries a little more explosive than a
// 75 mm shell.
//==============================================================================

class DHArtilleryShell_88mm extends DHArtilleryShell;

defaultproperties
{
    BurstWidthMeters=32.0
    EffectScale=0.72
    ExplosionDecal=Class'DHArtilleryMarkDirt_Small'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Small'
    Damage=400.0
    DamageRadius=1000.0
    BlurEffectScalar=1.6
    ExplosionSound(0)=SoundGroup'ProjectileSounds.OUT_HE_explode01'
    ExplosionSound(1)=SoundGroup'ProjectileSounds.OUT_HE_explode02'
    ExplosionSound(2)=SoundGroup'ProjectileSounds.OUT_HE_explode03'
    ExplosionSound(3)=SoundGroup'ProjectileSounds.OUT_HE_explode04'
}
