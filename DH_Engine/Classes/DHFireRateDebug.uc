//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// TEMP: fire rate debugging for infantry & vehicle automatic weapons, for testing rates of fire. Remove when testing is done.
// Turned on per player with the DebugFireRate exec. Shots are measured where they're fired (the server in multiplayer).
// Each shot is written to the log & a summary of each burst is also sent to the shooter's console.
// All times & rates are reported in real time, measured both by game time (scaled by TimeDilation) & by the system clock.
//==============================================================================

class DHFireRateDebug extends Object
    abstract;

// A gap between shots longer than this many fire intervals ends a burst that never got a cease fire.
const BURST_GAP_INTERVALS = 3.0;

// Fire rate statistics for the current burst, kept by the firing weapon.
struct FireRateLog
{
    var Controller Shooter; // receives the burst summary in their console
    var string WeaponName;
    var float FireInterval; // nominal time between shots (game seconds)
    var string LateLabel; // what the late time means for this weapon, e.g. "lost" or "carried"
    var bool bAltFire;
    var int ShotCount;
    var float RateStartTime; // game time of the 2nd shot, where rate measurement starts
    var int RateStartClockMs; // system clock time of the 2nd shot
    var float LastShotTime; // game time of the last shot
    var int LastShotClockMs; // system clock time of the last shot
    var float MinInterval; // shortest gap between shots (game seconds, from the 3rd shot)
    var float MaxInterval; // longest gap between shots (game seconds, from the 3rd shot)
    var int LateShotCount; // shots fired later than they were due
    var float LateTime; // total lateness (game seconds)
};

// Returns true if fire rate debugging is turned on for this controller.
static function bool IsEnabled(Controller C)
{
    local DHPlayer PC;

    PC = DHPlayer(C);

    return PC != none && PC.bDebugFireRate;
}

// Logs a shot & updates the burst's statistics. A burst is ended first if this shot doesn't belong to it.
// FireInterval is the nominal time between shots in game seconds. LateBy is how late the shot was in game seconds.
static function LogShot(
    LevelInfo Level,
    out FireRateLog FRL,
    Controller Shooter,
    string WeaponName,
    float FireInterval,
    float LateBy,
    string LateLabel,
    optional bool bAltFire
    )
{
    local float Interval;
    local int ClockMs;

    if (Level == none)
    {
        return;
    }

    if (FRL.ShotCount > 0
        && (bAltFire != FRL.bAltFire
            || WeaponName != FRL.WeaponName
            || Level.TimeSeconds - FRL.LastShotTime > FMax(FireInterval, FRL.FireInterval) * BURST_GAP_INTERVALS))
    {
        LogBurst(Level, FRL);
    }

    ClockMs = GetClockMs(Level);

    if (FRL.ShotCount == 0)
    {
        FRL.Shooter = Shooter;
        FRL.WeaponName = WeaponName;
        FRL.FireInterval = FireInterval;
        FRL.LateLabel = LateLabel;
        FRL.bAltFire = bAltFire;
    }
    else
    {
        Interval = Level.TimeSeconds - FRL.LastShotTime;
    }

    FRL.ShotCount++;

    // The rate is measured from the 2nd shot, so the 1st shot's tick timing doesn't skew short bursts.
    if (FRL.ShotCount <= 2)
    {
        FRL.RateStartTime = Level.TimeSeconds;
        FRL.RateStartClockMs = ClockMs;
    }
    else
    {
        if (FRL.MinInterval == 0.0 || Interval < FRL.MinInterval)
        {
            FRL.MinInterval = Interval;
        }

        FRL.MaxInterval = FMax(FRL.MaxInterval, Interval);
    }

    if (FRL.ShotCount > 1 && LateBy > 0.0)
    {
        FRL.LateShotCount++;
        FRL.LateTime += LateBy;
    }
    else
    {
        LateBy = 0.0;
    }

    FRL.LastShotTime = Level.TimeSeconds;
    FRL.LastShotClockMs = ClockMs;

    Log(
        "FireRateLog:" @ GetShooterName(FRL) @ WeaponName @ "alt=" $ bAltFire @ "shot" @ FRL.ShotCount @ "dt="
            $ FormatMs(Interval / Level.TimeDilation) @ LateLabel $ "=" $ FormatMs(LateBy / Level.TimeDilation)
        );
}

