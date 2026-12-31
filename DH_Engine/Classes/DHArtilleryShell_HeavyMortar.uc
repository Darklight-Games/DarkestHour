//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A 4.2-inch or 120 mm heavy mortar HE bomb. It carries more explosive than a
// 105 mm shell. Borrows the 81 mm mortar's incoming and firing sounds until it
// has its own.
//==============================================================================

class DHArtilleryShell_HeavyMortar extends DHArtilleryShell;

defaultproperties
{
    IntenseRoundsPerMinute=8.0
    EffectScale=1.18
    LaunchEffectScale=0.5
    ExplosionDecal=Class'DHArtilleryMarkDirt_Large'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Large'
    DistantSound=Sound'DH_MortarSounds.Fire.81mm_mortar_fire_distant_01'
    DistantSoundSeconds=3.77
    CloseSoundSeconds(0)=1.46
    CloseSoundSeconds(1)=1.46
    CloseSoundSeconds(2)=1.46
    CloseSound(0)=Sound'DH_MortarSounds.Incoming.81mm_mortar_whistle_01'
    CloseSound(1)=Sound'DH_MortarSounds.Incoming.81mm_mortar_whistle_02'
    CloseSound(2)=Sound'DH_MortarSounds.Incoming.81mm_mortar_whistle_03'
    Damage=1450.0
    DamageRadius=2150.0
    BlurEffectScalar=2.4
    Speed=6500.0
    MaxSpeed=6500.0
}
