//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHHighROFWeaponAttachment extends DHWeaponAttachment
    abstract;

// Struct that holds the info we need to launch our client side hit effect
struct ShotInfo
{
    var Vector ShotLocation;
    var int ShotRotation;
};

// This struct is used to pack two shot info's for replication
struct DualShotInfo
{
    var ShotInfo FirstShot;
    var ShotInfo Secondshot;
};

// Internal shot replication and tracking vars
var DualShotInfo SavedDualShot; // last dualshot info recieved on the client
var ShotInfo LastShot; // last single shotinfo saved server side
var bool bUnReplicatedShot; // we have a shot we haven't replicated the info for yet
var byte DualShotCount; // when this byte is incremented the DualShotInfo will be replicated.
var byte SavedDualShotCount; // the last DualShot Count

var() class<Projectile> ClientProjectileClass; // class for the netclient only projectile for this weapon // was class ROClientBullet
var() class<Projectile> ClientTracerClass; // class for the netclient only tracer for this weapon     // was class ROClientBullet

// Tracer stuff
var() bool bUsesTracers; // true if the weapon uses tracers in it's ammo loadout
var() int TracerFrequency; // how often a tracer is loaded in.  Assume to be 1 in valueof(TracerFrequency)
var byte NextTracerCounter; // when this equals TracerFrequency, spawn a tracer

replication
{
    // Variables the server will replicate to all clients
    reliable if (bNetDirty && Role == ROLE_Authority)
        SavedDualShot, DualShotCount;
}

simulated function Int2Rot(int N, out Rotator R)
{
    // Unpack rotation integer:
    // 0x0 - Pitch (16-bit signed integer)
    // 0xF - Yaw (16-bit signed integer)
    R.Pitch = (N >> 16) & 0xFFFF;
    R.Yaw = N & 0xFFFF;
}

simulated function Rot2Int(Rotator R, out int N)
{
    // Pack pitch and yaw components into a 32-bit integer:
    // 0x0 - Pitch (16-bit signed integer)
    // 0xF - Yaw (16-bit signed integer)
    N = ((R.Pitch << 16) & 0xFFFF0000) | (R.Yaw & 0xFFFF);
}

// Here we spawn our client side effect rounds if the shot count has changed
simulated function PostNetReceive()
{
    super.PostNetReceive();

    if (DualShotCount != SavedDualShotCount)
    {
        if (Level.NetMode == NM_Client)
        {
            if (DualShotCount < 254)
            {
                SpawnClientRounds(false);
            }
            else
            {
                SpawnClientRounds(true);
            }
        }

        SavedDualShotCount = DualShotCount;
    }
}

// Check the tracer count and determine if we should spawn a tracer round
simulated function bool ShouldSpawnTracer()
{
    ++NextTracerCounter;

    if (!bUsesTracers || ClientTracerClass == none || NextTracerCounter != TracerFrequency)
    {
        return false;
    }

    NextTracerCounter = 0; // reset for next tracer spawn

    return true;
}

// Handles unpacking and spawning the correct client side hit effect rounds
// Tracers are spawned from the tip of the third person weapon, for anyone who doesn't see the shooter in first person
simulated function SpawnClientRounds(bool bFirstRoundOnly)
{
    SpawnClientRound(SavedDualShot.FirstShot);

    if (!bFirstRoundOnly)
    {
        SpawnClientRound(SavedDualShot.SecondShot);
    }
}

// Spawns a net client's own round for a shot replicated from the server.
simulated function SpawnClientRound(ShotInfo Shot)
{
    local Vector ProjectileLoc;
    local Rotator ProjectileDir;

    ProjectileLoc = Shot.ShotLocation;
    Int2Rot(Shot.ShotRotation, ProjectileDir);

    if (ShouldSpawnTracer())
    {
        GetThirdPersonTracerStart(ProjectileLoc, ProjectileDir);
        Spawn(ClientTracerClass,,, ProjectileLoc, ProjectileDir);
    }
    else
    {
        Spawn(ClientProjectileClass,,, ProjectileLoc, ProjectileDir);
    }
}

// Adds a shot fired on the server, to be replicated to net clients.
// When bPairShots is true the shot is held until it can be sent together with the next one, otherwise it's sent on its own.
function AddShot(Vector Start, Rotator Dir, bool bPairShots)
{
    if (!bUnReplicatedShot)
    {
        LastShot = MakeShotInfo(Start, Dir);
        bUnReplicatedShot = true;

        if (!bPairShots)
        {
            FlushShot();
        }

        return;
    }

    SavedDualShot.FirstShot = LastShot;
    SavedDualShot.Secondshot = MakeShotInfo(Start, Dir);
    bUnReplicatedShot = false;

    // Values of 254 & 255 are reserved to signal a single shot.
    if (DualShotCount < 253)
    {
        DualShotCount++;
    }
    else
    {
        DualShotCount = 1;
    }

    NetUpdateTime = Level.TimeSeconds - 1.0;
}

// Replicates any held shot to net clients as a single shot.
function FlushShot()
{
    if (!bUnReplicatedShot)
    {
        return;
    }

    SavedDualShot.FirstShot = LastShot;
    bUnReplicatedShot = false;

    // Toggle between the two single shot values so net clients always see a change.
    if (DualShotCount == 255)
    {
        DualShotCount = 254;
    }
    else
    {
        DualShotCount = 255;
    }

    NetUpdateTime = Level.TimeSeconds - 1.0;
}

// This function will take the information about a shot and turn it into a shotinfo struct
function ShotInfo MakeShotInfo(Vector NewLocation, Rotator SetRotation)
{
    local ShotInfo SI;

    SI.ShotLocation = NewLocation;

    Rot2Int(SetRotation, SI.ShotRotation);

    return SI;
}

defaultproperties
{
    bNetNotify=true
}
