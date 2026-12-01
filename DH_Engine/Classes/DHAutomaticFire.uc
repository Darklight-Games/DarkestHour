//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHAutomaticFire extends DHProjectileFire
    abstract;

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

// Fire rate debugging (turned on per player with the DebugFireRate exec)
var int LoggedBurstShotCount; // Rounds fired in the current burst
var float LoggedLastShotTime; // Game time of the last round fired
var int LoggedLastShotClockMs; // System clock time of the last round fired (ms since midnight)
var float LoggedRateStartTime; // Game time of the 2nd round, where rate measurement starts
var int LoggedRateStartClockMs; // System clock time of the 2nd round (ms since midnight)
var float LoggedMinInterval; // Shortest gap between rounds (game seconds, from the 3rd round)
var float LoggedMaxInterval; // Longest gap between rounds (game seconds, from the 3rd round)
var int LoggedLateShotCount; // Rounds fired later than one FireRate after they were due
var float LoggedLostTime; // Total lateness discarded by ModeDoFire (game seconds)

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

// Modified to pack shot info into a high ROF weapon attachment, if the weapon has one, to save net bandwidth.
// The shot info is replicated to net clients, which spawn their own client bullets, so bullet actor replication is disabled.
// While in the fire loop shots are sent in pairs, otherwise each shot is sent individually.
function Projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local Projectile SpawnedProjectile;

    SpawnedProjectile = super.SpawnProjectile(Start, Dir);

    if (Level.NetMode == NM_Standalone)
    {
        return SpawnedProjectile;
    }

    if (HiROFWeaponAttachment == none && Weapon != none)
    {
        HiROFWeaponAttachment = DHHighROFWeaponAttachment(Weapon.ThirdPersonActor);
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

    // Hold the shot until it can be paired with the next one, unless we are not auto firing.
    if (!HiROFWeaponAttachment.bUnReplicatedShot)
    {
        HiROFWeaponAttachment.LastShot = HiROFWeaponAttachment.MakeShotInfo(Start, Dir);
        HiROFWeaponAttachment.bUnReplicatedShot = true;

        if (!IsInState('FireLoop'))
        {
            ReplicateUnpairedShot();
        }

        return SpawnedProjectile;
    }

    HiROFWeaponAttachment.SavedDualShot.FirstShot = HiROFWeaponAttachment.LastShot;
    HiROFWeaponAttachment.SavedDualShot.Secondshot = HiROFWeaponAttachment.MakeShotInfo(Start, Dir);
    HiROFWeaponAttachment.bUnReplicatedShot = false;

    // Values of 254 & 255 are reserved to signal a single shot.
    if (HiROFWeaponAttachment.DualShotCount < 253)
    {
        HiROFWeaponAttachment.DualShotCount++;
    }
    else
    {
        HiROFWeaponAttachment.DualShotCount = 1;
    }

    HiROFWeaponAttachment.NetUpdateTime = Level.TimeSeconds - 1.0;

    return SpawnedProjectile;
}

// Replicates the held shot in the high ROF weapon attachment to net clients as a single shot.
function ReplicateUnpairedShot()
{
    if (HiROFWeaponAttachment == none || !HiROFWeaponAttachment.bUnReplicatedShot)
    {
        return;
    }

    HiROFWeaponAttachment.SavedDualShot.FirstShot = HiROFWeaponAttachment.LastShot;
    HiROFWeaponAttachment.bUnReplicatedShot = false;

    // Toggle between the two single shot values so net clients always see a change.
    if (HiROFWeaponAttachment.DualShotCount == 255)
    {
        HiROFWeaponAttachment.DualShotCount = 254;
    }
    else
    {
        HiROFWeaponAttachment.DualShotCount = 255;
    }

    HiROFWeaponAttachment.NetUpdateTime = Level.TimeSeconds - 1.0;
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
    local int AmmoBefore;
    local float LateBy;

    if (UsesFireLoop())
    {
        W = ROWeapon(Owner);

        if (W == none || W.IsBusy() || !AllowFire() || !(IsInState('FireLoop') || bWaitForRelease))
        {
            return;
        }

        UpdateMagazineDriver();
    }

    if (!IsFireRateDebugEnabled())
    {
        super.ModeDoFire();

        return;
    }

    AmmoBefore = Weapon.AmmoAmount(ThisModeNum);

    // How much later than its allowed time this shot is. ModeDoFire discards any lateness beyond one FireRate.
    LateBy = Level.TimeSeconds - (NextFireTime + FireRate);

    super.ModeDoFire();

    LogShotFired(AmmoBefore, LateBy);
}

