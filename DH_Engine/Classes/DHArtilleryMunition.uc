//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A kind of off-map artillery ammunition, such as HE or smoke. Each support
// package pairs the munitions it can fire with the shell its gun fires for
// each one.
//==============================================================================

class DHArtilleryMunition extends Object
    abstract;

var localized string MenuName;
var bool bIsRocket; // Whether it's fired by rocket launchers, which only rocket salvos use.
// For fuzed munitions, the average height above the ground at which shells burst, and its probable
// error. Zero bursts on impact.
var float BurstHeightMeters;
var float BurstHeightErrorMeters;
var float FailureChance; // The chance a shell's fuze fails, so it bursts on impact instead.
var float DispersionScale; // Scales the package's probable errors, for a more or less accurate round.
// The first year and month the munition was in use, or 0 for always.
var int FirstYear;
// usagi:ignore[unused-variable]
var int FirstMonth;
var bool bIgnoresDates; // Debug only, on this base class: makes every munition available whatever its date.

// Returns whether the munition is in use. One with a first date waits for levels to have a date,
// which the map data classes add.
static function bool IsAvailable()
{
    return default.FirstYear == 0 || Class'DHArtilleryMunition'.default.bIgnoresDates;
}

// Returns the height above the ground at which a shell bursts, in Unreal units, or 0 to burst on
// impact. A burst below the ground is an impact burst. Bursts are kept below the height shells
// are dropped from.
static function float GetBurstHeight()
{
    local float Meters;

    if (default.BurstHeightMeters <= 0.0 || FRand() < default.FailureChance)
    {
        return 0.0;
    }

    Meters = default.BurstHeightMeters
        + Class'DHArtillery_FireMission'.static.GetRandomError(default.BurstHeightErrorMeters);

    return FClamp(Class'DHUnits'.static.MetersToUnreal(Meters), 0.0, 2400.0);
}

defaultproperties
{
    DispersionScale=1.0
}
