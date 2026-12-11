//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// An 87.6 mm 25-pounder HE shell. It carries a little more explosive than a
// 75 mm shell. Borrows the medium HE explosion until it has its own effects.
//==============================================================================

class DHArtilleryShell_88mm extends DHArtilleryShell;

defaultproperties
{
    Damage=400.0
    DamageRadius=1000.0
    BlurEffectScalar=1.6
    ExplosionSound(0)=SoundGroup'ProjectileSounds.OUT_HE_explode01'
    ExplosionSound(1)=SoundGroup'ProjectileSounds.OUT_HE_explode02'
    ExplosionSound(2)=SoundGroup'ProjectileSounds.OUT_HE_explode03'
    ExplosionSound(3)=SoundGroup'ProjectileSounds.OUT_HE_explode04'
    ShellHitDirtEffectClass=Class'DHShellExplosion_MediumHE'
    ShellHitSnowEffectClass=Class'DHShellExplosion_MediumHE'
    ShellHitDirtEffectLowClass=Class'DHShellExplosion_MediumHE'
    ShellHitSnowEffectLowClass=Class'DHShellExplosion_MediumHE'
}
