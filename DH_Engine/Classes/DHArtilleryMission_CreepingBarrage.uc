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
// The most a lift moves the line forward, about the 100 yards lines were usually apart, and how far
// it moves it when the caller marked no depth.
var float MaxLiftMeters;
var float LineSeconds; // How long each line is fired on before the barrage lifts.

var localized string LinesText;

// The amount is the number of lines.
static function int GetSalvoCount(class<DHArtilleryShell> ShellClass, int RoundsPerGun, int DurationSeconds)
{
    return GetLineFirstSalvo(Max(1, ClampAmount(RoundsPerGun)), ShellClass);
}

// Returns how many salvoes a line gets: as many as the guns fire in a line's time. The first line
// is fired at their intense rate, as barrages opened, and the rest at their normal rate, about
// three a minute for field guns and one for medium guns.
static function int GetLineSalvoCount(int LineIndex, class<DHArtilleryShell> ShellClass)
{
    local float RoundsPerMinute;

    if (ShellClass == none)
    {
        return 1;
    }

    RoundsPerMinute = ShellClass.default.NormalRoundsPerMinute;

    if (LineIndex == 0)
    {
        RoundsPerMinute = ShellClass.default.IntenseRoundsPerMinute;
    }

    return Max(1, Round(RoundsPerMinute * default.LineSeconds / 60.0));
}

// Returns the index of a line's first salvo, or of the salvo after the last line for a line past it.
static function int GetLineFirstSalvo(int LineIndex, class<DHArtilleryShell> ShellClass)
{
    if (LineIndex <= 0)
    {
        return 0;
    }

    return GetLineSalvoCount(0, ShellClass) + ((LineIndex - 1) * GetLineSalvoCount(1, ShellClass));
}

// Returns the line a salvo is fired on.
static function int GetLineIndex(int SalvoIndex, class<DHArtilleryShell> ShellClass)
{
    local int FirstLineSalvoCount;

    FirstLineSalvoCount = GetLineSalvoCount(0, ShellClass);

    if (SalvoIndex < FirstLineSalvoCount)
    {
        return 0;
    }

    return 1 + ((SalvoIndex - FirstLineSalvoCount) / GetLineSalvoCount(1, ShellClass));
}

static function string GetAmountText(int Amount)
{
    return Repl(default.LinesText, "{0}", Amount);
}

// Each gun keeps its place on the line, shifting along it a little each salvo so that together the
// salvoes lay an even belt. The line lifts after each line's salvoes, through the marked depth, so
// the barrage passes over the mark.
static function Vector GetAimOffset(SFirePattern Pattern)
{
    local int LineIndex, LineSalvoCount, LineCount;
    local float Shift, LineOffset;

    LineIndex = GetLineIndex(Pattern.SalvoIndex, Pattern.ShellClass);
    LineSalvoCount = GetLineSalvoCount(LineIndex, Pattern.ShellClass);
    LineCount = GetLiftLineCount(Pattern.SalvoCount, Pattern.ShellClass);
    Shift = ((((Pattern.SalvoIndex - GetLineFirstSalvo(LineIndex, Pattern.ShellClass)) + 0.5) / LineSalvoCount) - 0.5)
        * Pattern.GunSpacing;

    if (LineCount > 1)
    {
        LineOffset = GetDepth(Pattern.Depth, Pattern.SalvoCount, Pattern.ShellClass)
            * ((float(LineIndex) / (LineCount - 1)) - 0.5);
    }

    return (Pattern.LineDirection
            * ((Pattern.GunSpacing * (Pattern.GunIndex - ((Pattern.GunCount - 1) * 0.5))) + Shift))
        + (Pattern.AdvanceDirection * LineOffset);
}

// Returns how many lines the barrage lifts through.
static function int GetLiftLineCount(int SalvoCount, class<DHArtilleryShell> ShellClass)
{
    return Max(1, GetLineIndex(SalvoCount - 1, ShellClass) + 1);
}

static function GetLiftTiming(
    class<DHArtilleryShell> ShellClass,
    out int FirstLineSalvoCount,
    out int LineSalvoCount,
    out float SecondsPerLine
    )
{
    FirstLineSalvoCount = GetLineSalvoCount(0, ShellClass);
    LineSalvoCount = GetLineSalvoCount(1, ShellClass);
    SecondsPerLine = default.LineSeconds;
}

// Returns how deep the barrage runs, from its first line to its last: the marked depth with its
// lines spread evenly through it, but no more than the most a lift moves them apart. With no
// depth marked, the lines are the most a lift moves them apart.
static function float GetDepth(float MarkedDepth, int SalvoCount, class<DHArtilleryShell> ShellClass)
{
    local int LineCount;
    local float MaxDepth;

    LineCount = GetLiftLineCount(SalvoCount, ShellClass);

    if (LineCount < 2)
    {
        return 0.0;
    }

    MaxDepth = Class'DHUnits'.static.MetersToUnreal(default.MaxLiftMeters) * (LineCount - 1);

    if (MarkedDepth <= 0.0)
    {
        return MaxDepth;
    }

    return FMin(MarkedDepth, MaxDepth);
}

// A line's salvoes are spread evenly over its time.
static function GetSalvoInterval(
    class<DHArtilleryShell> ShellClass,
    int SalvoIndex,
    out float MinSeconds,
    out float MaxSeconds
    )
{
    MinSeconds = default.LineSeconds / GetLineSalvoCount(GetLineIndex(Max(0, SalvoIndex - 1), ShellClass), ShellClass);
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
    MaxLiftMeters=90.0
    LineSeconds=60.0
    LinesText="{0} lines"
}
