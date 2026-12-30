//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHArtilleryShell extends DHProjectile;

// All variables from deprecated ROArtilleryShell:
// (less those deprecated or unused)
var byte CloseSoundIndex; // replaces SavedCloseSound as now only the server selects random CloseSound & replicates it to net clients
var bool bAlreadyDroppedProjectile; // renamed from bDroppedProjectileFirst
var bool bAlreadyPlayedCloseSound; // renamed from bAlreadyPlayedFarSound (was incorrect name)

// Sounds & explosion effects
var Sound DistantSound; // sound of the artillery distant overhead (no longer an array as there's only 1 sound)
var Sound CloseSound[3]; // sound of the artillery whooshing in close (array size reduced from 4 as there are only 3 sounds)
// How long DistantSound and each CloseSound last, in seconds. The shell's timing follows them, so they
// are fixed rather than read from the sounds: every machine then times the shell alike, even one that
// plays no sound, such as a dedicated server.
var float DistantSoundSeconds;
var float CloseSoundSeconds[3];
// The firing sound plays this far from the listener, in the direction of the guns, so it comes from
// where the guns are whatever the listener's distance to them, and is heard when the sound of the gun
// firing would reach them. Guns that fire together, from about the same direction, play it once: no
// two firing sounds from within FireSoundDegrees of each other start within FireSoundInterval seconds.
// Staggered shots each play their own.
var float FireSoundMeters;
var float FireSoundInterval;
var float FireSoundDegrees;
var float SoundMetersPerSecond;
// When recent firing sounds play, and the yaw they come from. Shared by all shells, through the default.
var float FireSoundTimes[16];
var int FireSoundYaws[16];
// Where the shell's gun stands, set by its fire mission: the way to it from here, as a yaw, its range
// in metres and the shell's time of flight from it, and how long the shell waits before it falls. A
// shell without a gun, such as one from a level's artillery actor, plays its firing sound as it spawns.
var int GunYaw;
var float GunRangeMeters;
var float GunFlightSeconds;
var float LeadSeconds;
var float SpawnTime;
var Sound ExplosionSound[4]; // sound of the artillery exploding
var class<DHHitEffect> HitEffectClass; // The burst emitter for each surface, at normal detail.
var float HitEffectScale; // Scales the surface burst emitters, on top of EffectScale.
var class<Emitter> ShellHitDirtEffectLowClass; // artillery hitting dirt emitter low settings
var class<Emitter> ShellHitSnowEffectLowClass; // artillery hitting snow emitter low settings
var float EffectScale; // Scales the hit emitters' particles, for a shell bigger or smaller than they were made for.
var class<Emitter> AirburstEffectClass;
var float AirburstEffectScale; // Scales the airburst emitter, on top of EffectScale.
var class<Emitter> AirburstFragmentsClass; // Fragments thrown down from an airburst, at normal detail.
var class<DHArtilleryAirburstDust> AirburstDustClass; // Dust raised from the ground below an airburst, at normal detail.
var float AirburstDustMaxHeight; // The burst height, in Unreal units, at which no dust is raised.
var class<Actor> FlashEffectClass; // Brief light at the burst, scaled by EffectScale.
var class<DHFragmentWhiz> FragmentWhizClass;
var float FragmentWhizRadiusScale; // How far fragments are heard whizzing past, as a multiple of DamageRadius.
var int MaxFragmentWhizzes; // How many fragments whiz past a player right at the burst; fewer further away.

// The height above the ground at which a fuzed shell bursts, in Unreal units, or 0 to burst on impact.
var float BurstHeight;
var bool bBurstsInAir;
var float BurstAltitude; // The height a shell that bursts in the air bursts at, set once it knows the ground below.
// The sound of the shell passing overhead, heard by a player near the part of its flight before it
// appears: how far from its trajectory they hear it, and how far back along it.
var Sound OverheadSound;
var float OverheadRadiusMeters;
var float MaxOverheadMeters;
var bool bHasCheckedOverhead;
var bool bIsAirburst; // Whether the shell has burst in the air.
// How much of an airburst's height above a person counts toward its distance from them, because its
// fragments are thrown down over a wide area.
var float AirburstHeightScale;
// The rounds per minute each gun fires at the normal rate of fire, which barrages are fired at.
// Field guns fired about three (1943 British planning data) and medium guns about one.
var float NormalRoundsPerMinute;
// The rounds per minute each gun fires at the intense rate missions open with, before settling to
// the normal rate. FM 6-40 (1939) opens 75 mm barrages at six a minute.
var float IntenseRoundsPerMinute;
// The most places each gun sweeps through on a wide target. FM 6-40 (1939) sweeps field guns
// across up to three, and 155 mm guns across two.
var int MaxSweepCount;
// The width of ground a burst is effective over, from its side spray. An open sheaf spaces the guns
// this far apart. FM 6-40 (1939) gives 30 yards for 75 mm, 40 for 105 mm and 70 for 155 mm.
var float BurstWidthMeters;

// Camera shake & blur
var Vector ShakeRotMag; // how far to rot view
var Vector ShakeRotRate; // how fast to rot view
var float ShakeRotTime; // how much time to rotate the player's view
var Vector ShakeOffsetMag; // max view offset vertically
var Vector ShakeOffsetRate; // how fast to offset view vertically
var float ShakeOffsetTime; // how much time to offset view
var float BlurTime; // how long blur effect should last for this shell
var float BlurEffectScalar;

replication
{
    // Variables the server will replicate to clients when this actor is 1st replicated
    reliable if (bNetInitial && bNetDirty && Role == ROLE_Authority)
        CloseSoundIndex, BurstHeight, GunYaw, GunRangeMeters, GunFlightSeconds, LeadSeconds;
}

// Modified from deprecated ROArtilleryShell class so server selects a random CloseSound & replicates the index no. to net clients so their timing is in sync
// Also omits selection of random distant sound as there's only 1 sound
simulated function PostBeginPlay()
{
    super.PostBeginPlay();

    if (Role == ROLE_Authority)
    {
        CloseSoundIndex = Rand(arraycount(CloseSound));
    }

    SpawnTime = Level.TimeSeconds;
    SetTimer(GetDefaultLeadSeconds(), false);
}

// Returns how long a shell without a gun waits before it falls: as long as its firing sound lasts.
static function float GetDefaultLeadSeconds()
{
    return default.DistantSoundSeconds * 0.95;
}