//==============================================================================
// Fire rate debugging, turned on with the DebugFireRate exec (single player only).
//==============================================================================

// Returns true if fire rate debugging is turned on for the instigating player. Single player only.
function bool IsFireRateDebugEnabled()
{
    local DHPlayer PC;

    if (Level.NetMode != NM_Standalone || Weapon == none || Instigator == none)
    {
        return false;
    }

    PC = DHPlayer(Instigator.Controller);

    return PC != none && PC.bDebugFireRate;
}

// Resets the fire log's burst tracking.
function ResetFireLog()
{
    LoggedBurstShotCount = 0;
    LoggedMinInterval = 0.0;
    LoggedMaxInterval = 0.0;
    LoggedLateShotCount = 0;
    LoggedLostTime = 0.0;
}

// Returns the system clock time of the current tick, in milliseconds since midnight.
function int GetFireLogClockMs()
{
    return ((Level.Hour * 60 + Level.Minute) * 60 + Level.Second) * 1000 + Level.Millisecond;
}

// Formats a float with a fixed number of decimal places (1 or more), e.g. 0.064 with 3 decimals is "0.064".
function string FormatFireLogFloat(float Value, int Decimals)
{
    local int Scale, Scaled, i;
    local string Sign, Fraction;

    Scale = 1;

    for (i = 0; i < Decimals; ++i)
    {
        Scale *= 10;
    }

    if (Value < 0.0)
    {
        Sign = "-";
        Value = -Value;
    }

    Scaled = int(Value * Scale + 0.5);
    Fraction = string(Scaled % Scale);

    while (Len(Fraction) < Decimals)
    {
        Fraction = "0" $ Fraction;
    }

    return Sign $ string(Scaled / Scale) $ "." $ Fraction;
}

// Logs a shot fired & updates the burst's rate statistics.
// AmmoBefore is the magazine ammo before ModeDoFire, used to detect whether a round was actually fired.
// LateBy is how much later than allowed the shot was, in game seconds (lateness above zero is lost time).
function LogShotFired(int AmmoBefore, float LateBy)
{
    local int AmmoAfter, ClockMs;
    local float Interval;

    AmmoAfter = Weapon.AmmoAmount(ThisModeNum);

    if (AmmoAfter >= AmmoBefore)
    {
        return; // no round was fired
    }

    ClockMs = GetFireLogClockMs();

    // Semi-auto shots are each counted as a burst of one.
    if (bWaitForRelease)
    {
        ResetFireLog();
    }

    Interval = Level.TimeSeconds - LoggedLastShotTime;
    LoggedBurstShotCount += AmmoBefore - AmmoAfter;

    // The rate is measured from the 2nd shot, so the 1st shot's tick timing doesn't skew short bursts.
    if (LoggedBurstShotCount <= 2)
    {
        LoggedRateStartTime = Level.TimeSeconds;
        LoggedRateStartClockMs = ClockMs;
    }
    else
    {
        if (LoggedMinInterval == 0.0 || Interval < LoggedMinInterval)
        {
            LoggedMinInterval = Interval;
        }

        if (Interval > LoggedMaxInterval)
        {
            LoggedMaxInterval = Interval;
        }
    }

    if (LoggedBurstShotCount > 1 && LateBy > 0.0)
    {
        LoggedLateShotCount++;
        LoggedLostTime += LateBy;
    }
    else
    {
        LateBy = 0.0;
    }

    Log("FireLog:" @ Weapon.ItemName
        @ "shot" @ LoggedBurstShotCount
        @ "dt=" $ FormatFireLogFloat(Interval / Level.TimeDilation, 3) $ "s"
        @ "late=" $ FormatFireLogFloat(LateBy / Level.TimeDilation, 3) $ "s"
        @ "ammo=" $ AmmoAfter $ "/" $ Weapon.MaxAmmo(ThisModeNum)
        @ "used=" $ (AmmoBefore - AmmoAfter)
        @ "loop=" $ IsInState('FireLoop'));

    LoggedLastShotTime = Level.TimeSeconds;
    LoggedLastShotClockMs = ClockMs;
}

