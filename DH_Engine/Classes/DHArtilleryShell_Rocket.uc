//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// An artillery rocket, such as the 15 cm Nebelwerfer's or the BM-13's 132 mm.
// Borrows the artillery sounds and explosions until it has its own.
//==============================================================================

class DHArtilleryShell_Rocket extends DHArtilleryShell;

defaultproperties
{
    EffectScale=1.15
    LaunchEffectClass=Class'DHArtilleryLaunchStreak'
    LaunchFrontageMeters=400.0
    ExplosionDecal=Class'DHArtilleryMarkDirt_Large'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Large'
    Damage=1200.0
    DamageRadius=1800.0
    BlurEffectScalar=2.4
}