// Returns how long sound takes to travel a distance in metres.
static function float GetSoundSeconds(float Meters)
{
    return Meters / FMax(1.0, default.SoundMetersPerSecond);
}

// Returns how long the shell waits after it spawns before it starts its strike.
simulated function float GetLeadSeconds()
{
    if (LeadSeconds > 0.0)
    {
        return LeadSeconds;
    }

    return GetDefaultLeadSeconds();
}

// Sets where the shell's gun stands and how long the shell waits before it falls.
function SetGun(int NewGunYaw, float NewGunRangeMeters, float NewGunFlightSeconds, float NewLeadSeconds)
{
    GunYaw = NewGunYaw;
    GunRangeMeters = NewGunRangeMeters;
    GunFlightSeconds = NewGunFlightSeconds;
    LeadSeconds = NewLeadSeconds;
}

// Times the shell's wait from its gun's lead, which arrives with its replicated values, and lives
// long enough for it.
simulated function StartLead()
{
    local float Elapsed;

    if (LeadSeconds <= 0.0)
    {
        return;
    }

    Elapsed = Level.TimeSeconds - SpawnTime;
    SetTimer(FMax(0.01, LeadSeconds - Elapsed), false);
    LifeSpan = FMax(LifeSpan, default.LifeSpan + LeadSeconds - GetDefaultLeadSeconds() - Elapsed);
}

// Based on deprecated ROArtilleryShell class, but with functionality moved into called functions
simulated function Timer()
{
    // On 1st Timer call, set up the timing of the strike so the shell will land just as the close sound finishes playing
    if (!bAlreadyPlayedCloseSound && !bAlreadyDroppedProjectile)
    {
        SetUpStrike();
    }
    // Or if we've already played the CloseSound, now drop the projectile
    else if (bAlreadyPlayedCloseSound)
    {
        DropProjectile();
    }
    // Or if we've already dropped the projectile, now play the CloseSound
    else if (bAlreadyDroppedProjectile)
    {
        PlayCloseSound();
    }
}

// Modified from deprecated ROArtilleryShell class (renamed from SetupStrikeFX) so we no longer select a random CloseSound here
// That is crucial as now only the server selects a random CloseSound & replicates it to net clients as CloseSoundIndex, so their timing is in sync with the server
// And the server has to do that earlier so it replicates the index to net clients when this actor is replicated to them, so it now happens in PostBeginPlay()
// Also moved some functionality from Timer() here so we don't need to save DistanceToTarget as an instance variable
simulated function SetUpStrike()
{
    local Vector ImpactLocation;
    local float FlightTimeToTarget, CloseSoundDuration, NextTimerDuration, FlightDistance;

    // First trace along the trajectory to get the expected impact location
    if (GetStrikeLocation(ImpactLocation, FlightDistance))
    {
        // We need to time things so the shell lands just as the close sound finishes playing
        // So calculate how long the shell will be in flight to reach the impact location & get duration of selected close sound
        FlightTimeToTarget = FlightDistance / Speed;

        // A fuzed shell bursts above the ground.
        if (BurstHeight > 0.0)
        {
            bBurstsInAir = true;
            BurstAltitude = ImpactLocation.Z + BurstHeight;
        }
        CloseSoundDuration = CloseSoundSeconds[CloseSoundIndex];

        // So the timing depends on which is longer: the shell's flight time or the duration of the randomly selected close sound
        // If CloseSound is longer than flight time, play CloseSound now & set a timer to delay dropping the projectile (while part of CloseSound plays)
        if (CloseSoundDuration > FlightTimeToTarget)
        {
            PlayCloseSound();
            NextTimerDuration = CloseSoundDuration - FlightTimeToTarget;
        }
        // Or if flight time is longer than CloseSound, drop the projectile now & set a timer to delay playing CloseSound
        else
        {
            DropProjectile();
            NextTimerDuration = FlightTimeToTarget - CloseSoundDuration;
        }

        SetTimer(NextTimerDuration, false);
    }
    else
    {
        Log(
            "Artillery shell set up error - downward trace failed to hit anything so we have no impact location - destroying shell actor!!!"
            );
        Destroy();
    }
}

// Returns the way the shell falls, along its trajectory.
simulated function Vector GetFallDirection()
{
    return Normal(Vector(Rotation));
}

// Gets where the shell will hit, along its trajectory, and how far it flies before it lands, or
// bursts if it bursts in the air. Returns false if nothing is in its way.
simulated function bool GetStrikeLocation(out Vector ImpactLocation, out float FlightDistance)
{
    local Vector HitNormal, FallDirection;

    FallDirection = GetFallDirection();

    if (Trace(ImpactLocation, HitNormal, Location + (50000.0 * FallDirection), Location, true) == none)
    {
        return false;
    }

    FlightDistance = VSize(Location - ImpactLocation);

    if (BurstHeight > 0.0 && FallDirection.Z < 0.0)
    {
        FlightDistance = FMax(0.0, FlightDistance - (BurstHeight / -FallDirection.Z));
    }

    return true;
}

// Returns the time from the shell's spawn until it starts to fall, as SetUpStrike times it, for a
// flight of a distance to where it lands.
simulated function float GetDropSeconds(float FlightDistance)
{
    if (Speed <= 0.0)
    {
        return GetLeadSeconds();
    }

    return GetLeadSeconds() + FMax(0.0, CloseSoundSeconds[CloseSoundIndex] - (FlightDistance / Speed));
}

