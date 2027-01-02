//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// One battery's salvo of a fire mission, from when its guns fire until their
// shells arrive. It reaches clients once, as its guns fire, shows their launch
// on the local player's horizon, and plays their firing sound when it would
// reach them. The server's
// copy then spawns each shell a little before it lands, so shells already
// fired land even if the mission is cancelled.
//==============================================================================

class DHArtilleryVolley extends Actor
    notplaceable;

// A shot of the volley, as its fire mission aimed it: when its shell spawns, where it starts its
// flight, and the height its fuze bursts it at. A shell that can't start there starts at
// FallbackLocation, coming straight down.
struct SShot
{
    var float SpawnTime;
    var Vector StartLocation;
    var Rotator StartRotation;
    var Vector FallbackLocation;
    var float BurstHeight;
};

var class<DHArtilleryShell> ShellClass;
// Where the battery stands from the mark, as a yaw, and its range in metres.
var int GunYaw;
var float GunRangeMeters;
// When the battery's first and last shots fire, in seconds after the volley spawns, and how many
// it fires.
var float FirstShotSeconds;
var float LastShotSeconds;
var byte ShotCount;

var array<SShot> Shots;
var int NextShotIndex;
var float FlightSeconds;
var Controller InstigatorController;
// The salvo the volley belongs to, and the time from it to the mission's next salvo, so the mission
// can show its progress as its shells arrive.
var int SalvoIndex;
var float NextSalvoSeconds;
var bool bHasPlayedFireSounds;

// The firing sound plays this far from the listener, in the direction of the guns, so it comes from
// where the guns are whatever the listener's distance to them. Guns that fire together, from about
// the same direction, play it once: no two firing sounds from within FireSoundDegrees of each other
// start within FireSoundInterval seconds. Staggered shots each play their own.
var float FireSoundMeters;
var float FireSoundInterval;
var float FireSoundDegrees;
var float SoundMetersPerSecond;
// When recent firing sounds play, and the yaw they come from. Shared by all volleys, through the default.
var float FireSoundTimes[16];
var int FireSoundYaws[16];

// The guns' launch effects, shown in the local player's sky zone so they show past the map's fog,
// toward the guns and LaunchElevationDegrees above the horizon, SkyDistanceFraction of the way to the
// sky zone's wall. Rockets launch LaunchClimbDegrees above level, and no volley shows more than
// MaxLaunchEffects.
var float LaunchElevationDegrees;
var float SkyDistanceFraction;
var float MaxSkyDistance; // In Unreal units, for a sky zone whose wall isn't found.
var float LaunchClimbDegrees;
var int MaxLaunchEffects;
// How far each gun or launcher may sit from its even place along the front, as a fraction of the
// spacing between them, and how far a rocket's flight may turn from the battery's, to the side and
// in climb. A turn to the side shows as a lean, so it's kept small.
var float LaunchPositionJitter;
var float LaunchYawSpreadDegrees;
var float LaunchPitchSpreadDegrees;
// Where the launch effects show in the sky zone, how much they are scaled for the guns' distance,
// the way across the battery's front and the way rockets fly there, and when each effect is due.
var Vector LaunchLocation;
var float LaunchViewScale;
var Vector LaunchAcross;
var Vector LaunchFlightDirection;
var array<float> LaunchTimes;

replication
{
    reliable if (bNetInitial && Role == ROLE_Authority)
        ShellClass, GunYaw, GunRangeMeters, FirstShotSeconds, LastShotSeconds, ShotCount;
}

// Returns how long sound takes to travel a distance in metres.
static function float GetSoundSeconds(float Meters)
{
    return Meters / FMax(1.0, default.SoundMetersPerSecond);
}

