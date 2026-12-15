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
var int SalvosPerLine;

var localized string LinesText;

// The amount is the number of lines.
static function int GetSalvoCount(class<DHArtilleryShell> ShellClass, int RoundsPerGun, int DurationSeconds)
{
    return Max(1, ClampAmount(RoundsPerGun)) * default.SalvosPerLine;
}

static function string GetAmountText(int Amount)
{
    return Repl(default.LinesText, "{0}", Amount);
}

// Each gun keeps its place on the line, and the line moves forward after every few salvoes.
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
    return (LineDirection * GetGunSpacing(Sheaf, ShellClass) * (GunIndex - ((GunCount - 1) * 0.5)))
        + (AdvanceDirection
            * Class'DHUnits'.static.MetersToUnreal(default.LiftMeters)
            * (SalvoIndex / Max(1, default.SalvosPerLine)));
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
    AmountChoices(0)=3
    AmountChoices(1)=5
    AmountChoices(2)=7
    GunSpacingMeters=30.0
    LiftMeters=90.0
    SalvosPerLine=2
    LinesText="{0} lines"
}
