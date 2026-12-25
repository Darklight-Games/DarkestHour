//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A smoke shell of 105 mm or more. It releases its smoke where it lands
// instead of exploding. Borrows the cannon smoke effect and the smoke grenade
// sounds until it has its own.
//==============================================================================

class DHArtilleryShellSmoke extends DHArtilleryShell;

var class<Emitter> SmokeEmitterClass;
var class<Emitter> BurstEffectClass; // The burst before the smoke, if the shell has one.
var Sound SmokeIgniteSound;
var Sound SmokeLoopSound;
var float SmokeSoundDuration; // How long the actor stays on clients, to play the smoke sound.
var float SmokeDurationScale; // Lengthens the borrowed smoke effect's clouds, which last 45 to 60 seconds.
var float ScreenSeconds; // How long one shell's smoke screens, for missions that renew it.
// The distance between a smoke screen's aim points, about the width each cloud fills. FM 6-40
// (1939) gives a 75 mm battery 100 yards of screen with the wind along it.
var float ScreenSpacingMeters;

var bool bHasLanded;

// Releases the smoke. The actor stops and stays on clients until the smoke sound ends.
simulated function Explode(Vector HitLocation, Vector HitNormal)
{
    if (bHasLanded)
    {
        return;
    }

    bHasLanded = true;

    BlowUp(HitLocation);
    SpawnExplosionEffects(HitLocation, HitNormal);

    Velocity = vect(0.0, 0.0, 0.0);
    SetPhysics(PHYS_None);
    SetCollision(false, false);
    bCollideWorld = false;
    SetDrawType(DT_None);

    // Stops replication, so that clients keep their copy to play the smoke sound.
    bTearOff = true;

    if (Level.NetMode == NM_DedicatedServer)
    {
        // Gives bTearOff time to replicate before the server's copy is destroyed.
        LifeSpan = 1.0;
    }
    else
    {
        LifeSpan = SmokeSoundDuration;
    }
}

// Spawns the burst, if the shell has one, and the smoke.
simulated function SpawnExplosionEffects(Vector HitLocation, Vector HitNormal)
{
    if (Level.NetMode == NM_DedicatedServer)
    {
        return;
    }

    PlaySound(ExplosionSound[Rand(arraycount(ExplosionSound))],, 2.0 * TransientSoundVolume,, 10000.0);

    SpawnFlash(HitLocation + (16.0 * HitNormal));

    if (BurstEffectClass != none)
    {
        Spawn(BurstEffectClass,,, HitLocation, Rotator(HitNormal));
    }

    if (SmokeEmitterClass != none)
    {
        ScaleEmitter(
            Spawn(SmokeEmitterClass, self,, HitLocation, Rotator(vect(0.0, 0.0, 1.0))),
            1.0,
            SmokeDurationScale
            );
    }

    PlaySound(SmokeIgniteSound, SLOT_None, 1.5,, 200.0);
    AmbientSound = SmokeLoopSound;
}

defaultproperties
{
    Damage=75.0
    DamageRadius=100.0
    MyDamageType=Class'DHShellSmokeDamageType'

    SmokeEmitterClass=Class'DHSmokeEffect_LargeShell'
    SmokeIgniteSound=Sound'Inf_WeaponsTwo.smoke_ignite'
    SmokeLoopSound=Sound'Inf_WeaponsTwo.smoke_loop'
    SmokeSoundDuration=33.0
    SmokeDurationScale=1.5
    ScreenSeconds=75.0
    ScreenSpacingMeters=34.0
    SoundVolume=255
    SoundRadius=200.0

    ExplosionSound(0)=SoundGroup'ProjectileSounds.OUT_HE_explode01'
    ExplosionSound(1)=SoundGroup'ProjectileSounds.OUT_HE_explode02'
    ExplosionSound(2)=SoundGroup'ProjectileSounds.OUT_HE_explode03'
    ExplosionSound(3)=SoundGroup'ProjectileSounds.OUT_HE_explode04'
    FlashEffectClass=none
}
