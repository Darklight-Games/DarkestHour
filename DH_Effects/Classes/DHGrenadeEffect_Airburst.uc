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
var bool bShouldCheckVehicles; // whether fragments can hit vehicles, for explosions that will often be next to one
var class<DHVehicleHitEffect> VehicleFragmentHitEffectClass; // hit effect for fragments that hit a vehicle
var class<Emitter> DustRingClass; // dust kicked up from the ground beneath the burst
var float DustRingMaxHeight; // the burst must be within this height (in UU) of the ground to kick up dust

// Modified to trace fragments in random directions & spawn a hit effect wherever they hit the world, or a vehicle if enabled.
// Vehicles are checked individually, as that's cheaper than tracing against all actors.
simulated function PostBeginPlay()
{
    local array<Actor> Vehicles;
    local Actor A;
    local DHVehicleHitEffect VehicleHitEffect;
    local Vector TraceEnd, HitLocation, HitNormal, VehicleHitLocation, VehicleHitNormal;
    local bool bHitWorld, bHitVehicle;
    local int NumHits, i, j;

    super.PostBeginPlay();

    if (Level.NetMode == NM_DedicatedServer)
    {
        return;
    }

    SpawnDustRing();

    // Vehicle weapons (e.g. turrets) are separate collision actors from their vehicle, so we need to check them too.
    if (bShouldCheckVehicles)
    {
        foreach CollidingActors(Class'Actor', A, FragmentRange)
        {
            if (Vehicle(A) != none || ROVehicleWeapon(A) != none)
            {
                Vehicles[Vehicles.Length] = A;
            }
        }
    }

    for (i = 0; i < NumFragments; ++i)
    {
        TraceEnd = Location + (FragmentRange * VRand());
        bHitVehicle = false;
        bHitWorld = Trace(HitLocation, HitNormal, TraceEnd, Location, false) != none;

        if (bHitWorld)
        {
            TraceEnd = HitLocation; // vehicles beyond the world hit are blocked
        }

        // Find the nearest vehicle hit, shortening the trace each time so that only nearer vehicles are hit after it.
        for (j = 0; j < Vehicles.Length; ++j)
        {
            if (Vehicles[j] != none && !Vehicles[j].TraceThisActor(VehicleHitLocation, VehicleHitNormal, TraceEnd, Location))
            {
                TraceEnd = VehicleHitLocation;
                HitNormal = VehicleHitNormal;
                bHitVehicle = true;
            }
        }

        if (bHitVehicle)
        {
            VehicleHitEffect = Spawn(VehicleFragmentHitEffectClass,,, TraceEnd, Rotator(-HitNormal));

            if (VehicleHitEffect != none)
            {
                VehicleHitEffect.bShouldPlayHitSound = NumHits < NumFragmentHitSounds;
                VehicleHitEffect.EffectScale = FragmentHitEffectClass.default.EffectScale; // match the size of the other fragment hits
                VehicleHitEffect.InitHitEffects(TraceEnd, HitNormal);
            }
        }
        else if (!bHitWorld)
        {
            continue; // didn't hit anything
        }
        else if (NumHits < NumFragmentHitSounds)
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

// Spawns a ring of dust on the ground beneath the burst, if the ground is close enough.
simulated function SpawnDustRing()
{
    local Vector HitLocation, HitNormal;

    if (DustRingClass == none || Trace(HitLocation, HitNormal, Location - vect(0.0, 0.0, 1.0) * DustRingMaxHeight, Location, false) == none)
    {
        return;
    }

    Spawn(DustRingClass,,, HitLocation, Rotator(vect(0.0, 0.0, 1.0)));
}

defaultproperties
{
    NumFragments=20
    NumFragmentHitSounds=4
    FragmentRange=700.0
    FragmentHitEffectClass=Class'DHFragmentHitEffect'
    SilentFragmentHitEffectClass=Class'DHFragmentHitEffect_Silent'
    VehicleFragmentHitEffectClass=Class'DHVehicleHitEffect'
    DustRingClass=Class'DHGrenadeEffect_AirburstDust'
    DustRingMaxHeight=300.0 // 5m
}
