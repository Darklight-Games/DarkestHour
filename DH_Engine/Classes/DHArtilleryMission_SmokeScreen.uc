//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Holds a smoke screen for a chosen duration. Each gun keeps one aim point,
// along a line across the observer's line of sight, and fires on it again
// before its smoke clears. DH has no wind, so the line stands in for smoke
// laid upwind and drifting across the area.
//==============================================================================

class DHArtilleryMission_SmokeScreen extends DHArtilleryMission
    abstract;

var float PointSpacing; // The distance between aim points, in Unreal units.
var float RefireFraction; // How far through a smoke cloud's life its point is fired on again.

// One salvo to lay the screen, then one each time it needs renewing.
static function int GetSalvoCount(class<DHArtilleryShell> ShellClass, int RoundsPerGun, int DurationSeconds)
{
    local float MinSeconds, MaxSeconds;

    GetSalvoInterval(ShellClass, MinSeconds, MaxSeconds);

    return 1 + int(ClampAmount(DurationSeconds) / MaxSeconds);
}

// Renews each point shortly before its smoke clears.
static function GetSalvoInterval(class<DHArtilleryShell> ShellClass, out float MinSeconds, out float MaxSeconds)
{
    local class<DHArtilleryShellSmoke> SmokeShellClass;

    SmokeShellClass = class<DHArtilleryShellSmoke>(ShellClass);
    MaxSeconds = 30.0;

    if (SmokeShellClass != none)
    {
        MaxSeconds = FMax(5.0, SmokeShellClass.default.ScreenSeconds * default.RefireFraction);
    }

    MinSeconds = MaxSeconds;
}

// The points are evenly spaced, whatever the sheaf.
static function Vector GetAimOffset(
    int GunIndex,
    int GunCount,
    int SalvoIndex,
    ESheaf Sheaf,
    Vector LineDirection,
    Vector AdvanceDirection,
    class<DHArtilleryShell> ShellClass
    )
{
    return LineDirection * GetGunSpacing(Sheaf, ShellClass) * (GunIndex - ((GunCount - 1) * 0.5));
}

// The points are evenly spaced, whatever the sheaf.
static function float GetGunSpacing(ESheaf Sheaf, class<DHArtilleryShell> ShellClass)
{
    return default.PointSpacing;
}

defaultproperties
{
    MenuName="Smoke Screen"
    bHasDuration=true
    bIsAcrossLineOfSight=true
    bUsesMarkedLine=true
    AmountChoices(0)=60
    AmountChoices(1)=120
    AmountChoices(2)=180
    Munitions(0)=Class'DHArtilleryMunition_Smoke'
    Munitions(1)=Class'DHArtilleryMunition_WP'
    PointSpacing=1000.0
    RefireFraction=0.9
}