// Plays the firing sound for the local player, from the direction of its gun, when the sound of the
// gun firing would reach them, unless a gun firing with it has already played it. A shell without a
// gun plays it now, from back along its trajectory, or where it is if it comes straight down.
simulated function PlayFireSound()
{
    local PlayerController PC;
    local DHArtilleryOverheadWhiz FireSound;
    local Vector GunDirection, SoundLocation, ImpactLocation;
    local float Delay, FlightDistance, ImpactSeconds;

    if (Level.NetMode == NM_DedicatedServer || DistantSound == none)
    {
        return;
    }

    PC = Level.GetLocalPlayerController();
    GunDirection = -GetFallDirection();
    GunDirection.Z = 0.0;
    SoundLocation = Location;

    if (PC != none && PC.ViewTarget != none)
    {
        if (LeadSeconds > 0.0)
        {
            GunDirection = Location
                + (Vector(rot(0, 1, 0) * GunYaw) * Class'DHUnits'.static.MetersToUnreal(GunRangeMeters))
                - PC.ViewTarget.Location;
            GunDirection.Z = 0.0;

            // The gun fired its time of flight before the shell lands, and its sound takes the
            // rest of the way from the sound's place to the listener.
            ImpactSeconds = GetLeadSeconds();

            if (GetStrikeLocation(ImpactLocation, FlightDistance) && Speed > 0.0)
            {
                ImpactSeconds = GetDropSeconds(FlightDistance) + (FlightDistance / Speed);
            }

            Delay = ImpactSeconds
                - (Level.TimeSeconds - SpawnTime)
                - GunFlightSeconds
                + GetSoundSeconds(
                    FMax(0.0, Class'DHUnits'.static.UnrealToMeters(VSize(GunDirection)) - FireSoundMeters)
                    );
        }

        if (VSize(GunDirection) > 0.01)
        {
            SoundLocation = PC.ViewTarget.Location
                + (Normal(GunDirection) * Class'DHUnits'.static.MetersToUnreal(FireSoundMeters));
        }
    }

    Delay = FMax(0.0, Delay);

    if (!ClaimFireSound(Level.TimeSeconds + Delay, Rotator(GunDirection).Yaw))
    {
        return;
    }

    FireSound = Spawn(Class'DHArtilleryOverheadWhiz',,, SoundLocation);

    if (FireSound != none)
    {
        FireSound.WhizSound = DistantSound;
        FireSound.WhizRadius = 50000.0;
        FireSound.LifeSpan = Delay + DistantSoundSeconds + 1.0;
        FireSound.PlayAfter(Delay);
    }
}

// Claims a firing sound that plays at a time, from a yaw. Returns false if another plays from about
// the same direction at about the same time.
simulated function bool ClaimFireSound(float PlayTime, int Yaw)
{
    local int i, Oldest, YawDifference;
    local float Time, OldestTime;

    OldestTime = 1000000.0;

    for (i = 0; i < arraycount(FireSoundTimes); ++i)
    {
        Time = Class'DHArtilleryShell'.default.FireSoundTimes[i];

        // A new map starts its clock again, so a time from the last one is left to be replaced.
        if (Time > Level.TimeSeconds + 300.0)
        {
            Time = -1.0;
        }
        else
        {
            YawDifference = Abs(((Yaw - Class'DHArtilleryShell'.default.FireSoundYaws[i]) & 65535) - 32768);

            if (Abs(PlayTime - Time) < FireSoundInterval && 32768 - YawDifference < FireSoundDegrees * 65536.0 / 360.0)
            {
                return false;
            }
        }

        if (Time < OldestTime)
        {
            Oldest = i;
            OldestTime = Time;
        }
    }

    Class'DHArtilleryShell'.default.FireSoundTimes[Oldest] = PlayTime;
    Class'DHArtilleryShell'.default.FireSoundYaws[Oldest] = Yaw;

    return true;
}

// Plays the shell passing overhead for the local player, if its flight passed close to them before
// it appeared, timed to when it would have passed.
simulated function PlayOverheadPass()
{
    local PlayerController PC;
    local DHArtilleryOverheadWhiz Whiz;
    local Vector FallDirection, ImpactLocation, PassLocation;
    local float FlightDistance, DropSeconds, BackDistance;

    if (Level.NetMode == NM_DedicatedServer || OverheadSound == none || Speed <= 0.0)
    {
        return;
    }

    PC = Level.GetLocalPlayerController();

    if (PC == none || PC.ViewTarget == none || !GetStrikeLocation(ImpactLocation, FlightDistance))
    {
        return;
    }

    DropSeconds = GetDropSeconds(FlightDistance);

    // The point on its trajectory before here that passes closest to the player.
    FallDirection = GetFallDirection();
    BackDistance = (Location - PC.ViewTarget.Location) dot FallDirection;

    if (BackDistance <= 0.0
        || BackDistance > FMin(Class'DHUnits'.static.MetersToUnreal(MaxOverheadMeters), DropSeconds * Speed))
    {
        return;
    }

    PassLocation = Location - (FallDirection * BackDistance);

    if (VSize(PassLocation - PC.ViewTarget.Location) > Class'DHUnits'.static.MetersToUnreal(OverheadRadiusMeters))
    {
        return;
    }

    Whiz = Spawn(Class'DHArtilleryOverheadWhiz',,, PassLocation);

    if (Whiz != none)
    {
        Whiz.WhizSound = OverheadSound;
        Whiz.WhizRadius = Class'DHUnits'.static.MetersToUnreal(OverheadRadiusMeters);
        Whiz.PlayAfter(DropSeconds - (BackDistance / Speed));
    }
}

// New function to make the projectile visible & start it falling
simulated function DropProjectile()
{
    if (Level.NetMode != NM_DedicatedServer)
    {
        SetDrawType(DT_StaticMesh);
    }

    Velocity = GetFallDirection() * Speed;
    bAlreadyDroppedProjectile = true;
}

// A shell that bursts in the air does so once it falls to its burst height. On its first tick, when
// its replicated values have arrived, it times its wait, and plays its firing sound and its pass
// overhead.
simulated function Tick(float DeltaTime)
{
    super.Tick(DeltaTime);

    if (!bHasCheckedOverhead)
    {
        bHasCheckedOverhead = true;
        StartLead();
        PlayFireSound();
        PlayOverheadPass();
    }

    if (bBurstsInAir && bAlreadyDroppedProjectile && Location.Z <= BurstAltitude)
    {
        bIsAirburst = true;
        Explode(Location, vect(0.0, 0.0, 1.0));
    }
}

// Based on DoTraceFX() function from deprecated ROArtilleryShell, but also deprecating use of spawned SoundActor (& FinalHitLocation) to play close sound
// Think the problem was close sound was playing with bNoOverride option, which was often stopping the slightly overlapping explosion sound from playing
simulated function PlayCloseSound()
{
    PlaySound(CloseSound[CloseSoundIndex],, 10.0,, 5248.0);
    bAlreadyPlayedCloseSound = true;
}

