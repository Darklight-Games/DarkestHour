//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHProjectileFire extends DHWeaponFire;

// Projectile spawning & pre-launch trace
var int ProjPerFire; // how many projectiles are spawned each fire (normally 1)
var Vector ProjSpawnOffset; // positional offset to spawn projectile
var Vector FAProjSpawnOffset; // positional offset to spawn projectile for free-aim mode
var int AddedYaw; // additional yaw to add to firing calculations (added as the scoped enfield seemed to fire to the left)
var int AddedPitch; // additional pitch to add to firing calculations (primarily used for rocket launchers)
var bool bUsePreLaunchTrace; // use pre-projectile spawn trace to see if we hit anything close before launching projectile (saves CPU and net usage)
var float PreLaunchTraceDistance; // length of a pre-launch trace, in Unreal units (calculated automatically, based on bullet's maximum speed)
var float PreLaunchTraceLengthFactor; // determines pre launch trace length, as a factor to be multiplied by the bullet's speed

// Weapon spread/inaccuracy
var float CrouchSpreadModifier; // modifier applied when player is crouched
var float ProneSpreadModifier; // modifier applied when player is prone
var float BipodDeployedSpreadModifier; // modifier applied when player is using a bipod deployed weapon
var float RestDeploySpreadModifier; // modifier applied when players weapon is rest deployed
var float HipSpreadModifier; // modifier applied when player is firing from the hip
var float LeanSpreadModifier; // modifier applied when player is firing while leaning
var bool bDebugSpread; // debug option to show limits of spread as red lines

// Recoil system
var InterpCurve RecoilCurve; // A curve to determine the recoil modifier for RecoilGain (shots fired recently)
var float RecoilGain; // The input for the RecoilCurve, RecoilGain is higher if a lot of rounds have been fired recently
var float RecoilGainIncrementAmount; // The value to increase RecoilGain by every time recoil happens
var float RecoilFallOffFactor; // (TimeSinceLastRecoil ^ RecoilFallOffExponent) * RecoilFallOffFactor
var float RecoilFallOffExponent;
var float PctHipMGPenalty; // Amount of recoil to add when the player firing an MG from the hip

// Tracers
var bool bUsesTracers; // true if the weapon uses tracers
var int TracerFrequency; // how often a tracer is loaded in (as in, 1 in TracerFrequency)
var byte NextTracerCounter; // count up shots fired, so we know when it's time to fire a tracer round
var class<Projectile> TracerProjectileClass; // class for the tracer bullet for this weapon (now a real bullet that does damage, as well as tracer effects)

// Ironsight animations
var name FireIronAnim; // firing animation for firing in ironsights
var name FireIronLoopAnim; // looping fire animation for firing in ironsights
var name FireIronEndAnim; // end anim for firing in ironsights

// Screen blur when firing
var bool bShouldBlurOnFire; // whether or not to add slight screen blur upon firing
var float BlurTime; // how long to blur when firing non-ironsighted
var float BlurTimeIronsight; // how long to blur when firing ironsighted
var float BlurScale; // blur effect scale when firing non-ironsighted
var float BlurScaleIronsight; // blur effect scale when firing ironsighted

// Different firing animations if the weapon is firing its last round
var name FireLastAnim;
var name FireIronLastAnim;

// Modified to set pre-launch trace distance, based on bullet's maximum speed, so slower bullets that drop sooner use a shorter trace
simulated function PostBeginPlay()
{
    super.PostBeginPlay();

    if (bUsePreLaunchTrace)
    {
        PreLaunchTraceDistance = PreLaunchTraceLengthFactor * ProjectileClass.default.Speed;
    }
}

function float MaxRange()
{
    return 25000.0; // about 415 meters
}

