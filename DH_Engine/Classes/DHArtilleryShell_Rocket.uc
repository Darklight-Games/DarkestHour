//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// An artillery rocket, such as the BM-13's 132 mm, with the BM-13's whining
// launch as its firing sound, and a rocket's moan as it comes in or passes over.
// Its intense rate of fire is how fast each launcher ripple-fires. Borrows the
// artillery shell's explosions until it has its own.
//==============================================================================

class DHArtilleryShell_Rocket extends DHArtilleryShell;

defaultproperties
{
    DistantSound=Sound'DH_ArtillerySounds.Rockets.bm13_fire_ripple'
    DistantSoundSeconds=4.6
    CloseSound(0)=Sound'DH_ArtillerySounds.Rockets.rocket_incoming01'
    CloseSound(1)=Sound'DH_ArtillerySounds.Rockets.rocket_incoming02'
    CloseSound(2)=Sound'DH_ArtillerySounds.Rockets.rocket_incoming03'
    CloseSoundSeconds(0)=4.24
    CloseSoundSeconds(1)=2.88
    CloseSoundSeconds(2)=4.79
    OverheadSound=Sound'DH_ArtillerySounds.Rockets.rocket_overhead01'
    IntenseRoundsPerMinute=60.0
    EffectScale=1.15
    LaunchEffectClass=Class'DHArtilleryLaunchStreak'
    LaunchFrontageMeters=400.0
    LaunchPositionSpreadMeters=35.0
    ExplosionDecal=Class'DHArtilleryMarkDirt_Large'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Large'
    Damage=1200.0
    DamageRadius=1800.0
    BlurEffectScalar=2.4
}
