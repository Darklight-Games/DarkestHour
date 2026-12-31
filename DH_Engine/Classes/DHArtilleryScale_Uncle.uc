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
    BatteryCount=18 // 9 batteries, counted in troops like the Commonwealth field package.
    MaxRoundsPerGun=1
    ExtraDelaySeconds=45
    CooldownMultiplier=2.0
    TeamCooldownSeconds=900
    BatteryErrorMeters=35.0
}
