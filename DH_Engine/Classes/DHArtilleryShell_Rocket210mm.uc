//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// The 21 cm Nebelwerfer 42's 110 kg rocket, with about 10 kg of explosive, more
// than a 155 mm shell. A launcher ripple-fired its five rockets in about eight
// seconds. Borrows the 15 cm's firing sound until it has its own.
//==============================================================================

class DHArtilleryShell_Rocket210mm extends DHArtilleryShell_Rocket;

defaultproperties
{
    DistantSound=Sound'DH_ArtillerySounds.Rockets.nebelwerfer41_fire_ripple'
    DistantSoundSeconds=4.5
    IntenseRoundsPerMinute=42.0
    EffectScale=1.6
    ExplosionDecal=Class'DHArtilleryMarkDirt_Heavy'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Heavy'
    Damage=2800.0
    DamageRadius=4200.0
    BlurEffectScalar=3.2
}
