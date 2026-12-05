//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHVehicleHitEffect extends ROVehicleHitEffect;

var class<ProjectedDecal> HitDecal;
var bool bShouldPlayHitSound; // whether the hit sound is played

// Modified to optionally skip the hit sound (e.g. for explosion fragments, where a sound for every fragment would be too noisy).
simulated function InitHitEffects(Vector HitLoc, Vector HitNormal)
{
    if (bShouldPlayHitSound)
    {
        PlaySound(HitSound, SLOT_None, 3.0, false, 100.0);
    }

    Spawn(Class'DHBulletHitMetalEffect',,, HitLoc, Rotator(HitNormal));

    if (HitDecal != none)
    {
        Spawn(HitDecal, self,, Location, Rotator(-HitNormal));
    }
}

defaultproperties
{
    HitDecal=Class'BulletHoleMetalArmor'
    bShouldPlayHitSound=true
}