// Logs a summary of a completed fire loop burst, including measured rates of fire, & sends it to the shooter's console.
// All times are in real seconds. Rates are measured from the 2nd shot onwards.
function LogBurstSummary()
{
    local string Summary;
    local int Intervals, ClockDurationMs;
    local float NominalRpm, WallClockRpm, GameTimeRpm, GameTimeDuration;

    if (LoggedBurstShotCount == 0)
    {
        return;
    }

    // Debugging was turned off during the burst.
    if (!IsFireRateDebugEnabled())
    {
        ResetFireLog();

        return;
    }

    // Semi-auto shots have no burst to summarise.
    if (bWaitForRelease)
    {
        ResetFireLog();

        return;
    }

    // Level.TimeSeconds is game time, which runs at TimeDilation times real time.
    NominalRpm = 60.0 * Level.TimeDilation / FireRate;

    Summary = "FireLog:" @ Weapon.ItemName
        @ "burst=" $ LoggedBurstShotCount
        @ "nominal=" $ int(NominalRpm + 0.5) $ "rpm";

    Intervals = LoggedBurstShotCount - 2;

    if (Intervals > 0)
    {
        ClockDurationMs = LoggedLastShotClockMs - LoggedRateStartClockMs;

        if (ClockDurationMs < 0)
        {
            ClockDurationMs += 86400000; // the system clock passed midnight
        }

        GameTimeDuration = (LoggedLastShotTime - LoggedRateStartTime) / Level.TimeDilation;

        if (ClockDurationMs > 0)
        {
            WallClockRpm = Intervals / (ClockDurationMs / 1000.0) * 60.0;

            Summary = Summary
                @ "wallclock=" $ int(WallClockRpm + 0.5) $ "rpm"
                @ "(" $ FormatFireLogFloat((WallClockRpm - NominalRpm) / NominalRpm * 100.0, 1) $ "%)";
        }

        if (GameTimeDuration > 0.0)
        {
            GameTimeRpm = Intervals / GameTimeDuration * 60.0;

            Summary = Summary
                @ "gametime=" $ int(GameTimeRpm + 0.5) $ "rpm"
                @ "interval min/avg/max=" $ FormatFireLogFloat(LoggedMinInterval / Level.TimeDilation, 3)
                $ "/" $ FormatFireLogFloat(GameTimeDuration / Intervals, 3)
                $ "/" $ FormatFireLogFloat(LoggedMaxInterval / Level.TimeDilation, 3) $ "s";
        }
    }
    else
    {
        Summary = Summary @ "(3+ rounds needed to measure rate)";
    }

    Summary = Summary
        @ "late=" $ LoggedLateShotCount
        @ "lost=" $ FormatFireLogFloat(LoggedLostTime / Level.TimeDilation, 3) $ "s"
        @ "ammo=" $ Weapon.AmmoAmount(ThisModeNum) $ "/" $ Weapon.MaxAmmo(ThisModeNum);

    Log(Summary);

    if (Instigator != none && PlayerController(Instigator.Controller) != none)
    {
        PlayerController(Instigator.Controller).ClientMessage(Summary);
    }

    ResetFireLog();
}

// Implemented to log the fire rate debug burst summary when a weapon that doesn't use the fire loop stops firing.
// Weapons using the fire loop log it when leaving the FireLoop state instead.
function StopFiring()
{
    LogBurstSummary();
}

// New state to handle looping the firing animations & ambient fire sounds as well as firing rounds.
state FireLoop
{
    function BeginState()
    {
        local name Anim;

        NextFireTime = Level.TimeSeconds - 0.1; // fire now!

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
        ReplicateUnpairedShot(); // send any final shot that never got paired
        LogBurstSummary();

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