// Adds a shot that fires a number of seconds after the volley spawns. Shots are added in the order
// they fire.
function AddShot(
    float FireSeconds,
    Vector StartLocation,
    Rotator StartRotation,
    Vector FallbackLocation,
    float BurstHeight
    )
{
    local SShot Shot;

    if (ShellClass == none)
    {
        return;
    }

    if (Shots.Length == 0)
    {
        FirstShotSeconds = FireSeconds;
    }

    LastShotSeconds = FireSeconds;
    ShotCount = Min(255, Shots.Length + 1);
    Shot.SpawnTime = Level.TimeSeconds + FMax(0.0, FireSeconds + FlightSeconds - ShellClass.static.GetArrivalSeconds());
    Shot.StartLocation = StartLocation;
    Shot.StartRotation = StartRotation;
    Shot.FallbackLocation = FallbackLocation;
    Shot.BurstHeight = BurstHeight;
    Shots[Shots.Length] = Shot;
}

// Starts waiting for the first shell, once every shot is added. A volley without shots ends.
function StartFlight()
{
    if (Shots.Length == 0)
    {
        Destroy();
        return;
    }

    LifeSpan = Shots[Shots.Length - 1].SpawnTime - Level.TimeSeconds + 2.0;
    SetTimer(FMax(0.01, Shots[0].SpawnTime - Level.TimeSeconds), false);
}

// Spawns the shells that are due, then waits for the next one, or ends after the last.
function Timer()
{
    while (NextShotIndex < Shots.Length && Shots[NextShotIndex].SpawnTime <= Level.TimeSeconds + 0.01)
    {
        SpawnShell(Shots[NextShotIndex]);
        NextShotIndex++;

        if (NextShotIndex == 1 && DHArtillery_FireMission(Owner) != none)
        {
            DHArtillery_FireMission(Owner).OnSalvoArriving(SalvoIndex, NextSalvoSeconds);
        }
    }

    if (NextShotIndex >= Shots.Length)
    {
        Destroy();
        return;
    }

    SetTimer(FMax(0.01, Shots[NextShotIndex].SpawnTime - Level.TimeSeconds), false);
}

// Spawns a shot's shell along its trajectory, or straight down if it can't start there, such as
// inside a hill. The requester is set as the shell's instigator rather than its owner, so the shell
// isn't always relevant to them.
function SpawnShell(SShot Shot)
{
    local DHArtilleryShell Shell;

    Shell = Spawn(ShellClass,,, Shot.StartLocation, Shot.StartRotation);

    if (Shell == none)
    {
        Shell = Spawn(ShellClass,,, Shot.FallbackLocation, Rotator(PhysicsVolume.Gravity));
    }

    if (Shell != none)
    {
        Shell.SetInstigatorController(InstigatorController);
        Shell.BurstHeight = Shot.BurstHeight;
    }
}

// On its first tick, when its replicated values have arrived, the volley plays its firing sounds.
simulated function Tick(float DeltaTime)
{
    super.Tick(DeltaTime);

    if (!bHasPlayedFireSounds)
    {
        bHasPlayedFireSounds = true;
        PlayFireSounds();
    }

    ShowDueLaunchEffects();
}