function DoFireEffect()
{
    local Actor TracedActor;
    local Coords MuzzlePosition;
    local Vector StartTrace, FireLocation, HitLocation, HitNormal, FireDirection, X, Y, Z;
    local Rotator RandomSpread;
    local float AppliedSpread;
    local int NumProjectiles, i, j, k;

    if (Weapon == none)
    {
        return;
    }

    if (Instigator != none)
    {
        Instigator.MakeNoise(1.0);
    }

    // Get FireLocation to spawn projectile, & do a trace to check if projectile would spawn through something like a wall (due to ProjSpawnOffset)
    // If hip firing, spawn projectile at muzzle tip plus FAProjSpawnOffset
    // Have to calculate the the muzzle offset & then scale it down 5 times, as the 1st person model is scaled up 5 times in the editor
    if (Instigator != none && IsPlayerHipFiring())
    {
        MuzzlePosition = Weapon.GetMuzzleCoords();
        StartTrace = Weapon.Location + (0.2 * (MuzzlePosition.Origin - Weapon.Location));
        FireLocation = StartTrace + (MuzzlePosition.XAxis * FAProjSpawnOffset.X);
        TracedActor = Trace(HitLocation, HitNormal, StartTrace, FireLocation, true);
    }
    // Otherwise if weapon is iron sighted or bipod deployed, spawn at eye position plus ProjSpawnOffset
    else
    {
        Weapon.GetViewAxes(X, Y, Z);
        StartTrace = Instigator.Location + Instigator.EyePosition();
        FireLocation = StartTrace + (X * ProjSpawnOffset.X);
        TracedActor = Trace(HitLocation, HitNormal, FireLocation, StartTrace, false); // false means only trace world geometry
    }

    if (TracedActor != none)
    {
        FireLocation = HitLocation; // adjust spawn location to traced HitLocation if we traced something in the way
    }

    // Get the direction for the projectile
    // If player is hip firing (& is the default free-aim type), use where the muzzle bone is pointing
    if (IsPlayerHipFiring()
        && Instigator != none
        && Instigator.IsHumanControlled()
        && Weapon != none
        && Weapon.bUsesFreeAim)
    {
        FireDirection = MuzzlePosition.XAxis;
    }
    // Otherwise we call AdjustAim to confirm our aimed direction, but for human players that simply returns where the player is looking
    else
    {
        FireDirection = Vector(AdjustAim(FireLocation, AimError));
    }

    // Calculate random spread
    CalcSpreadModifiers();

    if (Weapon.IsA('DHProjectileWeapon') && DHProjectileWeapon(Weapon).bBarrelDamaged)
    {
        AppliedSpread = 4.0 * Spread;
    }
    else
    {
        AppliedSpread = Spread;
    }

    // Finally spawn the projectile (or multiple), applying random spread
    NumProjectiles = Max(1, ProjPerFire * int(Load));

    for (i = 0; i < NumProjectiles; ++i)
    {
        if (SpreadStyle == SS_Random)
        {
            RandomSpread.Yaw = AppliedSpread * ((FRand() - 0.5) / 1.5);
            RandomSpread.Pitch = AppliedSpread * (FRand() - 0.5);
            RandomSpread.Roll = AppliedSpread * (FRand() - 0.5);
        }

        SpawnProjectile(FireLocation, Rotator(FireDirection >> RandomSpread));
    }

    // Debug option to show limits of spread as red lines
    if (bDebugSpread && SpreadStyle == SS_Random)
    {
        Weapon.ClearStayingDebugLines();

        for (i = 0; i < 3; ++i)
        {
            for (j = 0; j < 3; ++j)
            {
                for (k = 0; k < 3; ++k)
                {
                    RandomSpread.Yaw = AppliedSpread * (((float(i) / 2.0) - 0.5) / 1.5);
                    RandomSpread.Pitch = AppliedSpread * ((float(j) / 2.0) - 0.5);
                    RandomSpread.Roll = AppliedSpread * ((float(k) / 2.0) - 0.5);
                    Weapon.DrawStayingDebugLine(
                        FireLocation, FireLocation + (25000.0 * (FireDirection >> RandomSpread)), 255, 0, 0
                        );
                }
            }
        }
    }
}

