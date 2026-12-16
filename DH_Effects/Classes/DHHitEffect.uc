//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHHitEffect extends Effects
    abstract;

// Merging modifications from 'old' DHBulletHitEffect into this new parent class to
// support additional material surface types and new funtionality for a variety
// of DH projectile classes (bullets, rockets, mortars, tank shells, etc.) if we want.

struct DHHitEffectData
{
    var class<ProjectedDecal> HitDecal;
    var class<Emitter> HitEffect;
    var class<Emitter> FlashEffect; // new for DH
    var Sound HitSound;
};

// overwritten from ROHitEffect to expand array to 50 from 20
var() DHHitEffectData HitEffects[50];

var() float MinSoundRadius;
var() float MaxSoundRadius;

// A hit sound is skipped if another one played this close in space and time, so that many pellets landing together
// (e.g. a shotgun or canister shot) don't stack identical sounds and fill the sound channels.
var() float HitSoundThrottleTime;
var() float HitSoundThrottleRadius;
var float LastHitSoundTime; // only the class default is used, to remember the last hit sound of this class
var Vector LastHitSoundLocation; // only the class default is used

// Returns true if a hit sound of this class has just played close by, so this one would add nothing.
simulated function bool IsHitSoundThrottled()
{
    local float TimeSinceLastHitSound;

    TimeSinceLastHitSound = Level.TimeSeconds - default.LastHitSoundTime;

    // A negative time means the last hit sound was in a previous level.
    return TimeSinceLastHitSound >= 0.0
        && TimeSinceLastHitSound < HitSoundThrottleTime
        && VSizeSquared(Location - default.LastHitSoundLocation) < Square(HitSoundThrottleRadius);
}

// Returns the emitter for a surface type, or the default surface's if it has none.
static function class<Emitter> GetHitEmitterClass(ESurfaceTypes ST)
{
    if (default.HitEffects[ST].HitEffect != none)
    {
        return default.HitEffects[ST].HitEffect;
    }

    return default.HitEffects[0].HitEffect;
}

simulated function PostNetBeginPlay()
{
    local ESurfaceTypes ST;
    local Vector HitLoc, HitNormal;
    local Material HitMat;

    if (Level.NetMode == NM_DedicatedServer)
    {
        return;
    }

    Trace(HitLoc, HitNormal, Location + Vector(Rotation) * 16.0, Location, true,, HitMat);

    if (HitMat != none)
    {
        ST = ESurfaceTypes(HitMat.SurfaceType);
    }
    else
    {
        ST = EST_Default;
    }

    // Exit function (Custom00 is a material that we don't want to spawn effects on)
    if (ST == EST_Custom00)
    {
        return;
    }

    if (HitEffects[ST].HitSound != none && !IsHitSoundThrottled())
    {
        PlaySound(
            HitEffects[ST].HitSound, SLOT_None, TransientSoundVolume, false, RandRange(MinSoundRadius, MaxSoundRadius),,
            true
            );

        default.LastHitSoundTime = Level.TimeSeconds;
        default.LastHitSoundLocation = Location;
    }

    if (Owner == none || Owner.EffectIsRelevant(HitLoc, false)) // added effect relevance check, using owning bullet actor to call the function
    {
        if (HitEffects[ST].HitDecal != none)
        {
            Spawn(HitEffects[ST].HitDecal, self,, Location, Rotation);
        }

        if (HitEffects[ST].HitEffect != none)
        {
            Spawn(HitEffects[ST].HitEffect,,, HitLoc, Rotator(HitNormal));
        }

        if (HitEffects[ST].FlashEffect != none)
        {
            Spawn(HitEffects[ST].FlashEffect,,, HitLoc, Rotator(HitNormal));
        }
    }
}

//=============================================================================
// defaultproperties
//=============================================================================

defaultproperties
{
    bNetTemporary=true
    LifeSpan=0.5
    DrawType=DT_None
    MinSoundRadius=50
    MaxSoundRadius=75
    TransientSoundVolume=2.0 // the maximum, as PlaySound halves the volume and clamps it to 1
    HitSoundThrottleTime=0.03 // shorter than the gap between rounds of the fastest firing MG (MG 42, ~0.05s)
    HitSoundThrottleRadius=300.0 // ~5m
}
