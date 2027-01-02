//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A medium artillery HE shell of about 150 mm, such as the sFH 18's or the
// 149/19's. The sFH 18 fired 4 rounds a minute in short bursts and 1 1/3 in
// prolonged fire (Tactical and Technical Trends No. 6, 1942).
//==============================================================================

class DHArtilleryShell_150mm extends DHArtilleryShell;

defaultproperties
{
    BurstWidthMeters=64.0
    NormalRoundsPerMinute=1.33
    IntenseRoundsPerMinute=4.0
    MaxSweepCount=2
    EffectScale=1.26
    ExplosionDecal=Class'DHArtilleryMarkDirt_Large'
    ExplosionDecalSnow=Class'DHArtilleryMarkSnow_Large'
    Damage=1850.0
    DamageRadius=2900.0
    BlurEffectScalar=2.8
}