// Modified to handle new collision mesh actor - if we hit a CM we switch hit actor to CM's owner & proceed as if we'd hit that actor
// Also re-factored generally to optimise, but original functionality unchanged
simulated singular function Touch(Actor Other)
{
    local Vector HitLocation, HitNormal;

    if (Other == none || (!Other.bProjTarget && !Other.bBlockActors))
    {
        return;
    }

    // We use TraceThisActor do a simple line check against the actor we've hit, to get an accurate HitLocation to pass to ProcessTouch()
    // It's more accurate than using our current location as projectile has often travelled further by the time this event gets called
    // But if that trace returns true then it somehow didn't hit the actor, so we fall back to using our current location as the HitLocation
    // Also skip trace & use our location if velocity is zero (touching actor when projectile spawns) or hit a Mover actor (legacy, don't know why)
    if (Velocity == vect(0.0, 0.0, 0.0)
        || Other.IsA('Mover')
        || Other.TraceThisActor(HitLocation, HitNormal, Location, Location - (2.0 * Velocity), GetCollisionExtent()))
    {
        HitLocation = Location;
    }

    // Special handling for hit on a collision mesh actor - switch hit actor to CM's owner & proceed as if we'd hit that actor
    if (Other.IsA('DHCollisionMeshActor'))
    {
        if (DHCollisionMeshActor(Other).bWontStopShell)
        {
            return; // exit, doing nothing, if col mesh actor is set not to stop a shell
        }

        Other = Other.Owner;
    }

    // Now call ProcessTouch(), which is the where the class-specific Touch functionality gets handled
    // Record LastTouched to make sure that if HurtRadius() gets called to give blast damage, it will always 'find' the hit actor
    LastTouched = Other;
    ProcessTouch(Other, HitLocation);
    LastTouched = none;

    // On a net client call ClientSideTouch() if we hit a pawn with an authority role on the client (in practice this can only be a ragdoll corpse)
    // TODO: probably remove this & empty out ClientSideTouch() as ProcessTouch() will get called clientside anyway & is much more class-specific & sophisticated
    if (Role < ROLE_Authority && Other.Role == ROLE_Authority && Pawn(Other) != none && Velocity != vect(0.0, 0.0, 0.0))
    {
        ClientSideTouch(Other, HitLocation);
    }
}

// Modified from deprecated ROArtilleryShell class to remove check that hit actor is not our Instigator
// That is irrelevant as Instigator is the pawn of player who called the arty & if we hit him then we should explode same as anything else
simulated function ProcessTouch(Actor Other, Vector HitLocation)
{
    Explode(HitLocation, -Normal(Velocity));
}

// From deprecated ROArtilleryShell class, but calling Explode() directly instead of calling Landed(), which just calls Explode() anyway
simulated function HitWall(Vector HitNormal, Actor Wall)
{
    Explode(Location, HitNormal);
}

// From deprecated ROArtilleryShell class
simulated function Landed(Vector HitNormal)
{
    Explode(Location, HitNormal);
}

// Modified to to call SpawnExplosionEffects() from a single, logical place, but with explosion radius damage moved to BlowUp()
simulated function Explode(Vector HitLocation, Vector HitNormal)
{
    BlowUp(HitLocation);
    SpawnExplosionEffects(Location, HitNormal);
    Destroy();
}

// Containing explosion radius damage from deprecated ROArtilleryShell class (moved here from Explode)
function BlowUp(Vector HitLocation)
{
    if (Role == ROLE_Authority)
    {
        DelayedHurtRadius(Damage, DamageRadius, MyDamageType, MomentumTransfer, HitLocation);
    }
}

// From deprecated ROArtilleryShell class (renamed from SpawnEffects), with functionality to toss ragdolls moved here from Destroyed()
simulated function SpawnExplosionEffects(Vector HitLocation, Vector HitNormal)
{
    local ROPawn Victims;
    local Emitter HitEmitter;
    local ESurfaceTypes ST;
    local Material HitMaterial;
    local bool bIsLowDetail;
    local Vector TraceHitLocation, TraceHitNormal, Direction, Start;
    local float DamageScale, Distance;

    if (Level.NetMode == NM_DedicatedServer)
    {
        return;
    }

    PlaySound(ExplosionSound[Rand(4)],, 6.0 * TransientSoundVolume,, 25000.0);

    DoShakeEffect();

    SpawnFlash(HitLocation + (16.0 * HitNormal));
    SpawnFragmentWhizzes(HitLocation);

    bIsLowDetail = Level.bDropDetail || Level.DetailMode == DM_Low;

    // An airburst leaves no crater or thrown dirt.
    if (bIsAirburst)
    {
        HitEmitter = Spawn(AirburstEffectClass,,, HitLocation, Rotator(vect(0.0, 0.0, 1.0)));
        ScaleEmitter(HitEmitter, EffectScale * AirburstEffectScale, 1.0);

        if (!bIsLowDetail)
        {
            if (AirburstFragmentsClass != none)
            {
                ScaleEmitter(Spawn(AirburstFragmentsClass,,, HitLocation), EffectScale, 1.0);
            }

            SpawnAirburstDust(HitLocation);
        }
    }
    else if (EffectIsRelevant(HitLocation, false))
    {
        Trace(TraceHitLocation, TraceHitNormal, Location + (16.0 * Vector(Rotation)), Location, false,, HitMaterial);

        if (HitMaterial != none)
        {
            ST = ESurfaceTypes(HitMaterial.SurfaceType);
        }
        else
        {
            ST = EST_Default;
        }

        if (!bIsLowDetail && HitEffectClass != none)
        {
            SpawnSurfaceEffect(ST, HitLocation, HitNormal);
        }
        else
        {
            Spawn(Class'RORocketExplosion',,, HitLocation + (16.0 * HitNormal), Rotator(HitNormal));

            if (ST == EST_Snow || ST == EST_Ice)
            {
                HitEmitter = Spawn(ShellHitSnowEffectLowClass,,, HitLocation, Rotator(HitNormal));
            }
            else
            {
                HitEmitter = Spawn(ShellHitDirtEffectLowClass,,, HitLocation, Rotator(HitNormal));
            }

            ScaleEmitter(HitEmitter, EffectScale, 1.0);
        }

        if (ST == EST_Snow || ST == EST_Ice)
        {
            Spawn(ExplosionDecalSnow, self,, HitLocation, Rotator(-HitNormal));
        }
        else if (ST != EST_Water)
        {
            Spawn(ExplosionDecal, self,, HitLocation, Rotator(-HitNormal));
        }
    }

    // Move karma ragdolls around when this explodes
    Start = Location + vect(0.0, 0.0, 32.0);

    foreach VisibleCollidingActors(Class'ROPawn', Victims, DamageRadius, Start)
    {
        if (Victims != self && Victims.Physics == PHYS_KarmaRagDoll)
        {
            Direction = Victims.Location - Start;
            Distance = FMax(1.0, VSize(Direction));
            Direction = Direction / Distance;
            DamageScale = 1.0 - FMax(0.0, (Distance - Victims.CollisionRadius) / DamageRadius);
            Victims.DeadExplosionKarma(MyDamageType, DamageScale * MomentumTransfer * Direction, DamageScale);
        }
    }
}

