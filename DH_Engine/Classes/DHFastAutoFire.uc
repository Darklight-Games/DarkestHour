//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHFastAutoFire extends DHAutomaticFire;

// internal class vars
var float LastCalcTime; // Internal var used to calculate when to replicate the dual shots
var DHHighROFWeaponAttachment HiROFWeaponAttachment; // A high ROF WA that this class will use to pack fire info

// High ROF system
var float PackingThresholdTime; // If the shots are closer than this amount, the dual shot will be used

// Modified to support packing two shots together to save net bandwidth
// The high rate of fire system packs shots together, replicates the shot info to net clients & then they spawn their own client bullets
// Bullet actor replication is disabled, unless the weapon has no high ROF weapon attachment to replicate the shot info
function Projectile SpawnProjectile(Vector Start, Rotator Dir)
{
    local Projectile SpawnedProjectile;

    // Start by spawning the projectile as normal
    SpawnedProjectile = super.SpawnProjectile(Start, Dir);

    if (Level.NetMode == NM_Standalone)
    {
        return SpawnedProjectile; // remaining network stuff isn't relevant to single player
    }

    if (HiROFWeaponAttachment == none && Weapon != none)
    {
        HiROFWeaponAttachment = DHHighROFWeaponAttachment(Weapon.ThirdPersonActor);
    }

    // Without a high ROF weapon attachment, net clients can't spawn their own bullets, so let the bullet actor replicate as normal.
    if (HiROFWeaponAttachment == none)
    {
        return SpawnedProjectile;
    }

    // Stop a server from replicating the bullet actor to net clients
    if (DHBullet(SpawnedProjectile) != none)
    {
        DHBullet(SpawnedProjectile).SetAsServerBullet();
    }

    // Update the weapon attachment's packed shot info, which gets replicated to net clients, causing them to spawn their own bullets
    if (Level.TimeSeconds - LastCalcTime > PackingThresholdTime)
    {
        HiROFWeaponAttachment.LastShot = HiROFWeaponAttachment.MakeShotInfo(Start, Dir);
        HiROFWeaponAttachment.bUnReplicatedShot = true;
    }
    else if (HiROFWeaponAttachment.bFirstShot)
    {
        HiROFWeaponAttachment.LastShot = HiROFWeaponAttachment.MakeShotInfo(Start, Dir);
        HiROFWeaponAttachment.bFirstShot = false;
        HiROFWeaponAttachment.bUnReplicatedShot = true;
    }
    else
    {
        HiROFWeaponAttachment.SavedDualShot.FirstShot = HiROFWeaponAttachment.LastShot;
        HiROFWeaponAttachment.SavedDualShot.Secondshot = HiROFWeaponAttachment.MakeShotInfo(Start, Dir);
        HiROFWeaponAttachment.bFirstShot = true;

        if (HiROFWeaponAttachment.DualShotCount < 254) // skip 255 as we will use it for a special trigger
        {
            HiROFWeaponAttachment.DualShotCount++;
        }
        else
        {
            HiROFWeaponAttachment.DualShotCount = 1;
        }

        HiROFWeaponAttachment.NetUpdateTime = Level.TimeSeconds - 1.0;

        HiROFWeaponAttachment.bUnReplicatedShot = false;
    }

    LastCalcTime = Level.TimeSeconds;

    return SpawnedProjectile;
}

// Extended to replicate any final unpacked shot when the fire loop stops
state FireLoop
{
    function StopFiring()
    {
        if (Level.NetMode == NM_DedicatedServer
            && HiROFWeaponAttachment != none
            && HiROFWeaponAttachment.bUnReplicatedShot)
        {
            HiROFWeaponAttachment.SavedDualShot.FirstShot = HiROFWeaponAttachment.LastShot;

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

        super.StopFiring();
    }
}

function float MaxRange()
{
    return 4500.0; // about 75 meters
}

defaultproperties
{
    PackingThresholdTime=0.1
    MaxVerticalRecoilAngle=300
    MaxHorizontalRecoilAngle=90
    NoAmmoSound=Sound'Inf_Weapons_Foley.dryfire_smg'
    PreFireAnim="Shoot1_start"
}
