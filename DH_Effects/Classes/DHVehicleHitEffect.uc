//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHVehicleHitEffect extends ROVehicleHitEffect;

var class<ProjectedDecal> HitDecal;
var bool bShouldPlayHitSound; // whether the hit sound is played
var float EffectScale; // scale of the spawned emitter, e.g. for hits smaller than a bullet's

// Modified to optionally skip the hit sound & scale the effect (e.g. for explosion fragments, where a sound for every fragment would be too noisy).
simulated function InitHitEffects(Vector HitLoc, Vector HitNormal)
{
    if (bShouldPlayHitSound)
    {
        PlaySound(HitSound, SLOT_None, 3.0, false, 100.0);
    }

    Class'DHHitEffect'.static.ScaleEmitter(Spawn(Class'DHBulletHitMetalEffect',,, HitLoc, Rotator(HitNormal)), EffectScale);

    if (HitDecal != none)
    {
        Spawn(HitDecal, self,, Location, Rotator(-HitNormal));
    }
}

defaultproperties
{
    HitDecal=Class'BulletHoleMetalArmor'
    bShouldPlayHitSound=true
    EffectScale=1.0
}