// Spawns the burst emitter for the surface that was hit, scaled up to the shell.
simulated function SpawnSurfaceEffect(ESurfaceTypes ST, Vector HitLocation, Vector HitNormal)
{
    local Emitter HitEmitter;

    HitEmitter = Spawn(HitEffectClass.static.GetHitEmitterClass(ST),,, HitLocation, Rotator(HitNormal));

    if (HitEmitter != none)
    {
        // The shell brings its own flash, sized to the shell.
        HitEmitter.bDynamicLight = false;
        ScaleEmitter(HitEmitter, EffectScale * HitEffectScale, 1.0);
    }
}

// Raises dust from the ground below an airburst, fainter the higher it burst.
simulated function SpawnAirburstDust(Vector HitLocation)
{
    local DHArtilleryAirburstDust Dust;
    local Vector GroundLocation, GroundNormal;
    local Material GroundMaterial;
    local ESurfaceTypes ST;

    if (AirburstDustClass == none || AirburstDustMaxHeight <= 0.0)
    {
        return;
    }

    if (Trace(
        GroundLocation, GroundNormal, HitLocation - vect(0.0, 0.0, 1.0) * AirburstDustMaxHeight, HitLocation, false,,
        GroundMaterial
        )
        == none)
    {
        return;
    }

    if (GroundMaterial != none)
    {
        ST = ESurfaceTypes(GroundMaterial.SurfaceType);
    }

    if (ST == EST_Water)
    {
        return;
    }

    Dust = Spawn(AirburstDustClass,,, GroundLocation, Rotator(vect(0.0, 0.0, 1.0)));

    if (Dust != none)
    {
        ScaleEmitter(Dust, EffectScale, 1.0);
        Dust.SetStrength(
            1.0 - (VSize(HitLocation - GroundLocation) / AirburstDustMaxHeight),
            ST == EST_Snow || ST == EST_Ice
            );
    }
}

// Plays fragments whizzing past the local player, if they're on foot, in range and in sight of the burst.
// The closer they are, the more fragments they hear.
simulated function SpawnFragmentWhizzes(Vector HitLocation)
{
    local PlayerController PC;
    local DHFragmentWhiz Whiz;
    local Vector HeadLocation, Direction;
    local float Distance, Radius;
    local int Count, i;

    if (FragmentWhizClass == none)
    {
        return;
    }

    PC = Level.GetLocalPlayerController();

    if (PC == none || DHPawn(PC.Pawn) == none)
    {
        return;
    }

    HeadLocation = PC.Pawn.Location + PC.Pawn.EyePosition();
    Distance = VSize(HeadLocation - HitLocation);
    Radius = DamageRadius * FragmentWhizRadiusScale;

    if (Distance > Radius || !FastTrace(HeadLocation, HitLocation))
    {
        return;
    }

    Direction = Normal(HeadLocation - HitLocation);
    Count = Max(1, Round(MaxFragmentWhizzes * (1.0 - (Distance / Radius))));

    for (i = 0; i < Count; ++i)
    {
        // Each fragment passes close by, on its way out from the burst.
        Whiz = Spawn(
            FragmentWhizClass,,,
            HeadLocation + (Direction * RandRange(-100.0, 100.0)) + (VRand() * RandRange(50.0, 150.0))
            );

        if (Whiz != none)
        {
            Whiz.PlayAfter(FRand() * 0.3);
        }
    }
}

// Lights up the surroundings for a moment, sized to the shell.
simulated function SpawnFlash(Vector FlashLocation)
{
    local Actor Flash;

    if (FlashEffectClass == none)
    {
        return;
    }

    Flash = Spawn(FlashEffectClass,,, FlashLocation);

    if (Flash != none)
    {
        Flash.LightRadius = FMin(255.0, Flash.default.LightRadius * EffectScale);
    }
}

// Scales a spawned emitter before its first particles appear. Sizes and starting spread scale by
// SizeScale, and speeds and lifetimes by its square root, so the effect keeps its shape under the
// same gravity. DurationScale lengthens particle lifetimes further, for longer-lasting smoke.
static function ScaleEmitter(Emitter E, float SizeScale, float DurationScale)
{
    local int i;
    local float MotionScale;

    if (E == none)
    {
        return;
    }

    MotionScale = Sqrt(SizeScale);

    for (i = 0; i < E.Emitters.Length; ++i)
    {
        if (E.Emitters[i] == none)
        {
            continue;
        }

        ScaleRangeVector(E.Emitters[i].StartSizeRange, SizeScale);
        ScaleRangeVector(E.Emitters[i].StartLocationRange, SizeScale);
        ScaleRangeVector(E.Emitters[i].StartVelocityRange, MotionScale);
        E.Emitters[i].SphereRadiusRange.Min *= SizeScale;
        E.Emitters[i].SphereRadiusRange.Max *= SizeScale;
        E.Emitters[i].LifetimeRange.Min *= MotionScale * DurationScale;
        E.Emitters[i].LifetimeRange.Max *= MotionScale * DurationScale;
    }

    if (E.LifeSpan > 0.0)
    {
        E.LifeSpan *= MotionScale * DurationScale;
    }
}

// Scales both ends of each axis of a range vector.
static function ScaleRangeVector(out RangeVector R, float Scale)
{
    R.X.Min *= Scale;
    R.X.Max *= Scale;
    R.Y.Min *= Scale;
    R.Y.Max *= Scale;
    R.Z.Min *= Scale;
    R.Z.Max *= Scale;
}

