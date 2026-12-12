//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A destroyer's main guns.
//==============================================================================

class DHArtilleryPackage_Destroyer extends DHArtilleryPackage_Naval
    abstract;

defaultproperties
{
    MenuName="Destroyer"
    RangeErrorMeters=35.0
    DeflectionErrorMeters=6.0
    DelaySeconds=45
    CooldownSeconds=120
    CooldownSecondsPerRound=3
}
