//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A kind of fire mission, such as a concentration or a smoke screen. It sets
// how many salvoes a mission fires, how often, and where each gun aims. A
// nation's doctrine lists the missions it can call.
//==============================================================================

class DHArtilleryMission extends Object
    abstract;

// How the guns' aim points are spread. Parallel and open sheaves place the guns along a line
// across the line of fire, as guns laid parallel did.
enum ESheaf
{
    SHEAF_Converged, // Every gun aims at the mark.
    SHEAF_Parallel, // The guns are one burst radius apart.
    SHEAF_Open, // The guns are two burst radii apart.
};

var localized string MenuName;
var bool bHasSheaf; // Whether the caller chooses a sheaf.
var bool bHasDuration; // Whether the caller chooses a duration instead of rounds per gun.
// Whether the guns' line runs across the observer's line of sight. Otherwise it runs across the
// line of fire, taken as coming from the team's side of the map.
var bool bIsAcrossLineOfSight;
var bool bUsesMarkedLine; // Whether the guns' line follows a line the caller marked, if they marked one.
var int MaxRoundsPerGun;
var int MinDurationSeconds;
var int MaxDurationSeconds;
var array<class<DHArtilleryMunition> > Munitions; // The munitions it can fire. Empty means any.

// Returns the sheaf a byte sent by a client stands for, or a parallel sheaf if it's out of range.
static function ESheaf GetSheaf(byte Value)
{
    local ESheaf LastSheaf;

    LastSheaf = SHEAF_Open;

    if (Value > LastSheaf)
    {
        return SHEAF_Parallel;
    }

    return ESheaf(Value);
}

// Returns whether the mission can fire one of a package's munitions.
static function bool CanFire(class<DHArtilleryPackage> PackageClass, int MunitionIndex)
{
    local int i;

    if (PackageClass == none
        || MunitionIndex < 0
        || MunitionIndex >= PackageClass.default.Munitions.Length
        || PackageClass.default.Munitions[MunitionIndex].ShellClass == none)
    {
        return false;
    }

    if (default.Munitions.Length == 0)
    {
        return true;
    }

    for (i = 0; i < default.Munitions.Length; ++i)
    {
        if (ClassIsChildOf(PackageClass.default.Munitions[MunitionIndex].MunitionClass, default.Munitions[i]))
        {
            return true;
        }
    }

    return false;
}

// Returns the number of salvoes the mission fires.
static function int GetSalvoCount(class<DHArtilleryShell> ShellClass, int RoundsPerGun, int DurationSeconds)
{
    return Clamp(RoundsPerGun, 1, default.MaxRoundsPerGun);
}

// Gets the range of times between salvoes.
static function GetSalvoInterval(class<DHArtilleryShell> ShellClass, out float MinSeconds, out float MaxSeconds)
{
    MinSeconds = 10.0;
    MaxSeconds = 20.0;
}

// Returns where a gun aims, relative to the mark. LineDirection is a unit vector along the
// guns' line.
static function Vector GetAimOffset(
    int GunIndex,
    int GunCount,
    ESheaf Sheaf,
    Vector LineDirection,
    class<DHArtilleryShell> ShellClass
    )
{
    local float Spacing;

    if (ShellClass == none)
    {
        return vect(0.0, 0.0, 0.0);
    }

    switch (Sheaf)
    {
        case SHEAF_Parallel:
            Spacing = ShellClass.default.DamageRadius;
            break;
        case SHEAF_Open:
            Spacing = 2.0 * ShellClass.default.DamageRadius;
            break;
        default:
            return vect(0.0, 0.0, 0.0);
    }

    return LineDirection * Spacing * (GunIndex - ((GunCount - 1) * 0.5));
}

defaultproperties
{
    MenuName="Fire Mission"
    MaxRoundsPerGun=5
}
