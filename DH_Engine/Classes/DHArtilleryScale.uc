//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// How many batteries fire a mission. Larger scales fire more guns from the same
// support package, cost that many more shells, take longer to arrive (a squad
// leader is an unauthorised observer, who waits while batteries are allotted),
// and lock out the team's next large mission for a while.
//==============================================================================

class DHArtilleryScale extends Object
    abstract;

var localized string MenuName;
var int BatteryCount;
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

// Returns rounds per gun limited to the scale's maximum.
static function int ClampRoundsPerGun(int RoundsPerGun)
{
    if (default.MaxRoundsPerGun > 0)
    {
        return Min(RoundsPerGun, default.MaxRoundsPerGun);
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
