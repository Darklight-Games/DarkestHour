//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// The 30 cm Nebelwerfer 42's 127 kg rocket, with 45 kg of explosive, about as much
// as a battleship's shell. A launcher fired its six rockets two seconds apart.
// Borrows the 15 cm's firing sound until it has its own.
//==============================================================================

class DHArtilleryShell_Rocket300mm extends DHArtilleryShell_Rocket;

defaultproperties
{
    DistantSound=Sound'DH_ArtillerySounds.Rockets.nebelwerfer41_fire_ripple'
    DistantSoundSeconds=4.5
    IntenseRoundsPerMinute=40.0
    EffectScale=2.0
    ExplosionDecal=Class'DHArtilleryMarkDirt_Heavy'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Heavy'
    Damage=4000.0
    DamageRadius=5000.0
    BlurEffectScalar=4.0
}
