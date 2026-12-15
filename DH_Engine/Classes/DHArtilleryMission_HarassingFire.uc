//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Slow, irregular fire for a chosen duration, to keep the enemy's heads down
// and deny them an area: single guns fire one shell at a time, at random
// intervals, on random points around the mark.
//==============================================================================

class DHArtilleryMission_HarassingFire extends DHArtilleryMission
    abstract;

var float TargetRadiusMeters; // How far from the mark the shells are aimed.

// One shell for each average interval of the duration.
static function int GetSalvoCount(class<DHArtilleryShell> ShellClass, int RoundsPerGun, int DurationSeconds)
{
    local float MinSeconds, MaxSeconds;

    GetSalvoInterval(ShellClass, MinSeconds, MaxSeconds);

    return Max(1, int(ClampAmount(DurationSeconds) / ((MinSeconds + MaxSeconds) * 0.5)));
}

// One gun fires at a time.
static function int GetSalvoGunCount(int GunCount)
{
    return 1;
}

static function GetSalvoInterval(class<DHArtilleryShell> ShellClass, out float MinSeconds, out float MaxSeconds)
{
    MinSeconds = 15.0;
    MaxSeconds = 45.0;
}

// Each shell aims at a random point within the target radius, whatever the sheaf.
static function Vector GetAimOffset(
    int GunIndex,
    int GunCount,
    int SalvoIndex,
    float GunSpacing,
    Vector LineDirection,
    Vector AdvanceDirection,
    class<DHArtilleryShell> ShellClass
    )
{
    local Vector Offset;
    local float Angle;

    Angle = 2.0 * Pi * FRand();
    Offset.X = Cos(Angle);
    Offset.Y = Sin(Angle);

    // The square root spreads the points evenly over the area, rather than bunching them in the middle.
    return Offset * Class'DHUnits'.static.MetersToUnreal(default.TargetRadiusMeters) * Sqrt(FRand());
}

defaultproperties
{
    MenuName="Harassing Fire"
    bHasDuration=true
    AmountChoices(0)=120
    AmountChoices(1)=240
    AmountChoices(2)=360
    TargetRadiusMeters=50.0
    Munitions(0)=Class'DHArtilleryMunition_HE'
    Munitions(1)=Class'DHArtilleryMunition_WP'
}