// Modified to handle new collision mesh actor - if we hit a col mesh, we switch hit actor to col mesh's owner & proceed as if we'd hit that actor
// Also to call CheckVehicleOccupantsRadiusDamage() instead of DriverRadiusDamage() on a hit vehicle, to properly handle blast damage to any exposed vehicle occupants
// And to fix problem affecting many vehicles with hull mesh modelled with origin on the ground, where even a slight ground bump could block all blast damage
// Also to update Instigator, so HurtRadius attributes damage to the player's current pawn
function HurtRadius(
    float DamageAmount,
    float DamageRadius,
    class<DamageType> DamageType,
    float Momentum,
    Vector HitLocation
    )
{
    local Actor Victim, TraceActor;
    local DHVehicle V;
    local DHConstruction C;
    local ROPawn P;
    local array<ROPawn> CheckedROPawns;
    local bool bAlreadyChecked;
    local Vector VictimLocation, Direction, TraceHitLocation, TraceHitNormal;
    local float DamageScale, Distance, DamageExposure, SearchRadius;
    local int i;

    // Make sure nothing else runs HurtRadius() while we are in the middle of the function
    if (bHurtEntry)
    {
        return;
    }

    bHurtEntry = true;

    UpdateInstigator();

    // Find all colliding actors within blast radius, which the blast should damage
    // No longer use VisibleCollidingActors as much slower (FastTrace on every actor found), but we can filter actors & then we do our own, more accurate trace anyway
    // An airburst reaches people further from it, since only part of its height counts.
    SearchRadius = DamageRadius;

    if (bIsAirburst)
    {
        SearchRadius = Sqrt(Square(DamageRadius) + ((1.0 - Square(AirburstHeightScale)) * Square(BurstHeight + 200.0)));
    }

    foreach CollidingActors(Class'Actor', Victim, SearchRadius, HitLocation)
    {
        if (!Victim.bBlockActors)
        {
            continue;
        }

        // If hit a collision mesh actor, switch to its owner
        if (Victim.IsA('DHCollisionMeshActor'))
        {
            if (DHCollisionMeshActor(Victim).bWontStopBlastDamage)
            {
                continue; // ignore col mesh actor if it is set not to stop blast damage
            }

            Victim = Victim.Owner;
        }

        // Don't damage this projectile, an actor already damaged by projectile impact (HurtWall), cannon actors, non-authority actors, or fluids
        // We skip damage on cannons because the blast will hit the vehicle base so we don't want to double up on damage to the same vehicle
        if (Victim == none
            || Victim == self
            || Victim == HurtWall
            || Victim.IsA('DHVehicleCannon')
            || Victim.Role < ROLE_Authority
            || Victim.IsA('FluidSurfaceInfo'))
        {
            continue;
        }

        // Before tracing the victim, we must adjust its location for certain types of actors
        // Tracing to origin can be unreliable as it's usually located at the bottom and can sink under the terrain, blocking the blast damage
        C = DHConstruction(Victim);

        if (C != none)
        {
            VictimLocation = C.GetExplosiveDamageTraceLocation();
        }
        else
        {
            VictimLocation = Victim.Location;

            V = DHVehicle(Victim);

            if (V != none && V.Cannon != none && V.Cannon.AttachmentBone != '')
            {
                // Raise the trace location to the cannon bone height
                VictimLocation.Z = V.GetBoneCoords(V.Cannon.AttachmentBone).Origin.Z;
            }
        }

        // Trace from explosion point to the actor to check whether anything is in the way that could shield it from the blast
        TraceActor = Trace(TraceHitLocation, TraceHitNormal, VictimLocation, HitLocation);

        if (DHCollisionMeshActor(TraceActor) != none)
        {
            if (DHCollisionMeshActor(TraceActor).bWontStopBlastDamage)
            {
                continue;
            }

            TraceActor = TraceActor.Owner; // as normal, if hit a collision mesh actor then switch to its owner
        }

        // Ignore the actor if the blast is blocked by world geometry, a vehicle, or a turret (but don't let a turret block damage to its own vehicle)
        if (TraceActor != none
            && TraceActor != Victim
            && (TraceActor.bWorldGeometry
                || TraceActor.IsA('ROVehicle')
                || (TraceActor.IsA('DHVehicleCannon') && Victim != TraceActor.Base)))
        {
            continue;
        }

        // Check for hit on player pawn
        P = ROPawn(Victim);

        if (P != none)
        {
            // If we hit a player pawn, make sure we haven't already registered the hit & add pawn to array of already hit/checked pawns
            for (i = 0; i < CheckedROPawns.Length; ++i)
            {
                if (P == CheckedROPawns[i])
                {
                    bAlreadyChecked = true;
                    break;
                }
            }

            if (bAlreadyChecked)
            {
                bAlreadyChecked = false;
                continue;
            }

            CheckedROPawns[CheckedROPawns.Length] = P;

            // If player is partially shielded from the blast, calculate damage reduction scale
            DamageExposure = P.GetExposureTo(HitLocation + 15.0 * -Normal(PhysicsVolume.Gravity));

            if (DamageExposure <= 0.0)
            {
                continue;
            }
        }

        // Calculate damage based on distance from explosion
        Direction = VictimLocation - HitLocation;
        Distance = FMax(1.0, VSize(Direction));
        Direction = Direction / Distance;

        if (P != none)
        {
            Distance = GetDistanceToPerson(VictimLocation - HitLocation);
        }

        DamageScale = 1.0 - FMax(0.0, (Distance - Victim.CollisionRadius) / DamageRadius);

        if (DamageScale <= 0.0)
        {
            continue;
        }

        if (P != none)
        {
            DamageScale *= DamageExposure;
        }

        // Record player responsible for damage caused, & if we're damaging LastTouched actor, reset that to avoid damaging it again at end of function
        if (Instigator == none || Instigator.Controller == none)
        {
            Victim.SetDelayedDamageInstigatorController(InstigatorController);
        }

        if (Victim == LastTouched)
        {
            LastTouched = none;
        }

        // Damage the actor hit by the blast - if it's a vehicle, check for damage to any exposed occupants
        Victim.TakeDamage(
            DamageScale * DamageAmount, Instigator,
            VictimLocation - 0.5 * (Victim.CollisionHeight + Victim.CollisionRadius) * Direction,
            DamageScale * Momentum * Direction, DamageType
            );

        if (ROVehicle(Victim) != none && ROVehicle(Victim).Health > 0)
        {
            CheckVehicleOccupantsRadiusDamage(
                ROVehicle(Victim), DamageAmount, DamageRadius, DamageType, Momentum, HitLocation
                );
        }
    }

    // Same (or very similar) process for the last actor this projectile hit (Touched), but only happens if actor wasn't found by the check for CollidingActors
    if (LastTouched != none
        && LastTouched != self
        && LastTouched.Role == ROLE_Authority
        && !LastTouched.IsA('FluidSurfaceInfo'))
    {
        Direction = LastTouched.Location - HitLocation;
        Distance = FMax(1.0, VSize(Direction));
        Direction = Direction / Distance;
        DamageScale = FMax(
            LastTouched.CollisionRadius / (LastTouched.CollisionRadius + LastTouched.CollisionHeight),
            1.0 - FMax(0.0, (Distance - LastTouched.CollisionRadius) / DamageRadius)
            );

        if (Instigator == none || Instigator.Controller == none)
        {
            LastTouched.SetDelayedDamageInstigatorController(InstigatorController);
        }

        LastTouched.TakeDamage(
            DamageScale * DamageAmount, Instigator,
            LastTouched.Location - 0.5 * (LastTouched.CollisionHeight + LastTouched.CollisionRadius) * Direction,
            DamageScale * Momentum * Direction, DamageType
            );

        if (ROVehicle(LastTouched) != none && ROVehicle(LastTouched).Health > 0)
        {
            CheckVehicleOccupantsRadiusDamage(
                ROVehicle(LastTouched), DamageAmount, DamageRadius, DamageType, Momentum, HitLocation
                );
        }

        LastTouched = none;
    }

    bHurtEntry = false;
}

