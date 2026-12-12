//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A Soviet artillery regiment, fired only as scheduled fire.
//==============================================================================

class DHArtilleryScale_SovietRegiment extends DHArtilleryScale
    abstract;

defaultproperties
{
    MenuName="Regiment (Scheduled)"
    BatteryCount=6
    MinRoundsPerGun=2
    MaxRoundsPerGun=3
    CooldownMultiplier=1.5
    TeamCooldownSeconds=900
    BatteryErrorMeters=35.0
    bRequiresSchedule=true
}
