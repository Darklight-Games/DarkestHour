//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DH_UFOShellCanister extends DHBullet;

defaultproperties
{
    WhizType=2
    BallisticCoefficient=4.0
    Speed=4988.0
    Damage=120000.0
    MyDamageType=Class'DHCanisterShotDamageType'

    bIsTracerBullet=true
    TracerEffectClass=Class'DHBulletTracerUFO_YellowOrange'
    StaticMesh=StaticMesh'DH_Tracers.Ger_Tracer_Ball'
    DeflectedMesh=StaticMesh'DH_Tracers.Ger_Tracer_Ball'
    SpeedFudgeScale=1.0
    TracerHue=40
}
