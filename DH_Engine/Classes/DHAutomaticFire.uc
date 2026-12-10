//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHAutomaticFire extends DHProjectileFire
    abstract
    dependson(DHFireRateDebug); // TEMP: fire rate debugging

// Firing animations when player has a bipod deployed
// For weapons that can be fired three ways - from the hip, from ironsights, or from bipod deployed, e.g. Bren gun
var name BipodDeployFireAnim;
var name BipodDeployFireLoopAnim;
var name BipodDeployFireEndAnim;
var name BipodDeployFireLastAnim;

var bool bHasSemiAutoFireRate;
var float SemiAutoFireRate;

// Looping fire (used instead of per-shot fire sounds when AmbientFireSound is set)
var Sound AmbientFireSound; // The looping sound played while auto firing
var Sound FireEndSound; // The sound to play at the end of the ambient fire sound
var byte AmbientFireVolume; // The volume of the ambient fire sound
var float AmbientFireSoundRadius; // The sound radius for the ambient fire sound
var float LoopFireAnimRate; // The rate to play the looped fire animation when hipped
var float IronLoopFireAnimRate; // The rate to play the looped fire animation when deployed or in iron sights

// Shot packing (used when the weapon attachment is a DHHighROFWeaponAttachment)
var DHHighROFWeaponAttachment HiROFWeaponAttachment; // Cached high ROF weapon attachment that shot info is packed into
var bool bHasCheckedForHiROFWeaponAttachment; // True once the weapon attachment has been checked for being a high ROF one

// TEMP: fire rate debugging (see DHFireRateDebug), remove when testing is done
var DHFireRateDebug.FireRateLog FireRateLog;

// Returns true if this fire mode auto fires using the FireLoop state & a looping ambient fire sound.
simulated function bool UsesFireLoop()
{
    return AmbientFireSound != none;
}

// Implemented to send the fire class to the looping state, if it uses one & is not in semi-auto.
function StartFiring()
{
    if (UsesFireLoop() && !bWaitForRelease)
    {
        GotoState('FireLoop');
    }
}

// Modified to pass shot info to a high ROF weapon attachment, if the weapon has one, to save net bandwidth.
// The attachment replicates the shot info to net clients, which spawn their own client bullets, so bullet actor replication is disabled.
function Projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local Projectile SpawnedProjectile;

    SpawnedProjectile = super.SpawnProjectile(Start, Dir);

    // Shots handled by the pre-launch trace are sent too, so net clients see their tracers & impacts.
    // A dedicated server doesn't replicate the pre-launch trace's own hit effect for them, so there's only one impact.
    if (Level.NetMode == NM_Standalone)
    {
        return SpawnedProjectile;
    }

    // Only look for the high ROF weapon attachment once, as most weapons don't have one.
    // Wait until the attachment exists, so we don't wrongly decide the weapon has no high ROF attachment.
    if (!bHasCheckedForHiROFWeaponAttachment && Weapon != none && Weapon.ThirdPersonActor != none)
    {
        HiROFWeaponAttachment = DHHighROFWeaponAttachment(Weapon.ThirdPersonActor);
        bHasCheckedForHiROFWeaponAttachment = true;
    }

    // Without a high ROF weapon attachment, let the bullet actor replicate as normal.
    if (HiROFWeaponAttachment == none)
    {
        return SpawnedProjectile;
    }

    if (DHBullet(SpawnedProjectile) != none)
    {
        DHBullet(SpawnedProjectile).SetAsServerBullet();
    }

    // Shots are only paired while auto firing in the fire loop.
    HiROFWeaponAttachment.AddShot(Start, Dir, IsInState('FireLoop'));

    return SpawnedProjectile;
}

