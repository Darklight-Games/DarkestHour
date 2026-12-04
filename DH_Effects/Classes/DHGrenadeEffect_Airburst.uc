//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

// Mid-air grenade explosion that also shows its fragments hitting the surrounding surfaces, with the effects appropriate to each surface.
// This is purely visual & clientside, as the fragments' damage is handled by the projectile's blast radius.
class DHGrenadeEffect_Airburst extends GrenadeExplosion_midair;

var int NumFragments; // no. of fragment directions traced
var int NumFragmentHitSounds; // no. of fragment hits that play a sound
var float FragmentRange; // how far (in UU) fragments travel
var class<DHHitEffect> FragmentHitEffectClass; // hit effect for fragments that play a sound
var class<DHHitEffect> SilentFragmentHitEffectClass; // hit effect for the remaining fragments

// Modified to trace fragments in random directions & spawn a hit effect wherever they hit the world.
simulated function PostBeginPlay()
{
    local Vector HitLocation, HitNormal;
    local int NumHits, i;

    super.PostBeginPlay();

    if (Level.NetMode == NM_DedicatedServer)
    {
        return;
    }

    for (i = 0; i < NumFragments; ++i)
    {
        if (Trace(HitLocation, HitNormal, Location + (FragmentRange * VRand()), Location, false) == none)
        {
            continue;
        }

        if (NumHits < NumFragmentHitSounds)
        {
            Spawn(FragmentHitEffectClass,,, HitLocation, Rotator(-HitNormal));
        }
        else
        {
            Spawn(SilentFragmentHitEffectClass,,, HitLocation, Rotator(-HitNormal));
        }

        ++NumHits;
    }
}

defaultproperties
{
    NumFragments=20
    NumFragmentHitSounds=4
    FragmentRange=700.0
    FragmentHitEffectClass=Class'DHBulletHitEffect'
    SilentFragmentHitEffectClass=Class'DHFragmentHitEffect'
}
