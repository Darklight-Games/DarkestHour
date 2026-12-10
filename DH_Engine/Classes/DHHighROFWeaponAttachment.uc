//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DHHighROFWeaponAttachment extends DHWeaponAttachment
    abstract
    dependson(DHShotPacking);

var DHShotPacking.ShotPacket ShotPacket; // shots fired on the server, packed for replication to net clients
var DHShotPacking.ShotPackState ShotPackState;

var() class<Projectile> ClientProjectileClass; // class for the netclient only projectile for this weapon // was class ROClientBullet
var() class<Projectile> ClientTracerClass; // class for the netclient only tracer for this weapon     // was class ROClientBullet

// Tracer stuff
var() bool bUsesTracers; // true if the weapon uses tracers in it's ammo loadout
var() int TracerFrequency; // how often a tracer is loaded in.  Assume to be 1 in valueof(TracerFrequency)

replication
{
    // Variables the server will replicate to all clients
    reliable if (bNetDirty && Role == ROLE_Authority)
        ShotPacket;
}

// Here we spawn our client side effect rounds if we've received new shots
simulated function PostNetReceive()
{
    local int NewShotCount;

    super.PostNetReceive();

    if (Level.NetMode != NM_Client)
    {
        return;
    }

    NewShotCount = Class'DHShotPacking'.static.GetNewShotCount(ShotPacket, ShotPackState);

    if (NewShotCount > 0)
    {
        SpawnClientRound(ShotPacket.FirstShot);
    }

    if (NewShotCount > 1)
    {
        SpawnClientRound(ShotPacket.SecondShot);
    }
}

// Spawns a net client's own round for a shot replicated from the server.
// Tracers are spawned from the tip of the third person weapon, for anyone who doesn't see the shooter in first person.
simulated function SpawnClientRound(DHShotPacking.ShotInfo Shot)
{
    local Vector ProjectileLoc;
    local Rotator ProjectileDir;

    ProjectileLoc = Shot.ShotLocation;
    ProjectileDir = Class'DHShotPacking'.static.GetShotRotation(Shot);

    if (!bUsesTracers
        || ClientTracerClass == none
        || !Class'DHShotPacking'.static.ShouldSpawnTracer(ShotPackState, TracerFrequency))
    {
        Spawn(ClientProjectileClass,,, ProjectileLoc, ProjectileDir);

        return;
    }

    GetThirdPersonTracerStart(ProjectileLoc, ProjectileDir);
    Spawn(ClientTracerClass,,, ProjectileLoc, ProjectileDir);
}

// Adds a shot fired on the server, to be replicated to net clients.
// When bPairShots is true the shot is held until it can be sent together with the next one, otherwise it's sent on its own.
function AddShot(Vector Start, Rotator Dir, bool bPairShots)
{
    if (Class'DHShotPacking'.static.AddShot(ShotPacket, ShotPackState, Start, Dir, bPairShots))
    {
        NetUpdateTime = Level.TimeSeconds - 1.0;
    }
}

// Replicates any held shot to net clients as a single shot.
function FlushShot()
{
    if (Class'DHShotPacking'.static.FlushShot(ShotPacket, ShotPackState))
    {
        NetUpdateTime = Level.TimeSeconds - 1.0;
    }
}

defaultproperties
{
    bNetNotify=true
}
