//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A Commonwealth Mike target: every battery of a regiment.
//==============================================================================

class DHArtilleryScale_Mike extends DHArtilleryScale
    abstract;

defaultproperties
{
    MenuName="Mike (Regiment)"
    BatteryCount=3
    MaxRoundsPerGun=3
    DelayMultiplier=1.5
    CooldownMultiplier=1.5
    TeamCooldownSeconds=600
    BatteryErrorMeters=25.0
}