// Plays each shot's firing sound for the local player, from the direction of the battery, when the
// sound of the gun firing would reach them, and shows its launch on their horizon as it fires. The
// first and last shots fire when the battery fired them, and those between at random times between
// them.
simulated function PlayFireSounds()
{
    local PlayerController PC;
    local Vector GunDirection, SoundLocation;
    local float SoundSeconds, ShotSeconds;
    local int i, LaunchStep;
    local bool bShowsLaunch;

    if (Level.NetMode == NM_DedicatedServer || ShellClass == none || ShellClass.default.DistantSound == none)
    {
        return;
    }

    PC = Level.GetLocalPlayerController();

    if (PC == none || PC.ViewTarget == none)
    {
        return;
    }

    GunDirection = Location
        + (Vector(rot(0, 1, 0) * GunYaw) * Class'DHUnits'.static.MetersToUnreal(GunRangeMeters))
        - PC.ViewTarget.Location;
    GunDirection.Z = 0.0;
    SoundSeconds = GetSoundSeconds(
        FMax(0.0, Class'DHUnits'.static.UnrealToMeters(VSize(GunDirection)) - FireSoundMeters)
        );
    SoundLocation = PC.ViewTarget.Location;

    if (VSize(GunDirection) > 0.01)
    {
        SoundLocation += Normal(GunDirection) * Class'DHUnits'.static.MetersToUnreal(FireSoundMeters);
    }

    bShowsLaunch = SetUpLaunchEffects(PC, GunDirection);
    LaunchStep = Max(1, (ShotCount + MaxLaunchEffects - 1) / Max(1, MaxLaunchEffects));

    for (i = 0; i < ShotCount; ++i)
    {
        ShotSeconds = RandRange(FirstShotSeconds, LastShotSeconds);

        if (i == 0)
        {
            ShotSeconds = FirstShotSeconds;
        }
        else if (i == ShotCount - 1)
        {
            ShotSeconds = LastShotSeconds;
        }

        PlayFireSound(SoundLocation, ShotSeconds + SoundSeconds, Rotator(GunDirection).Yaw);

        if (bShowsLaunch && i % LaunchStep == 0)
        {
            LaunchTimes[LaunchTimes.Length] = Level.TimeSeconds + ShotSeconds;
        }
    }

    // The volley lives until its last launch shows, which on a client is sooner than its default.
    if (LaunchTimes.Length > 0)
    {
        LifeSpan = FMax(LifeSpan, LastShotSeconds + 1.0);
    }
}

// Works out where the guns' launch effects show in the local player's sky zone, given the way to
// the guns from them, level. Returns false if they have no sky zone or the shell has no effect.
simulated function bool SetUpLaunchEffects(PlayerController PC, Vector GunDirection)
{
    local SkyZoneInfo SkyZone;
    local Vector Direction, Flight, HitLocation, HitNormal;
    local float SkyDistance, Angle;

    if (ShellClass.default.LaunchEffectClass == none
        || PC == none
        || PC.ViewTarget == none
        || PC.ViewTarget.Region.Zone == none
        || VSize(GunDirection) < 1.0)
    {
        return false;
    }

    SkyZone = PC.ViewTarget.Region.Zone.SkyZone;

    if (SkyZone == none)
    {
        return false;
    }

    // The sky zone is drawn as if its own location were the viewer's, turned by its rotation.
    Angle = LaunchElevationDegrees * Pi / 180.0;
    Direction = ((Normal(GunDirection) * Cos(Angle)) + (vect(0.0, 0.0, 1.0) * Sin(Angle))) >> SkyZone.Rotation;
    SkyDistance = MaxSkyDistance;

    if (Trace(HitLocation, HitNormal, SkyZone.Location + (Direction * MaxSkyDistance), SkyZone.Location, false) != none)
    {
        SkyDistance = VSize(HitLocation - SkyZone.Location);
    }

    SkyDistance *= SkyDistanceFraction;
    LaunchLocation = SkyZone.Location + (Direction * SkyDistance);
    LaunchViewScale = ShellClass.default.LaunchEffectScale * SkyDistance / VSize(GunDirection);
    LaunchAcross = Normal(Direction cross vect(0.0, 0.0, 1.0));

    // Rockets fly from the battery toward the mark.
    Angle = LaunchClimbDegrees * Pi / 180.0;
    Flight = -Vector(rot(0, 1, 0) * GunYaw);
    LaunchFlightDirection = ((Flight * Cos(Angle)) + (vect(0.0, 0.0, 1.0) * Sin(Angle))) >> SkyZone.Rotation;

    return true;
}

