//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A Commonwealth linear concentration: the guns' aim points spread evenly along
// a line, to stop an advance along a hedgerow or a road. The line follows the
// caller's marked line, or runs across their line of sight. The 1944 Stonk was
// 525 yards long for a regiment; a battery keeps the regiment's spacing
// between aim points, so it covers less. At larger scales every gun shares the
// line, as each regiment covered the full length.
//==============================================================================

class DHArtilleryMission_Stonk extends DHArtilleryMission
    abstract;

var float GunSpacingMeters; // The distance between the guns' aim points.

// The aim points are evenly spaced along the line, whatever the sheaf.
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
    return LineDirection
        * Class'DHUnits'.static.MetersToUnreal(default.GunSpacingMeters)
        * (GunIndex - ((GunCount - 1) * 0.5));
}

defaultproperties
{
    MenuName="Stonk"
    bIsAcrossLineOfSight=true
    bUsesMarkedLine=true
    bHasScale=true
    bSpreadsAllGunsOnLine=true
    Munitions(0)=Class'DHArtilleryMunition_HE'
    AmountChoices(0)=1
    AmountChoices(1)=3
    AmountChoices(2)=5
    GunSpacingMeters=20.0
}