simulated function DisplayDebug(Canvas Canvas, out float YL, out float YPos)
{
    Canvas.SetDrawColor(250, 180, 180);
    Canvas.DrawText(
        "===FIREMODE===" @ Name @ "RecoilGain:" @ GetEffectiveRecoilGain() @ "IsFiring:" @ bIsFiring @ "In state:"
            @ GetStateName()
        );
    YPos += YL;
    Canvas.SetPos(4, YPos);
}

simulated function bool IsInstigatorBipodDeployed()
{
    return Instigator != none && Instigator.bBipodDeployed;
}

function CalcSpreadModifiers()
{
    local DHPawn P;
    local float PlayerSpeed, MovementPctModifier;

    P = DHPawn(Instigator);

    if (P == none)
    {
        return;
    }

    // Calculate base spread based on movement speed
    PlayerSpeed = VSize(P.Velocity);
    MovementPctModifier = PlayerSpeed / P.default.GroundSpeed;
    Spread = (1.0 + MovementPctModifier) * default.Spread;

    if (P.bIsCrawling)
    {
        Spread *= ProneSpreadModifier;
    }
    else if (P.bIsCrouched && PlayerSpeed == 0.0) // crouching reduction only applied if player isn't moving
    {
        Spread *= CrouchSpreadModifier;
    }

    if (P.bRestingWeapon)
    {
        Spread *= RestDeploySpreadModifier;
    }

    if (P.bBipodDeployed)
    {
        Spread *= BipodDeployedSpreadModifier;
    }
    else if (!P.Weapon.bUsingSights)
    {
        Spread *= HipSpreadModifier;
    }

    if (P.LeanAmount != 0.0)
    {
        Spread *= LeanSpreadModifier;
    }

    // Make the spread crazy if you're jumping.
    if (P.Physics == PHYS_Falling)
    {
        Spread *= 5.0;
    }
}

// Launches/spawns a projectile, including option to do a pre-launch trace to see if we would hit something close before spawning a bullet
// If we do then we can avoid spawning the projectile if we'd hit something so close that the ballistics wouldn't matter anyway (don't use this for things like rocket launchers)
function Projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local class<Projectile> ProjectileClassToSpawn;
    local ROWeaponAttachment WeapAttach;
    local bool bIsSpawningTracer;

    // Do any additional pitch/yaw changes before launching the projectile
    Dir.Pitch += AddedPitch;
    Dir.Yaw += AddedYaw;

    ProjectileClassToSpawn = ProjectileClass;

    // Spawn a tracer projectile if one is due
    // But don't bother on a dedicated server if weapon uses the 'high ROF' system, as net clients will handle tracers independently
    if (bUsesTracers
        && TracerProjectileClass != none
        && !(Level.NetMode == NM_DedicatedServer && DHHighROFWeaponAttachment(Weapon.ThirdPersonActor) != none))
    {
        NextTracerCounter++;

        if (NextTracerCounter >= TracerFrequency)
        {
            // If the person is looking at themselves in third person (in a standlone game), spawn the tracer from the tip of the 3rd person weapon.
            if (Level.NetMode == NM_Standalone && Instigator != none && !Instigator.IsFirstPerson())
            {
                WeapAttach = ROWeaponAttachment(Weapon.ThirdPersonActor);

                if (WeapAttach != none)
                {
                    Start = WeapAttach.GetBoneCoords(WeapAttach.MuzzleBoneName).Origin;
                }
            }

            // Set the tracer projectile class to spawn.
            ProjectileClassToSpawn = TracerProjectileClass;

            NextTracerCounter = 0; // reset for next tracer spawn

            bIsSpawningTracer = true;
        }
    }

    if (!bIsSpawningTracer)
    {
        // Perform pre-launch trace (if enabled) & exit without spawning projectile if it hits something valid & handles damage & effects here.
        // We only want to do this if we're not spawning a tracer, otherwise tracers will not be spawned when firing at things close to the player.
        if (bUsePreLaunchTrace && Weapon != none && PreLaunchTrace(Start, Vector(Dir)))
        {
            return none;
        }
    }

    if (ProjectileClassToSpawn != none)
    {
        // Spawn the projectile.
        return Spawn(ProjectileClassToSpawn,,, Start, Dir);
    }

    return none;
}

