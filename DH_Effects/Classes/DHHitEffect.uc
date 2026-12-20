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

var() bool bShouldPlayHitSound; // whether the surface's hit sound is played
var() float MinSoundRadius;
var() float MaxSoundRadius;
var() float EffectScale; // scale of the spawned emitters, e.g. for hits smaller than a bullet's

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

    if (bShouldPlayHitSound && HitEffects[ST].HitSound != none)
    {
        PlaySound(
            HitEffects[ST].HitSound, SLOT_None, TransientSoundVolume, false, RandRange(MinSoundRadius, MaxSoundRadius),,
            true
            );
    }

    if (Owner == none || Owner.EffectIsRelevant(HitLoc, false)) // added effect relevance check, using owning bullet actor to call the function
    {
        if (HitEffects[ST].HitDecal != none)
        {
            Spawn(HitEffects[ST].HitDecal, self,, Location, Rotation);
        }

        if (HitEffects[ST].HitEffect != none)
        {
            ScaleEmitter(Spawn(HitEffects[ST].HitEffect,,, HitLoc, Rotator(HitNormal)), EffectScale);
        }

        if (HitEffects[ST].FlashEffect != none)
        {
            ScaleEmitter(Spawn(HitEffects[ST].FlashEffect,,, HitLoc, Rotator(HitNormal)), EffectScale);
        }
    }
}

// Scales a newly spawned emitter's particles, along with how far they spread, so the whole effect looks the same but smaller or larger.
// Each spawned emitter has its own copy of its particle emitters, so this doesn't affect any other emitter of the same class.
static function ScaleEmitter(Emitter E, float Scale)
{
    local ParticleEmitter PE;
    local BeamEmitter BE;
    local int i;

    if (E == none || Scale == 1.0)
    {
        return;
    }

    for (i = 0; i < E.Emitters.Length; ++i)
    {
        PE = E.Emitters[i];

        if (PE == none)
        {
            continue;
        }

        PE.StartSizeRange = ScaleRangeVector(PE.StartSizeRange, Scale);
        PE.StartLocationOffset *= Scale;
        PE.StartLocationRange = ScaleRangeVector(PE.StartLocationRange, Scale);
        PE.SphereRadiusRange = ScaleRange(PE.SphereRadiusRange, Scale);
        PE.StartVelocityRange = ScaleRangeVector(PE.StartVelocityRange, Scale);
        PE.StartVelocityRadialRange = ScaleRange(PE.StartVelocityRadialRange, Scale);
        PE.Acceleration *= Scale;

        BE = BeamEmitter(PE);

        if (BE != none)
        {
            BE.BeamDistanceRange = ScaleRange(BE.BeamDistanceRange, Scale);
        }
    }
}

// Returns the range scaled by the given amount.
static function Range ScaleRange(Range R, float Scale)
{
    R.Min *= Scale;
    R.Max *= Scale;

    return R;
}

// Returns the range vector scaled by the given amount.
static function RangeVector ScaleRangeVector(RangeVector R, float Scale)
{
    R.X = ScaleRange(R.X, Scale);
    R.Y = ScaleRange(R.Y, Scale);
    R.Z = ScaleRange(R.Z, Scale);

    return R;
}

//=============================================================================
// defaultproperties
//=============================================================================

defaultproperties
{
    bNetTemporary=true
    LifeSpan=0.5
    DrawType=DT_None
    bShouldPlayHitSound=true
    MinSoundRadius=200
    MaxSoundRadius=300
    EffectScale=1.0
    SoundVolume=1.0
    TransientSoundVolume=1.0
}
