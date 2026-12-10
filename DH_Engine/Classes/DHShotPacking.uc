//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Helpers for high rate of fire weapons that replicate their shots to net clients in packed pairs, instead of replicating
// every bullet actor. The server spawns bullets that don't replicate & adds each shot to a replicated ShotPacket.
// Net clients spawn their own bullets from each new packet they receive.
// The actor that replicates the shots (e.g. a weapon attachment or vehicle weapon) declares its own ShotPacket & ShotPackState.
//==============================================================================

class DHShotPacking extends Object
    abstract;

// Packet counts from this value up signal a single shot, lower values a pair of shots.
const SINGLE_SHOT_COUNT = 254;

// A shot's start location & direction.
struct ShotInfo
{
    var Vector ShotLocation;
    var int ShotRotation; // pitch & yaw packed into one integer
};

// The shots sent to net clients in one replicated update.
struct ShotPacket
{
    var ShotInfo FirstShot;
    var ShotInfo SecondShot;
    var byte Count; // changes with every packet, so net clients know when they've received a new one
};

// Non-replicated state used to build packets on a server & read them on a net client.
struct ShotPackState
{
    var ShotInfo HeldShot; // server: a shot waiting to be paired with the next one
    var bool bHasHeldShot;
    var byte ReceivedCount; // net client: the count of the last packet received
    var bool bHasReceivedPacket;
    var byte TracerCounter; // net client: shots since the last tracer
};

// Adds a shot fired on the server, returning true if the packet has changed & needs to be replicated.
// When bPairShots is true the shot is held until it can be sent together with the next one, otherwise it's sent on its own.
static function bool AddShot(
    out ShotPacket Packet,
    out ShotPackState PackState,
    Vector Start,
    Rotator Dir,
    bool bPairShots
    )
{
    if (!PackState.bHasHeldShot)
    {
        PackState.HeldShot = MakeShotInfo(Start, Dir);
        PackState.bHasHeldShot = true;

        return !bPairShots && FlushShot(Packet, PackState);
    }

    Packet.FirstShot = PackState.HeldShot;
    Packet.SecondShot = MakeShotInfo(Start, Dir);
    PackState.bHasHeldShot = false;

    if (Packet.Count < SINGLE_SHOT_COUNT - 1)
    {
        Packet.Count++;
    }
    else
    {
        Packet.Count = 1;
    }

    return true;
}

// Puts any held shot in the packet as a single shot, returning true if the packet has changed & needs to be replicated.
static function bool FlushShot(out ShotPacket Packet, out ShotPackState PackState)
{
    if (!PackState.bHasHeldShot)
    {
        return false;
    }

    Packet.FirstShot = PackState.HeldShot;
    PackState.bHasHeldShot = false;

    // Toggle between the two single shot counts, so net clients always see a change.
    if (Packet.Count == SINGLE_SHOT_COUNT)
    {
        Packet.Count = SINGLE_SHOT_COUNT + 1;
    }
    else
    {
        Packet.Count = SINGLE_SHOT_COUNT;
    }

    return true;
}

// Called by a net client after receiving replicated properties. Returns how many new shots the packet holds (0, 1 or 2).
// The first packet received is ignored, as it arrives with the actor's initial replication & holds old shots.
static function int GetNewShotCount(ShotPacket Packet, out ShotPackState PackState)
{
    if (PackState.bHasReceivedPacket && Packet.Count == PackState.ReceivedCount)
    {
        return 0;
    }

    PackState.ReceivedCount = Packet.Count;

    if (!PackState.bHasReceivedPacket)
    {
        PackState.bHasReceivedPacket = true;

        return 0;
    }

    if (Packet.Count >= SINGLE_SHOT_COUNT)
    {
        return 1;
    }

    return 2;
}

// Counts a shot spawned on a net client & returns true if it should be a tracer.
static function bool ShouldSpawnTracer(out ShotPackState PackState, int TracerFrequency)
{
    if (TracerFrequency <= 0 || ++PackState.TracerCounter < TracerFrequency)
    {
        return false;
    }

    PackState.TracerCounter = 0;

    return true;
}

// Makes a shot from a start location & direction. Roll isn't needed, so pitch & yaw are packed into one integer.
static function ShotInfo MakeShotInfo(Vector Start, Rotator Dir)
{
    local ShotInfo Shot;

    Shot.ShotLocation = Start;
    Shot.ShotRotation = ((Dir.Pitch << 16) & 0xFFFF0000) | (Dir.Yaw & 0xFFFF);

    return Shot;
}

// Unpacks a shot's direction.
static function Rotator GetShotRotation(ShotInfo Shot)
{
    local Rotator Dir;

    Dir.Pitch = (Shot.ShotRotation >> 16) & 0xFFFF;
    Dir.Yaw = Shot.ShotRotation & 0xFFFF;

    return Dir;
}