// New function to check for possible blast damage to all vehicle occupants that don't have collision of their own & so won't be 'caught' by HurtRadius()
function CheckVehicleOccupantsRadiusDamage(
    ROVehicle V,
    float DamageAmount,
    float DamageRadius,
    class<DamageType> DamageType,
    float Momentum,
    Vector HitLocation
    )
{
    local ROVehicleWeaponPawn WP;
    local int i;

    if (V.Driver != none
        && V.DriverPositions[V.DriverPositionIndex].bExposed
        && !V.Driver.bCollideActors
        && !V.bRemoteControlled)
    {
        VehicleOccupantRadiusDamage(V.Driver, DamageAmount, DamageRadius, DamageType, Momentum, HitLocation);
    }

    for (i = 0; i < V.WeaponPawns.Length; ++i)
    {
        WP = ROVehicleWeaponPawn(V.WeaponPawns[i]);

        if (WP != none
            && WP.Driver != none
            && ((WP.bMultiPosition && WP.DriverPositions[WP.DriverPositionIndex].bExposed)
                || WP.bSinglePositionExposed)
            && !WP.bCollideActors
            && !WP.bRemoteControlled)
        {
            VehicleOccupantRadiusDamage(WP.Driver, DamageAmount, DamageRadius, DamageType, Momentum, HitLocation);
        }
    }
}

// Returns how far the blast is from a person, given the offset from the blast to them. Only part of
// an airburst's height above them counts, as its fragments are thrown down over a wide area.
function float GetDistanceToPerson(Vector Offset)
{
    if (bIsAirburst && Offset.Z < 0.0)
    {
        Offset.Z *= AirburstHeightScale;
    }

    return FMax(1.0, VSize(Offset));
}

// New function to handle blast damage to vehicle occupants
function VehicleOccupantRadiusDamage(
    Pawn P,
    float DamageAmount,
    float DamageRadius,
    class<DamageType> DamageType,
    float Momentum,
    Vector HitLocation
    )
{
    local Actor TraceHitActor;
    local Coords HeadBoneCoords;
    local Vector HeadLocation, TraceHitLocation, TraceHitNormal, Direction;
    local float Distance, DamageScale;

    if (P != none)
    {
        HeadBoneCoords = P.GetBoneCoords(P.HeadBone);
        HeadLocation = HeadBoneCoords.Origin
            + ((P.HeadHeight + (0.5 * P.HeadRadius)) * P.HeadScale * HeadBoneCoords.XAxis);

        // Trace from the explosion to the top of player pawn's head & if there's a blocking actor in between (probably the vehicle), exit without damaging pawn
        foreach TraceActors(Class'Actor', TraceHitActor, TraceHitLocation, TraceHitNormal, HeadLocation, HitLocation)
        {
            if (TraceHitActor.bBlockActors)
            {
                return;
            }
        }

        // Calculate damage based on distance from explosion
        Direction = P.Location - HitLocation;
        Distance = FMax(1.0, VSize(Direction));
        Direction = Direction / Distance;
        Distance = GetDistanceToPerson(P.Location - HitLocation);
        DamageScale = 1.0 - FMax(0.0, (Distance - P.CollisionRadius) / DamageRadius);

        // Damage the vehicle occupant
        if (DamageScale > 0.0)
        {
            P.SetDelayedDamageInstigatorController(InstigatorController);

            P.TakeDamage(
                DamageScale * DamageAmount, InstigatorController.Pawn,
                P.Location - (0.5 * (P.CollisionHeight + P.CollisionRadius)) * Direction,
                DamageScale * Momentum * Direction, DamageType
                );
        }
    }
}

// From deprecated ROArtilleryShell class (slightly re-factored to optimise & make clearer)
simulated function DoShakeEffect()
{
    local PlayerController PC;
    local float Distance, MaxShakeDistance, Scale, BlastShielding;

    PC = Level.GetLocalPlayerController();

    if (PC != none && PC.ViewTarget != none)
    {
        Distance = VSize(Location - PC.ViewTarget.Location);
        MaxShakeDistance = DamageRadius * 3.0;

        if (Distance < MaxShakeDistance)
        {
            // Screen shake
            Scale = (MaxShakeDistance - Distance) / MaxShakeDistance * BlurEffectScalar;
            PC.ShakeView(
                ShakeRotMag * Scale, ShakeRotRate, ShakeRotTime, ShakeOffsetMag * Scale, ShakeOffsetRate,
                ShakeOffsetTime
                );

            // Screen blur (reduce scale if player is not fully exposed to the blast)
            if (ROPawn(PC.Pawn) != none && PC.IsA('ROPlayer'))
            {
                BlastShielding = 1.0 - ROPawn(PC.Pawn).GetExposureTo(Location - (50.0 * Normal(PhysicsVolume.Gravity)));
                Scale -= 0.35 * BlastShielding * Scale;
                ROPlayer(PC).AddBlur(BlurTime * Scale, FMin(1.0, Scale));
            }
        }
    }
}