// New function to perform a pre-launch trace to see if we hit something fairly close, where ballistics aren't a factor & a simple trace will give an accurate hit result
// If we do hit something valid, we handle the damage & hit effects here, meaning we can avoid spawning the projectile (& replicating it on a server)
function bool PreLaunchTrace(Vector Start, Vector Direction)
{
    local Actor HitEffectActor;
    local Vector HitLocation, HitNormal;
    local ROWeaponAttachment WeaponAttachment;

    // Weapon is used to do the traces, as we aren't an actor & so can't do them ourselves
    if (!Class'DHBullet'.static.PreLaunchTrace(
        Weapon, Instigator, ProjectileClass, Start, Direction, PreLaunchTraceDistance, HitEffectActor, HitLocation,
        HitNormal
        ))
    {
        return false;
    }

    WeaponAttachment = ROWeaponAttachment(Weapon.ThirdPersonActor);

    // Not for a high ROF weapon on a dedicated server, as net clients spawn their own bullets for its shots, which make the hit effects
    if (HitEffectActor != none
        && WeaponAttachment != none
        && !(Level.NetMode == NM_DedicatedServer && DHHighROFWeaponAttachment(WeaponAttachment) != none))
    {
        WeaponAttachment.UpdateHit(HitEffectActor, HitLocation, HitNormal);
    }

    return true;
}

simulated function float GetFiringSoundPitch()
{
    local float Pitch;
    local DHProjectileWeapon W;

    // Set default pitch
    Pitch = 1.0;

    W = DHProjectileWeapon(Weapon);

    if (W != none && W.bBarrelDamaged)
    {
        // 0.8125 is 64/52.0 (the value used for MG overheating (weapons with looping sounds)
        Pitch = FMax(
            0.8125,
            1.0
                - ((W.BarrelTemperature - W.default.BarrelClass.default.CriticalTemperature)
                    / (W.default.BarrelClass.default.FailureTemperature
                        - W.default.BarrelClass.default.CriticalTemperature))
            );
    }

    return Pitch;
}

// Modified to handle low pitch from barrels, and to play the sound from the
// pawn rather than the weapon. The weapon's location is not kept up to date on
// non-owning clients (e.g. spectators, to whom it is still relevant), so sounds
// played from it can originate from the wrong place.
function ServerPlayFiring()
{
    if (FireSounds.Length > 0 && Instigator != none)
    {
        Instigator.PlayOwnedSound(
            FireSounds[Rand(FireSounds.Length)], SLOT_None, FireVolume,,, GetFiringSoundPitch(), false
            );
    }
}

// Modified to handle different firing animations when on sights
function PlayFiring()
{
    local DHProjectileWeapon W;

    if (Weapon != none)
    {
        if (Weapon.Mesh != none)
        {
            if (ShouldPlayFireLastAnim())
            {
                W = DHProjectileWeapon(Weapon);

                if (W != none)
                {
                    // If the weapon has a slide, unmute the slide animation driver
                    // so that the slide locks back after the last round is fired.
                    W.UnmuteWeaponComponentAnimationChannelsWithDriverType(DRIVER_Slide);
                }
            }

            if (FireCount > 0)
            {
                if (!IsPlayerHipFiring() && Weapon.HasAnim(FireIronLoopAnim))
                {
                    Weapon.PlayAnim(FireIronLoopAnim, FireLoopAnimRate, 0.0);
                }
                else if (Weapon.HasAnim(FireLoopAnim))
                {
                    Weapon.PlayAnim(FireLoopAnim, FireLoopAnimRate, 0.0);
                }
                else if (Weapon.HasAnim(FireAnim))
                {
                    Weapon.PlayAnim(FireAnim, FireAnimRate, FireTweenTime);
                }
            }
            else if (!IsPlayerHipFiring() && Weapon.HasAnim(FireIronAnim))
            {
                if (ShouldPlayFireLastAnim() && Weapon.HasAnim(FireIronLastAnim))
                {
                    Weapon.PlayAnim(FireIronLastAnim, FireAnimRate, FireTweenTime);
                }
                else
                {
                    Weapon.PlayAnim(FireIronAnim, FireAnimRate, FireTweenTime);
                }
            }
            else if (Weapon.HasAnim(FireAnim))
            {
                if (ShouldPlayFireLastAnim() && Weapon.HasAnim(FireLastAnim))
                {
                    Weapon.PlayAnim(FireLastAnim, FireAnimRate, FireTweenTime);
                }
                else
                {
                    Weapon.PlayAnim(FireAnim, FireAnimRate, FireTweenTime);
                }
            }
        }

        if (FireSounds.Length > 0)
        {
            Weapon.PlayOwnedSound(
                FireSounds[Rand(FireSounds.Length)], SLOT_None, FireVolume,,, GetFiringSoundPitch(), false
                );
        }
    }

    ClientPlayForceFeedback(FireForce);
    FireCount++;
}

