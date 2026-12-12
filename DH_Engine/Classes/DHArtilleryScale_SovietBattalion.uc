//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A Soviet artillery battalion (divizion), fired only as scheduled fire.
//==============================================================================

class DHArtilleryScale_SovietBattalion extends DHArtilleryScale
    abstract;

defaultproperties
{
    MenuName="Battalion (Scheduled)"
    BatteryCount=3
    MaxRoundsPerGun=3
    CooldownMultiplier=1.5
    TeamCooldownSeconds=600
    BatteryErrorMeters=35.0
    bRequiresSchedule=true
}
