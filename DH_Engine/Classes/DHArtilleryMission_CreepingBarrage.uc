//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Fire that lifts forward in steps ahead of an attack. The guns' aim points
// lie along a line, which follows the caller's marked line or runs across their
// line of sight, and after each line's salvoes the fire lifts forward, away
// from the observer. The caller chooses how many lines.
//==============================================================================

class DHArtilleryMission_CreepingBarrage extends DHArtilleryMission
    abstract;

var float GunSpacingMeters; // The distance between the guns' aim points on a line.
var float LiftMeters; // How far each lift moves the line forward.
var float LineSeconds; // How long each line is fired on before the barrage lifts.

var localized string LinesText;

// The amount is the number of lines.
static function int GetSalvoCount(class<DHArtilleryShell> ShellClass, int RoundsPerGun, int DurationSeconds)
{
    return Max(1, ClampAmount(RoundsPerGun)) * GetSalvosPerLine(ShellClass);
}

// Returns how many salvoes each line gets: as many as the guns fire in a line's time at their
// normal rate of fire, so field guns fire about three a minute and medium guns one.
static function int GetSalvosPerLine(class<DHArtilleryShell> ShellClass)
{
    if (ShellClass == none)
    {
        return 1;
    }

    return Max(1, Round(ShellClass.default.NormalRoundsPerMinute * default.LineSeconds / 60.0));
}

static function string GetAmountText(int Amount)
{
    return Repl(default.LinesText, "{0}", Amount);
}

// Each gun keeps its place on the line, shifting along it a little each salvo so that together the
// salvoes lay an even belt, and the line moves forward after every few salvoes.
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
    local int LineSalvoCount;
    local float Shift;

    LineSalvoCount = GetSalvosPerLine(ShellClass);
    Shift = ((((SalvoIndex % LineSalvoCount) + 0.5) / LineSalvoCount) - 0.5) * GunSpacing;

    return (LineDirection * ((GunSpacing * (GunIndex - ((GunCount - 1) * 0.5))) + Shift))
        + (AdvanceDirection * Class'DHUnits'.static.MetersToUnreal(default.LiftMeters) * (SalvoIndex / LineSalvoCount));
}

// A line's salvoes are spread evenly over its time.
static function GetSalvoInterval(class<DHArtilleryShell> ShellClass, out float MinSeconds, out float MaxSeconds)
{
    MinSeconds = default.LineSeconds / GetSalvosPerLine(ShellClass);
    MaxSeconds = MinSeconds;
}

// The guns are evenly spaced, whatever the sheaf.
static function float GetGunSpacing(ESheaf Sheaf, class<DHArtilleryShell> ShellClass)
{
    return Class'DHUnits'.static.MetersToUnreal(default.GunSpacingMeters);
}

defaultproperties
{
    MenuName="Creeping Barrage"
    bIsAcrossLineOfSight=true
    bUsesMarkedLine=true
    bCanFireAirbursts=false
    Munitions(0)=Class'DHArtilleryMunition_HE'
    AmountChoices(0)=2
    AmountChoices(1)=3
    AmountChoices(2)=4
    GunSpacingMeters=30.0
    LiftMeters=90.0
    LineSeconds=60.0
    LinesText="{0} lines"
}