// Modified to handle different fire end animation when on sights
function PlayFireEnd()
{
    if (Weapon != none && Weapon.Mesh != none)
    {
        if (!IsPlayerHipFiring() && Weapon.HasAnim(FireIronEndAnim))
        {
            Weapon.PlayAnim(FireIronEndAnim, FireEndAnimRate, FireTweenTime);
        }
        else if (Weapon.HasAnim(FireEndAnim))
        {
            Weapon.PlayAnim(FireEndAnim, FireEndAnimRate, FireTweenTime);
        }
    }
}

simulated function bool ShouldPlayFireLastAnim()
{
    local DHProjectileWeapon PW;

    PW = DHProjectileWeapon(Weapon);

    if (PW == none)
    {
        return false;
    }

    if (PW.bAmmoAmountNotReplicated)
    {
        return Weapon.AmmoAmount(ThisModeNum) == AmmoPerFire;
    }
    else
    {
        return Weapon.AmmoAmount(ThisModeNum) < AmmoPerFire;
    }
}

// Function which allows a custom recoil modifier, without having to duplicate HandleRecoil entirely
simulated function float CustomHandleRecoil()
{
    return 1.0;
}

simulated function HandleRecoil()
{
    local Rotator NewRecoilRotation;
    local DHPlayer PC;
    local DHPawn P;

    if (Instigator != none)
    {
        PC = DHPlayer(Instigator.Controller);
        P = DHPawn(Instigator);
    }

    if (PC == none || P == none)
    {
        return;
    }

    if (!PC.bFreeCamera)
    {
        // Initial recoil values (random range from 75% of max to max)
        NewRecoilRotation.Pitch = RandRange(MaxVerticalRecoilAngle * 0.75, MaxVerticalRecoilAngle);
        NewRecoilRotation.Yaw = RandRange(MaxHorizontalRecoilAngle * 0.75, MaxHorizontalRecoilAngle);

        // Randomize the horizontal recoil (so it goes left or right)
        if (Rand(2) == 1)
        {
            NewRecoilRotation.Yaw *= -1;
        }

        // If falling, increase recoil significantly
        if (Instigator.Physics == PHYS_Falling)
        {
            NewRecoilRotation *= 3;
        }

        if (Instigator.bIsCrouched)
        {
            NewRecoilRotation *= PctCrouchRecoil;

            if (Weapon.bUsingSights)
            {
                NewRecoilRotation *= PctCrouchIronRecoil;
            }
        }
        else if (Instigator.bIsCrawling)
        {
            NewRecoilRotation *= PctProneRecoil;

            if (Weapon.bUsingSights)
            {
                NewRecoilRotation *= PctProneIronRecoil;
            }
        }
        else if (Weapon.bUsingSights)
        {
            NewRecoilRotation *= PctStandIronRecoil;
        }

        if (P.bRestingWeapon)
        {
            NewRecoilRotation *= PctRestDeployRecoil;
        }

        if (Instigator.bBipodDeployed)
        {
            NewRecoilRotation *= PctBipodDeployRecoil;
        }

        if (P.LeanAmount != 0)
        {
            NewRecoilRotation *= PctLeanPenalty;
        }

        // Custom recoil functionality
        NewRecoilRotation *= CustomHandleRecoil();

        // Falloff the RecoilGain based on how much time has passed since we last had recoil
        RecoilGain -= GetRecoilGainFalloff(Level.TimeSeconds - PC.LastRecoilTime);
        RecoilGain = FMax(0.0, RecoilGain); // Make sure RecoilGain is not below zero

        // This interps the recoil curve based on RecoilGain, which is based on # of shots fired recently
        NewRecoilRotation *= InterpCurveEval(RecoilCurve, RecoilGain);

        // Increment the RecoilGain as recoil has been handled
        RecoilGain += RecoilGainIncrementAmount;

        // Set the recoil in the DHPlayer
        PC.SetRecoil(NewRecoilRotation, RecoilRate);
    }

    // Handle blur from the recoil
    if (Level.NetMode != NM_DedicatedServer
        && default.bShouldBlurOnFire
        && Instigator != none
        && ROPlayer(Instigator.Controller) != none)
    {
        if (Weapon.bUsingSights)
        {
            PC.AddBlur(BlurTimeIronsight, BlurScaleIronsight);
        }
        else
        {
            PC.AddBlur(BlurTime, BlurScale);
        }
    }
}

