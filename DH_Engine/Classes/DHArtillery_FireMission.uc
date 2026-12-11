//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Fires one mission of a support package at its location: a number of
// salvoes, each with one shell per gun.
//==============================================================================

class DHArtillery_FireMission extends DHArtillery
    dependson(DHArtilleryPackage);

var class<DHArtilleryShell> ShellClass;
var int GunCount;
var int SalvoCount;
var int Spread;

var int ShellCounter; // The number of shells fired so far in the current salvo.
var int SalvoCounter; // The number of salvoes fired so far.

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

// Starts the fire mission. Destroys this actor if the package has no munition to fire.
function StartFireMission(class<DHArtilleryPackage> PackageClass, DHArtilleryPackage.SBatterySettings Settings)
{
    local float Delay, MaxSalvoDuration;

    if (PackageClass == none
        || PackageClass.default.Munitions.Length == 0
        || PackageClass.default.Munitions[0] == none
        || PackageClass.default.Munitions[0].default.ShellClass == none)
    {
        Warn("Package" @ PackageClass @ "has no munition to fire.");
        Destroy();
        return;
    }

    ShellClass = PackageClass.default.Munitions[0].default.ShellClass;
    GunCount = Settings.GunCountMin + Rand(Max(0, Settings.GunCountMax - Settings.GunCountMin) + 1);
    SalvoCount = Settings.SalvoCountMin + Rand(Max(0, Settings.SalvoCountMax - Settings.SalvoCountMin) + 1);
    Spread = Settings.Spread;
    Delay = Settings.DelaySeconds * (0.85 + (FRand() * 0.3));

    // A minimum avoids setting a null timer.
    SetTimer(FMax(Delay, 1.0), false);

    // A fail-safe in case the sequence of timers is interrupted, which would leave the mission
    // live and stop the team from calling more. It lasts as long as the longest possible mission.
    MaxSalvoDuration = 1.5 * (GunCount - 1);
    LifeSpan = Delay + (20.0 * (SalvoCount - 1)) + (SalvoCount * MaxSalvoDuration) + 1.0;
}

// The mission counts as started once the first shell has been fired, so it can be cancelled
// and refunded until then.
function bool HasStarted()
{
    return ShellCounter > 0 || SalvoCounter > 0;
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

    if (IsInvalid())
    {
        if (LastSpawnedShell != none && !LastSpawnedShell.bDeleteMe)
        {
            LastSpawnedShell.Destroy();
        }

        Destroy();
        return;
    }

    if (ShellCounter < GunCount)
    {
        RandomSpread.X = Rand((2 * Spread) + 1) - Spread;
        RandomSpread.Y = Rand((2 * Spread) + 1) - Spread;

        LastSpawnedShell = Spawn(
            ShellClass,,,
            Location + vect(0.0, 0.0, 3000.0) + RandomSpread,
            Rotator(PhysicsVolume.Gravity)
            );

        if (LastSpawnedShell != none)
        {
            LastSpawnedShell.SetInstigatorController(Controller(Owner));
            ShellCounter++;
        }

        if (ShellCounter < GunCount)
        {
            // 0.05 to 1.5 seconds between shells.
            SetTimer(0.05 + (FRand() * 1.45), false);
            return;
        }

        SalvoCounter++;
    }

    if (SalvoCounter < SalvoCount)
    {
        // 10 to 20 seconds between salvoes.
        ShellCounter = 0;
        SetTimer(10.0 + (FRand() * 10.0), false);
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
