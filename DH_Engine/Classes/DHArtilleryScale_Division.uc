//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A US division concentration: every battalion of the division artillery, often
// fired as a time on target.
//==============================================================================

class DHArtilleryScale_Division extends DHArtilleryScale
    abstract;

defaultproperties
{
    MenuName="Division"
    BatteryCount=12
    MaxRoundsPerGun=1
    ExtraDelaySeconds=30
    CooldownMultiplier=2.0
    TeamCooldownSeconds=900
    BatteryErrorMeters=35.0
}
