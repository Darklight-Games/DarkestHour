//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Fires one mission of a support package at its location: salvoes of one
// shell per gun, until the mission's shells are spent.
//==============================================================================

class DHArtillery_FireMission extends DHArtillery
    dependson(DHArtilleryMission);

var class<DHArtilleryShell> ShellClass;
var class<DHArtilleryMission> MissionClass;
var DHArtilleryMission.ESheaf Sheaf;
var Vector LineDirection; // A unit vector along the guns' line.
var int GunCount;
var int RoundCount; // The shells the mission fires.
var int Spread;

var int ShellCounter; // The number of shells fired so far in the current salvo.
var int RoundsFired; // The number of shells fired so far in the mission.

var DHArtilleryShell LastSpawnedShell;

var DHGameReplicationInfo GRI;

function PostBeginPlay()
{
    super.PostBeginPlay();

    if (Level.Game != none)
    {
        GRI = DHGameReplicationInfo(Level.Game.GameReplicationInfo);
    }

    if (GRI == none)
    {
        Destroy();
    }
}

// Starts a requested fire mission of a number of shells. Destroys this actor if the mission
// can't fire the requested munition.
function StartFireMission(
    DHArtilleryRequest Request,
    class<DHArtilleryPackage> PackageClass,
    int NewRoundCount,
    int NewSpread,
    int DelaySeconds
    )
{
    local float Delay, MaxSalvoDuration, MinInterval, MaxInterval;
    local int SalvoCount;
    local Vector FireFromLocation;

    if (Request == none
        || Request.MissionClass == none
        || !Request.MissionClass.static.CanFire(PackageClass, Request.MunitionIndex))
    {
        Warn("Package" @ PackageClass @ "can't fire the requested mission.");
        Destroy();
        return;
    }

    ShellClass = PackageClass.default.Munitions[Request.MunitionIndex].ShellClass;
    MissionClass = Request.MissionClass;
    Sheaf = Request.Sheaf;
    GunCount = Max(1, PackageClass.default.GunCount);
    RoundCount = Max(1, NewRoundCount);
    SalvoCount = (RoundCount + GunCount - 1) / GunCount;
    Spread = NewSpread;
    Delay = DelaySeconds * (0.85 + (FRand() * 0.3));

    // The guns' line runs across the line of fire, taken as coming from the team's side of the
    // map, or across the observer's line of sight if the mission asks for it or the team's side
    // is unknown. Failing both, it runs in a random direction.
    if ((MissionClass.default.bIsAcrossLineOfSight
            || !GRI.GetTeamSideLocation(TeamIndex, FireFromLocation)
            || !GetLineAcross(FireFromLocation, LineDirection))
        && !GetLineAcross(Request.ObserverLocation, LineDirection))
    {
        LineDirection = Vector(RotRand());
        LineDirection.Z = 0.0;
        LineDirection = Normal(LineDirection);
    }

    // A minimum avoids setting a null timer.
    SetTimer(FMax(Delay, 1.0), false);

    // A fail-safe in case the sequence of timers is interrupted, which would leave the mission
    // live and stop the team from calling more. It lasts as long as the longest possible mission.
    MissionClass.static.GetSalvoInterval(ShellClass, MinInterval, MaxInterval);
    MaxSalvoDuration = 1.5 * (GunCount - 1);
    LifeSpan = Delay + (MaxInterval * (SalvoCount - 1)) + (SalvoCount * MaxSalvoDuration) + 1.0;
}

// Gets a unit vector across the line from a location to the mark. Returns false if the location
// is unknown (zero) or on the mark.
function bool GetLineAcross(Vector FromLocation, out Vector Direction)
{
    local Vector LineOfFire;

    if (FromLocation == vect(0.0, 0.0, 0.0))
    {
        return false;
    }

    LineOfFire = Location - FromLocation;
    LineOfFire.Z = 0.0;

    if (VSize(LineOfFire) < 1.0)
    {
        return false;
    }

    Direction = Normal(LineOfFire) cross vect(0.0, 0.0, 1.0);

    return true;
}

// The mission counts as started once the first shell has been fired.
function bool HasStarted()
{
    return RoundsFired > 0;
}

// A cancelled mission refunds the shells it hasn't fired.
function int GetRefundCount()
{
    return Clamp(UsedCount - RoundsFired, 0, UsedCount);
}

// Removes the team's ongoing barrage marker when the mission ends.
function Destroyed()
{
    LastSpawnedShell = none;

    if (GRI != none)
    {
        GRI.InvalidateOngoingBarrageMarker(TeamIndex);
    }
}

// Returns whether the mission must stop: the requester has left or changed team, the round
// is over, or the target is now in a no-artillery volume.
function bool IsInvalid()
{
    local DHVolumeTest VT;
    local bool bIsInNoArtyVolume;

    if (Controller(Owner) == none
        || Controller(Owner).GetTeamNum() != TeamIndex
        || ROTeamGame(Level.Game) == none
        || !ROTeamGame(Level.Game).IsInState('RoundInPlay'))
    {
        return true;
    }

    VT = Spawn(Class'DHVolumeTest', self,, Location);

    if (VT == none)
    {
        return false;
    }

    bIsInNoArtyVolume = VT.DHIsInNoArtyVolume(GRI);
    VT.Destroy();

    if (bIsInNoArtyVolume && PlayerController(Owner) != none)
    {
        PlayerController(Owner).ReceiveLocalizedMessage(Class'ROArtilleryMsg', 5); // Not a valid artillery target.
    }

    return bIsInNoArtyVolume;
}

// Fires the next shell, then sets the timer for the shell after it, or for the next salvo.
// Shells are spawned about 50 m above the target. The requester is set as the shell's
// instigator rather than its owner, so the shell isn't always relevant to them.
function Timer()
{
    local Vector RandomSpread;
    local float MinInterval, MaxInterval;

    if (IsInvalid())
    {
        if (LastSpawnedShell != none && !LastSpawnedShell.bDeleteMe)
        {
            LastSpawnedShell.Destroy();
        }

        Destroy();
        return;
    }

    if (ShellCounter < GunCount && RoundsFired < RoundCount)
    {
        RandomSpread.X = Rand((2 * Spread) + 1) - Spread;
        RandomSpread.Y = Rand((2 * Spread) + 1) - Spread;

        LastSpawnedShell = Spawn(
            ShellClass,,,
            Location
                + vect(0.0, 0.0, 3000.0)
                + RandomSpread
                + MissionClass.static.GetAimOffset(ShellCounter, GunCount, Sheaf, LineDirection, ShellClass),
            Rotator(PhysicsVolume.Gravity)
            );

        if (LastSpawnedShell != none)
        {
            LastSpawnedShell.SetInstigatorController(Controller(Owner));
        }

        // A shell that fails to spawn still counts, so the mission always ends.
        ShellCounter++;
        RoundsFired++;

        if (ShellCounter < GunCount && RoundsFired < RoundCount)
        {
            // 0.05 to 1.5 seconds between shells.
            SetTimer(0.05 + (FRand() * 1.45), false);
            return;
        }
    }

    if (RoundsFired < RoundCount)
    {
        ShellCounter = 0;
        MissionClass.static.GetSalvoInterval(ShellClass, MinInterval, MaxInterval);
        SetTimer(FMax(MinInterval + (FRand() * (MaxInterval - MinInterval)), 0.1), false);
    }
    else
    {
        Destroy();
    }
}

defaultproperties
{
    ActiveArtilleryMarkerClass=Class'DHMapMarker_OngoingBarrage'
    ArtilleryType=ArtyType_Barrage
}
