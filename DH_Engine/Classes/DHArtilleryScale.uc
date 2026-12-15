//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// How many batteries fire a mission. The Battery scale fires the package's own
// batteries, as many as the map gives it. Larger scales fire more guns from the
// same support package, cost that many more shells, take longer to arrive (a
// squad leader is an unauthorised observer, who waits while batteries are
// allotted), and lock out the team's next large mission for a while.
//==============================================================================

class DHArtilleryScale extends Object
    abstract;

var localized string MenuName;
var int BatteryCount; // The batteries fired. 1 means the package's own.
var int MinRoundsPerGun; // The fewest rounds per gun the caller can order at this scale. Zero means no limit.
var int MaxRoundsPerGun; // The most rounds per gun the caller can order at this scale. Zero means no limit.
var float DelayMultiplier; // Scales the time from the request to the first salvo.
var float CooldownMultiplier; // Scales the package's cooldown after the mission.
var int TeamCooldownSeconds; // How long the team must wait for its next large mission. Zero for none.
var float BatteryErrorMeters; // The probable error of each battery's centre of impact from the mark.
var bool bRequiresSchedule; // Whether only scheduled missions can be fired at this scale.

// Returns whether the scale is a large one, limited by the team-wide cooldown.
static function bool IsLarge()
{
    return default.TeamCooldownSeconds > 0;
}

// Returns the scale's name when it fires a number of a package's batteries. The package's own
// batteries go by its name for them, such as troops.
static function string GetMenuName(class<DHArtilleryPackage> PackageClass, int FiredBatteryCount)
{
    if (default.BatteryCount > 1 || PackageClass == none)
    {
        return default.MenuName;
    }

    if (FiredBatteryCount > 1)
    {
        return Repl(PackageClass.default.BatteriesText, "{0}", FiredBatteryCount);
    }

    return PackageClass.default.BatteryText;
}

// Returns the batteries a mission at this scale fires, for a package with a number of its own. At
// the Battery scale, the caller chooses how many of the package's batteries fire; 0 means all.
static function int GetBatteryCount(int PackageBatteryCount, optional int ChosenBatteryCount)
{
    PackageBatteryCount = Max(1, PackageBatteryCount);

    if (default.BatteryCount > 1)
    {
        return Max(PackageBatteryCount, default.BatteryCount);
    }

    if (ChosenBatteryCount <= 0)
    {
        return PackageBatteryCount;
    }

    return Min(ChosenBatteryCount, PackageBatteryCount);
}

// Returns whether a package with a number of its own batteries can fire at this scale. A larger
// scale must add batteries, and only field and medium packages can be joined by others.
static function bool CanBeFiredBy(class<DHArtilleryPackage> PackageClass, int PackageBatteryCount)
{
    if (default.BatteryCount <= 1)
    {
        return true;
    }

    return PackageClass != none
        && PackageClass.default.bCanFireLargerScales
        && default.BatteryCount > PackageBatteryCount;
}

// Returns rounds per gun limited to the scale's minimum and maximum.
static function int ClampRoundsPerGun(int RoundsPerGun)
{
    if (default.MinRoundsPerGun > 0)
    {
        RoundsPerGun = Max(RoundsPerGun, default.MinRoundsPerGun);
    }

    if (default.MaxRoundsPerGun > 0)
    {
        RoundsPerGun = Min(RoundsPerGun, default.MaxRoundsPerGun);
    }

    return RoundsPerGun;
}

defaultproperties
{
    MenuName="Battery"
    BatteryCount=1
    DelayMultiplier=1.0
    CooldownMultiplier=1.0
}
