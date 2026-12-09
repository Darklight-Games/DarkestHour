//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Moonbase_Survival.
//==============================================================================

class DHMapData_Haunted_Moonbase_Survival extends DHMapData;

defaultproperties
{
    AxisUnitName="Army of the dead"
    AlliesUnitName="Surivors"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    RoundDuration=15
    AlliesToAxisRatio=0.55
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=0
    Season=SEASON_Winter
    SetupPhaseDuration=120
    SpawningEnabledTime=5
    TeamAddSpawningEnabledTime(0)=115
    bScaleUpPhaseEndReinforcements=false
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=0)
}
