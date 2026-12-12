//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A Commonwealth Uncle target: every regiment of a division.
//==============================================================================

class DHArtilleryScale_Uncle extends DHArtilleryScale
    abstract;

defaultproperties
{
    MenuName="Uncle (Division)"
    BatteryCount=9
    MaxRoundsPerGun=1
    DelayMultiplier=2.5
    CooldownMultiplier=2.0
    TeamCooldownSeconds=900
    BatteryErrorMeters=35.0
}