// New function to handle toggling the weapon attachment's ambient sound on & off.
function PlayAmbientSound(Sound aSound)
{
    local WeaponAttachment WA;

    if (Weapon != none)
    {
        WA = WeaponAttachment(Weapon.ThirdPersonActor);
    }

    if (WA == none)
    {
        return;
    }

    if (aSound == none)
    {
        WA.SoundVolume = WA.default.SoundVolume;
        WA.SoundRadius = WA.default.SoundRadius;
    }
    else
    {
        WA.SoundVolume = AmbientFireVolume;
        WA.SoundRadius = AmbientFireSoundRadius;
    }

    WA.AmbientSound = aSound;
}

// Updates the weapon's component animations for the magazine ammunition.
simulated function UpdateMagazineDriver()
{
    local DHProjectileWeapon PW;

    PW = DHProjectileWeapon(Weapon);

    if (PW != none)
    {
        PW.UpdateWeaponComponentAnimationsWithDriverType(DRIVER_MagazineAmmunition);
    }
}

// Modified so a fire mode that uses the fire loop only fires while in the FireLoop state (or in semi-auto).
event ModeDoFire()
{
    local ROWeapon W;
    local int AmmoBefore; // TEMP: fire rate debugging
    local float LateBy; // TEMP: fire rate debugging

    if (UsesFireLoop())
    {
        W = ROWeapon(Owner);

        if (W == none || W.IsBusy() || !AllowFire() || !(IsInState('FireLoop') || bWaitForRelease))
        {
            return;
        }

        UpdateMagazineDriver();
    }

    // TEMP: fire rate debugging for automatic fire, remove when testing is done.
    if (bWaitForRelease
        || Weapon == none
        || Instigator == none
        || !Class'DHFireRateDebug'.static.IsEnabled(Instigator.Controller))
    {
        super.ModeDoFire();

        return;
    }

    AmmoBefore = Weapon.AmmoAmount(ThisModeNum);

    // How much later than its allowed time this shot is. ModeDoFire discards any lateness beyond one FireRate.
    LateBy = Level.TimeSeconds - (NextFireTime + FireRate);

    super.ModeDoFire();

    // Only log if a round was actually fired.
    if (Weapon != none && Instigator != none && Weapon.AmmoAmount(ThisModeNum) < AmmoBefore)
    {
        Class'DHFireRateDebug'.static.LogShot(
            Level, FireRateLog, Instigator.Controller, Weapon.ItemName, FireRate, LateBy, "lost"
            );
    }
}

// TEMP: implemented to log the fire rate debug burst summary when a weapon that doesn't use the fire loop stops firing.
// Weapons using the fire loop log it when leaving the FireLoop state instead. Remove when testing is done.
function StopFiring()
{
    Class'DHFireRateDebug'.static.LogBurst(Level, FireRateLog);
}

// New state to handle looping the firing animations & ambient fire sounds as well as firing rounds.
state FireLoop
{
    function BeginState()
    {
        local name Anim;

        if (Weapon != none && Weapon.Mesh != none)
        {
            if (!IsPlayerHipFiring())
            {
                if (Weapon.HasAnim(BipodDeployFireLoopAnim) && Instigator != none && Instigator.bBipodDeployed)
                {
                    Anim = BipodDeployFireLoopAnim;
                }
                else if (Weapon.HasAnim(FireIronLoopAnim))
                {
                    Anim = FireIronLoopAnim;
                }
            }

            if (Anim != '')
            {
                Weapon.LoopAnim(Anim, IronLoopFireAnimRate, 0.0);
            }
            else if (Weapon.HasAnim(FireLoopAnim))
            {
                Weapon.LoopAnim(FireLoopAnim, LoopFireAnimRate, 0.0);
            }
        }

        PlayAmbientSound(AmbientFireSound);
    }

    // Emptied out because we play an ambient fire sound.
    function PlayFiring();
    function ServerPlayFiring();

    function EndState()
    {
        // Send any final shot that never got paired.
        if (HiROFWeaponAttachment != none)
        {
            HiROFWeaponAttachment.FlushShot();
        }

        Class'DHFireRateDebug'.static.LogBurst(Level, FireRateLog); // TEMP: fire rate debugging

        PlayAmbientSound(none);

        if (Weapon == none)
        {
            return;
        }

        Weapon.AnimStopLooping();

        if (Instigator != none)
        {
            Instigator.PlayOwnedSound(FireEndSound, SLOT_None, FireVolume,, AmbientFireSoundRadius);
        }

        Weapon.StopFire(ThisModeNum);

        if (!Weapon.IsInState('LoweringWeapon') && Weapon.IsA('ROWeapon'))
        {
            ROWeapon(Weapon).GotoState('Idle'); // if we are not switching weapons, go to the idle state
        }
    }

    function StopFiring()
    {
        GotoState('');
    }

    // Modified to make sure we leave this state if weapon has stopped firing, or the magazine is empty, or barrel has failed due to overheating.
    function ModeTick(float DeltaTime)
    {
        super(WeaponFire).ModeTick(DeltaTime);

        if (!bIsFiring
            || (ROWeapon(Weapon) != none && ROWeapon(Weapon).IsBusy())
            || !AllowFire()
            || (DHProjectileWeapon(Weapon) != none && DHProjectileWeapon(Weapon).bBarrelFailed))
        {
            GotoState('');
        }
    }
}