// Shows the launch effects that are due, each from one of the battery's guns or launchers along its front.
simulated function ShowDueLaunchEffects()
{
    local DHArtilleryLaunchEffect Effect;
    local Vector EffectLocation;
    local Vector FlightDirection;
    local float Offset;
    local int i, Position, PositionCount;

    for (i = LaunchTimes.Length - 1; i >= 0; --i)
    {
        if (LaunchTimes[i] > Level.TimeSeconds)
        {
            continue;
        }

        LaunchTimes.Remove(i, 1);
        PositionCount = Max(1, ShellClass.default.LaunchPositionCount);
        Position = Rand(PositionCount);
        Offset = ((Position + 0.5 + (LaunchPositionJitter * GetPositionNoise(Position))) / PositionCount) - 0.5;
        Offset = (Offset * ShellClass.default.LaunchFrontageMeters)
            + (RandRange(-0.5, 0.5) * ShellClass.default.LaunchPositionSpreadMeters);
        EffectLocation = LaunchLocation
            + (LaunchAcross * Class'DHUnits'.static.MetersToUnreal(Offset) * LaunchViewScale);
        // It isn't turned, so its smoke spreads level with the ground.
        Effect = Spawn(ShellClass.default.LaunchEffectClass,,, EffectLocation, rot(0, 0, 0));

        if (Effect != none)
        {
            FlightDirection = Normal(
                LaunchFlightDirection
                    + (LaunchAcross * RandRange(-1.0, 1.0) * Sin(LaunchYawSpreadDegrees * Pi / 180.0))
                    + (vect(0.0, 0.0, 1.0) * RandRange(-1.0, 1.0) * Sin(LaunchPitchSpreadDegrees * Pi / 180.0))
                );
            Effect.SetView(FlightDirection, LaunchViewScale);
        }
    }
}

// Returns a number from -1 to 1 for a gun or launcher, the same for each of the battery's volleys,
// so its place along the front stays put from salvo to salvo.
simulated function float GetPositionNoise(int Position)
{
    local float Noise;

    Noise = Abs(Sin((GunYaw * 0.0137) + (Position * 12.9898))) * 43758.5453;

    return (2.0 * (Noise - int(Noise))) - 1.0;
}

// Plays the firing sound at a location after a delay, unless another plays from about the same
// direction at about the same time.
simulated function PlayFireSound(Vector SoundLocation, float Delay, int Yaw)
{
    local DHArtilleryOverheadWhiz FireSound;

    if (!ClaimFireSound(Level.TimeSeconds + Delay, Yaw))
    {
        return;
    }

    FireSound = Spawn(Class'DHArtilleryOverheadWhiz',,, SoundLocation);

    if (FireSound != none)
    {
        FireSound.WhizSound = ShellClass.default.DistantSound;
        FireSound.WhizRadius = 50000.0;
        FireSound.LifeSpan = Delay + ShellClass.default.DistantSoundSeconds + 1.0;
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
        Time = Class'DHArtilleryVolley'.default.FireSoundTimes[i];

        // A new map starts its clock again, so a time from the last one is left to be replaced.
        if (Time > Level.TimeSeconds + 300.0)
        {
            Time = -1.0;
        }
        else
        {
            YawDifference = Abs(((Yaw - Class'DHArtilleryVolley'.default.FireSoundYaws[i]) & 65535) - 32768);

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

    Class'DHArtilleryVolley'.default.FireSoundTimes[Oldest] = PlayTime;
    Class'DHArtilleryVolley'.default.FireSoundYaws[Oldest] = Yaw;

    return true;
}

// A new round ends the volley, with its shells.
function Reset()
{
    Destroy();
}

defaultproperties
{
    DrawType=DT_None
    RemoteRole=ROLE_SimulatedProxy
    bNetTemporary=true
    bAlwaysRelevant=true
    bSkipActorPropertyReplication=true
    NetPriority=3.0
    LifeSpan=2.0
    FireSoundMeters=400.0
    FireSoundInterval=0.35
    FireSoundDegrees=2.0
    SoundMetersPerSecond=343.0
    LaunchElevationDegrees=0.5
    SkyDistanceFraction=0.8
    MaxSkyDistance=20000.0
    LaunchClimbDegrees=45.0
    MaxLaunchEffects=12
    LaunchPositionJitter=0.35
    LaunchYawSpreadDegrees=2.0
    LaunchPitchSpreadDegrees=6.0
}
