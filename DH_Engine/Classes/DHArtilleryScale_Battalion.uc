//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A US battalion concentration: every battery of a field artillery battalion.
//==============================================================================

class DHArtilleryScale_Battalion extends DHArtilleryScale
    abstract;

defaultproperties
{
    MenuName="Battalion"
    BatteryCount=3
    MaxRoundsPerGun=3
    DelayMultiplier=1.25
    CooldownMultiplier=1.5
    TeamCooldownSeconds=600
    BatteryErrorMeters=25.0
}