// Function used for debugging RecoilGain
simulated function float GetEffectiveRecoilGain()
{
    local DHPlayer DHP;
    local float EffectiveRecoilGain;

    DHP = DHPlayer(Instigator.Controller);

    if (DHP != none)
    {
        EffectiveRecoilGain = RecoilGain - GetRecoilGainFalloff(Level.TimeSeconds - DHP.LastRecoilTime);
        EffectiveRecoilGain = FMax(0.0, EffectiveRecoilGain);

        return EffectiveRecoilGain;
    }

    return 0.0;
}

simulated function float GetRecoilGainFalloff(float TimeSeconds)
{
    return (TimeSeconds ** RecoilFallOffExponent) * RecoilFallOffFactor;
}

defaultproperties
{
    bInstantHit=false
    bUsePreLaunchTrace=true
    PreLaunchTraceLengthFactor=0.120704 // 50000 velocity = 100m trace
    ProjPerFire=1
    ProjSpawnOffset=(X=25.0)

    // Recoil
    PctStandIronRecoil=0.65
    PctCrouchRecoil=0.75
    PctCrouchIronRecoil=0.6
    PctProneRecoil=0.7
    PctProneIronRecoil=0.4
    PctRestDeployRecoil=0.5
    PctBipodDeployRecoil=0.1
    PctLeanPenalty=1.25
    RecoilCurve=(Points=((InVal=0.0,OutVal=1.0),(InVal=10000000000.0,OutVal=1.0))) // Default curve has no impact on recoil
    RecoilGainIncrementAmount=1.0
    RecoilFallOffFactor=5.0
    RecoilFallOffExponent=2.0

    // Spread
    CrouchSpreadModifier=0.9
    ProneSpreadModifier=0.8
    BipodDeployedSpreadModifier=0.5
    RestDeploySpreadModifier=0.75
    HipSpreadModifier=3.5
    LeanSpreadModifier=1.15

    NoAmmoSound=Sound'Inf_Weapons_Foley.dryfire_rifle'
    FireForce="AssaultRifleFire"

    FireAnim="Shoot"
    FireIronAnim="Iron_Shoot"
    TweenTime=0.0

    bShouldBlurOnFire=true
    BlurTime=0.1
    BlurTimeIronsight=0.1
    BlurScale=0.01
    BlurScaleIronsight=0.1

    // Bots
    BotRefireRate=0.5
    WarnTargetPct=0.9
    bLeadTarget=true
}
