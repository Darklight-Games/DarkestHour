//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A white phosphorus shell or mortar bomb of 105 mm or more. It bursts, burns
// those nearby and leaves burning phosphorus that hurts anyone who stays in it.
// Borrows the cannon WP effects until it has its own.
//==============================================================================

class DHArtilleryShellSmokeWP extends DHArtilleryShellSmoke;

var int GasDamage;
var float GasRadius;
var class<DamageType> GasDamageClass;
var float GasEffectDuration;

// Adds the lingering burning phosphorus to the burst.
function BlowUp(Vector HitLocation)
{
    local DHHurtRadius HurtRadius;

    super.BlowUp(HitLocation);

    if (Role != ROLE_Authority)
    {
        return;
    }

    HurtRadius = Spawn(Class'DHHurtRadius',,, HitLocation);

    if (HurtRadius != none)
    {
        HurtRadius.DamageAmount = GasDamage;
        HurtRadius.DamageRadius = GasRadius;
        HurtRadius.LifeSpan = GasEffectDuration;
        HurtRadius.DamageType = GasDamageClass;
        HurtRadius.SetDamageTimerRate(2.0);
    }
}

defaultproperties
{
    Damage=100.0
    DamageRadius=480.0
    MyDamageType=Class'DHShellSmokeWPDamageType'
    GasDamage=10
    GasRadius=1100.0
    GasDamageClass=Class'DHShellSmokeWPGasDamageType_Artillery'
    GasEffectDuration=50.0

    SmokeEmitterClass=Class'DHSmokeEffect_LargeShellWP'
    ShellHitDirtEffectClass=Class'DHShellExplosion_MediumWP'
    FlashEffectClass=Class'DHArtilleryFlashEffect'
}
