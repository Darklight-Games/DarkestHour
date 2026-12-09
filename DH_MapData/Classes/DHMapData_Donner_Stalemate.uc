//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Donner_Stalemate.
//==============================================================================

class DHMapData_Donner_Stalemate extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    GameTypeClass=Class'DHGameType_Stalemate'
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    RoundDuration=15
    BaseMunitionPercentages(0)=0.0
    BaseMunitionPercentages(1)=0.0
    bIsDangerZoneInitiallyEnabled=false
}