// Colin: Overridden to just return true. The super function is a pointless
// micro-optimization that may have made sense in 2008 when graphics hardware
// wasn't as good, but certainly doesn't make sense now. This is an effect
// that's the size of a building & it's not instantaneous; I don't care how far
// away it is or if you're not looking at it right this instant -- it's relevant.
simulated function bool EffectIsRelevant(Vector SpawnLocation, bool bForceDedicated)
{
    return true;
}

// New function to set InstigatorController as the arty officer who called the strike, passed to us by our artillery spawner actor
// Need to set this as don't natively get an Instigator pawn reference as other projectiles do, so PostBeginPlay() fails to get an InstigatorController
// Note we could get Instigator natively by setting the arty spawner's Instigator, which would automatically set Instigator for every shell it spawned
// But Instigator reference would be unreliable due to delay between calling arty & shells being spawned, as player may have died or moved into a vehicle pawn
// Also, this method differs from deprecated ROArtilleryShell, which made the InstigatorController the owner of each shell & used that to get the reference
// Old method meant shell was always net relevant to player who called arty as he was its owner & its Instigator (either makes shell always relevant)
// New method avoids that, so if player re-spawns or otherwise moves well away from arty strike, server can decide whether shells are relevant & should be replicated
// Although we have to avoid setting Instigator here, it does get set in the only place it's needed, which is HurtRadius(), that calls UpdateInstigator()
// But that only happens when the shell explodes is about to be destroyed, meaning it's too late to suddenly make shell replicate to Instigator
function SetInstigatorController(Controller ArtyOfficer)
{
    if (ArtyOfficer != none)
    {
        InstigatorController = ArtyOfficer;
    }
    else
    {
        Log(
            "Artillery shell error: couldn't set InstigatorController (received ArtyOfficer controller ="
                @ ArtyOfficer $ ")"
            );
        Destroy();
    }
}

// New function updating Instigator reference to ensure damage is attributed to correct player, as may have switched to different pawn since calling arty, e.g. entered vehicle or died
simulated function UpdateInstigator()
{
    if (InstigatorController != none && InstigatorController.Pawn != none)
    {
        Instigator = InstigatorController.Pawn;
    }
}

defaultproperties
{
    bAlwaysRelevant=true // always relevant to every net client, so they hear the sounds, etc

    Damage=500
    DamageRadius=1000.0
    MyDamageType=Class'DHArtillery105DamageType'
    MomentumTransfer=75000.0

    DrawType=DT_None // was DT_StaticMesh in RO, but was then set to DT_None in PostBeginPlay - now we simply start with None & switch to SM when we drop the projectile
    StaticMesh=StaticMesh'WeaponPickupSM.122mm_shell' // was a panzerfaust warhead in RO, although never visible - now a large shell
    CullDistance=50000.0
    AmbientGlow=100

    Speed=8000.0
    MaxSpeed=8000.0
    LifeSpan=12.0    // was 1500 seconds but way too long & no reason for that

    DistantSound=Sound'Artillery.fire_distant'
    DistantSoundSeconds=5.87
    CloseSoundSeconds(0)=1.46
    CloseSoundSeconds(1)=1.14
    CloseSoundSeconds(2)=2.22
    FireSoundMeters=400.0
    FireSoundInterval=0.35
    FireSoundDegrees=2.0
    SoundMetersPerSecond=343.0
    CloseSound(0)=Sound'Artillery.zoom_in01'
    OverheadSound=Sound'Artillery.zoom_in01' // TODO: a sound of a shell passing overhead.
    OverheadRadiusMeters=300.0
    MaxOverheadMeters=1500.0
    CloseSound(1)=Sound'Artillery.zoom_in02'
    CloseSound(2)=Sound'Artillery.zoom_in03'
    ExplosionSound(0)=Sound'Artillery.explo01'
    ExplosionSound(1)=Sound'Artillery.explo02'
    ExplosionSound(2)=Sound'Artillery.explo03'
    ExplosionSound(3)=Sound'Artillery.explo04'
    TransientSoundVolume=1.0

    HitEffectClass=Class'DHMortarHitEffect81mm'
    HitEffectScale=1.4
    ShellHitDirtEffectLowClass=Class'ROArtilleryDirtEmitter_simple'
    ShellHitSnowEffectLowClass=Class'ROArtillerySnowEmitter_simple'
    EffectScale=1.0
    AirburstEffectClass=Class'GrenadeExplosion_midair'
    AirburstEffectScale=3.0
    AirburstFragmentsClass=Class'DHArtilleryAirburstFragments'
    AirburstDustClass=Class'DHArtilleryAirburstDust'
    AirburstDustMaxHeight=1500.0
    FlashEffectClass=Class'DHArtilleryFlashEffect'
    FragmentWhizClass=Class'DHFragmentWhiz'
    FragmentWhizRadiusScale=2.5
    MaxFragmentWhizzes=4
    AirburstHeightScale=0.25
    NormalRoundsPerMinute=3.0
    IntenseRoundsPerMinute=5.0
    MaxSweepCount=3
    BurstWidthMeters=37.0
    ExplosionDecal=Class'ArtilleryMarkDirt'
    ExplosionDecalSnow=Class'ArtilleryMarkSnow'

    ShakeRotMag=(X=0.0,Y=0.0,Z=200.0)
    ShakeRotRate=(X=0.0,Y=0.0,Z=2500.0)
    ShakeRotTime=3.0
    ShakeOffsetMag=(X=0.0,Y=0.0,Z=10.0)
    ShakeOffsetRate=(X=0.0,Y=0.0,Z=200.0)
    ShakeOffsetTime=5.0
    BlurTime=6.0
    BlurEffectScalar=2.1

    ForceType=FT_Constant
    ForceScale=5.0
    ForceRadius=60.0
}
