//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A 75 mm howitzer HE shell, such as the M1A1 pack howitzer's or the Italian
// 75/27's. Damage matches the on-map M116 pack howitzer's HE shell. Borrows the
// medium HE explosion until it has its own effects.
//==============================================================================

class DHArtilleryShell_75mm extends DHArtilleryShell;

defaultproperties
{
    Damage=350.0
    DamageRadius=950.0
    BlurEffectScalar=1.5
    ExplosionSound(0)=SoundGroup'ProjectileSounds.OUT_HE_explode01'
    ExplosionSound(1)=SoundGroup'ProjectileSounds.OUT_HE_explode02'
    ExplosionSound(2)=SoundGroup'ProjectileSounds.OUT_HE_explode03'
    ExplosionSound(3)=SoundGroup'ProjectileSounds.OUT_HE_explode04'
    ShellHitDirtEffectClass=Class'DHShellExplosion_MediumHE'
    ShellHitSnowEffectClass=Class'DHShellExplosion_MediumHE'
    ShellHitDirtEffectLowClass=Class'DHShellExplosion_MediumHE'
    ShellHitSnowEffectLowClass=Class'DHShellExplosion_MediumHE'
}