// Modified to make the player stop firing if they are sprinting or switching to or from ironsights
simulated function bool AllowFire()
{
    if ((Instigator != none && Instigator.bIsSprinting)
        || (Weapon != none
            && (Weapon.IsInState('IronSightZoomIn')
                || Weapon.IsInState('IronSightZoomOut')
                || Weapon.IsInState('TweenDown'))))
    {
        return false;
    }

    return super.AllowFire();
}

// Implemented to stop weapon firing if it is no longer allowed to
function ModeTick(float DeltaTime)
{
    super.ModeTick(DeltaTime);

    if (bIsFiring && !AllowFire())
    {
        Weapon.StopFire(ThisModeNum);
    }
}

// Modified to handle different bipod firing animations
function PlayFiring()
{
    // TODO: there is a HUGE amount of redundancy here, we should be able to roll all of this into DHProjectileFire at some point
    local name Anim;

    if (Weapon != none)
    {
        if (Weapon.Mesh != none)
        {
            // Weapon is auto-firing, so get an appropriate fire loop animation
            if (FireCount > 0)
            {
                if (!IsPlayerHipFiring())
                {
                    if (IsInstigatorBipodDeployed())
                    {
                        if (ShouldPlayFireLastAnim() && Weapon.HasAnim(BipodDeployFireLastAnim))
                        {
                            Anim = BipodDeployFireLastAnim;
                        }
                        else if (Weapon.HasAnim(BipodDeployFireLoopAnim))
                        {
                            Anim = BipodDeployFireLoopAnim;
                        }
                    }
                    else if (ShouldPlayFireLastAnim() && Weapon.HasAnim(FireIronLastAnim))
                    {
                        Anim = FireIronLastAnim;
                    }
                    else if (Weapon.HasAnim(FireIronLoopAnim))
                    {
                        Anim = FireIronLoopAnim;
                    }
                }
                else
                {
                    if (ShouldPlayFireLastAnim() && Weapon.HasAnim(FireLastAnim))
                    {
                        Anim = FireLastAnim;
                    }
                }

                if (Anim == '' && Weapon.HasAnim(FireLoopAnim))
                {
                    Anim = FireLoopAnim;
                }
            }

            // If we've identified a auto-fire loop anim then play it
            if (Anim != '')
            {
                Weapon.PlayAnim(Anim, FireLoopAnimRate, 0.0);
            }
            // Otherwise get a suitable single fire anim
            else
            {
                if (!IsPlayerHipFiring())
                {
                    if (IsInstigatorBipodDeployed() && Weapon.HasAnim(BipodDeployFireAnim))
                    {
                        Anim = BipodDeployFireAnim;
                    }
                    else if (ShouldPlayFireLastAnim() && Weapon.HasAnim(FireIronLastAnim))
                    {
                        Anim = FireIronLastAnim;
                    }
                    else if (Weapon.HasAnim(FireIronAnim))
                    {
                        Anim = FireIronAnim;
                    }
                }
                else
                {
                    if (ShouldPlayFireLastAnim() && Weapon.HasAnim(FireLastAnim))
                    {
                        Anim = FireLastAnim;
                    }
                }

                if (Anim == '' && Weapon.HasAnim(FireAnim))
                {
                    Anim = FireAnim;
                }

                if (Anim != '')
                {
                    Weapon.PlayAnim(Anim, FireAnimRate, FireTweenTime);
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

// Modified to handle different bipod fire end animation
function PlayFireEnd()
{
    local name Anim;

    if (Weapon == none || Weapon.Mesh == none)
    {
        return;
    }

    if (Weapon.GetFireMode(ThisModeNum).bWaitForRelease)
    {
        // The weapon is firing in single-fire mode, so do not play this end-fire animation.
        return;
    }

    if (!IsPlayerHipFiring())
    {
        if (IsInstigatorBipodDeployed())
        {
            if (ShouldPlayFireLastAnim() && Weapon.HasAnim(BipodDeployFireLastAnim))
            {
                Anim = BipodDeployFireLastAnim;
            }
            else if (Weapon.HasAnim(BipodDeployFireEndAnim))
            {
                Anim = BipodDeployFireEndAnim;
            }
        }
        else if (ShouldPlayFireLastAnim() && Weapon.HasAnim(FireIronLastAnim))
        {
            Anim = FireIronLastAnim;
        }
        else if (Weapon.HasAnim(FireIronEndAnim))
        {
            Anim = FireIronEndAnim;
        }
    }
    else
    {
        if (ShouldPlayFireLastAnim() && Weapon.HasAnim(FireLastAnim))
        {
            Anim = FireLastAnim;
        }
    }

    if (Anim == '')
    {
        if (ShouldPlayFireLastAnim() && Weapon.HasAnim(FireLastAnim))
        {
            Anim = FireLastAnim;
        }
        else if (Weapon.HasAnim(FireEndAnim))
        {
            Anim = FireEndAnim;
        }
    }

    if (Anim != '')
    {
        Weapon.PlayAnim(Anim, FireEndAnimRate, FireTweenTime);
    }
}

function float MaxRange()
{
    return 9000.0; // about 150 meters
}

defaultproperties
{
    bPawnRapidFireAnim=true
    FAProjSpawnOffset=(X=-20.0)
    FlashEmitterClass=Class'MuzzleFlash1stSTG'
    SmokeEmitterClass=Class'ROMuzzleSmoke'
    ShellIronSightOffset=(X=15.0,Y=0.0,Z=0.0)

    // Recoil
    MaxVerticalRecoilAngle=600
    MaxHorizontalRecoilAngle=120

    FireAnim="Shoot_Loop"
    FireLoopAnim="Shoot_Loop"
    FireEndAnim="Shoot_End"
    FireIronAnim="Iron_Shoot_Loop"
    FireIronLoopAnim="Iron_Shoot_Loop"
    FireIronEndAnim="Iron_Shoot_End"

    ShakeOffsetMag=(X=3.0,Y=1.0,Z=3.0)
    ShakeOffsetRate=(X=1000.0,Y=1000.0,Z=1000.0)
    ShakeOffsetTime=1.0
    ShakeRotMag=(X=50.0,Y=50.0,Z=150.0)
    ShakeRotRate=(X=10000.0,Y=10000.0,Z=10000.0)
    ShakeRotTime=0.5

    AimError=1200.0
    BotRefireRate=0.99

    SemiAutoFireRate=0.18

    AmbientFireVolume=255
    AmbientFireSoundRadius=750.0
    LoopFireAnimRate=1.0
    IronLoopFireAnimRate=1.0
}