// Logs a summary of the current burst, with its measured rates of fire, sends it to the shooter's console & resets the burst.
static function LogBurst(LevelInfo Level, out FireRateLog FRL)
{
    local string Summary;
    local int Intervals, ClockDurationMs;
    local float NominalRpm, ClockRpm, GameTimeRpm, GameTimeDuration;

    if (Level == none || FRL.ShotCount == 0)
    {
        return;
    }

    if (FRL.FireInterval > 0.0)
    {
        NominalRpm = 60.0 * Level.TimeDilation / FRL.FireInterval;
    }

    Summary = "FireRateLog:" @ FRL.WeaponName @ "alt=" $ FRL.bAltFire @ "burst=" $ FRL.ShotCount @ "nominal="
        $ int(NominalRpm + 0.5) $ "rpm";

    Intervals = FRL.ShotCount - 2;

    if (Intervals > 0)
    {
        ClockDurationMs = FRL.LastShotClockMs - FRL.RateStartClockMs;

        if (ClockDurationMs < 0)
        {
            ClockDurationMs += 86400000; // the system clock passed midnight
        }

        GameTimeDuration = (FRL.LastShotTime - FRL.RateStartTime) / Level.TimeDilation;

        if (GameTimeDuration > 0.0)
        {
            GameTimeRpm = Intervals / GameTimeDuration * 60.0;

            Summary = Summary @ "gametime=" $ int(GameTimeRpm + 0.5) $ "rpm" @ FormatPercent(GameTimeRpm, NominalRpm);
        }

        if (ClockDurationMs > 0)
        {
            ClockRpm = Intervals / (ClockDurationMs / 1000.0) * 60.0;

            Summary = Summary @ "clock=" $ int(ClockRpm + 0.5) $ "rpm" @ FormatPercent(ClockRpm, NominalRpm);
        }

        Summary = Summary @ "interval min/avg/max=" $ FormatMs(FRL.MinInterval / Level.TimeDilation) $ "/"
            $ FormatMs(GameTimeDuration / Intervals) $ "/" $ FormatMs(FRL.MaxInterval / Level.TimeDilation);
    }
    else
    {
        Summary = Summary @ "(3+ shots needed to measure rate)";
    }

    Summary = Summary @ FRL.LateLabel $ "=" $ FRL.LateShotCount @ "shots/"
        $ FormatMs(FRL.LateTime / Level.TimeDilation);

    Log(Summary @ "shooter=" $ GetShooterName(FRL));

    if (PlayerController(FRL.Shooter) != none)
    {
        PlayerController(FRL.Shooter).ClientMessage(Summary);
    }

    FRL.ShotCount = 0;
    FRL.MinInterval = 0.0;
    FRL.MaxInterval = 0.0;
    FRL.LateShotCount = 0;
    FRL.LateTime = 0.0;
}

// Returns the shooter's name for the log, so shots from several players on a server can be told apart.
static function string GetShooterName(FireRateLog FRL)
{
    if (FRL.Shooter != none && FRL.Shooter.PlayerReplicationInfo != none)
    {
        return FRL.Shooter.PlayerReplicationInfo.PlayerName;
    }

    return "Unknown";
}

// Returns the system clock time of the current tick, in milliseconds since midnight.
static function int GetClockMs(LevelInfo Level)
{
    return ((Level.Hour * 60 + Level.Minute) * 60 + Level.Second) * 1000 + Level.Millisecond;
}

// Formats a time in seconds as whole milliseconds, e.g. 0.0634 is "63ms".
static function string FormatMs(float Seconds)
{
    return int(Seconds * 1000.0 + 0.5) $ "ms";
}

// Formats how far a measured rate is from the nominal rate, e.g. "(+1.5%)".
static function string FormatPercent(float Rpm, float NominalRpm)
{
    local int Tenths;
    local string Sign;

    if (NominalRpm <= 0.0)
    {
        return "";
    }

    Tenths = int(Abs(Rpm - NominalRpm) / NominalRpm * 1000.0 + 0.5);

    if (Rpm < NominalRpm)
    {
        Sign = "-";
    }
    else
    {
        Sign = "+";
    }

    return "(" $ Sign $ (Tenths / 10) $ "." $ (Tenths % 10) $ "%)";
}
