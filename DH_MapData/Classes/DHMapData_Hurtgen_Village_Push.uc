//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hurtgen_Village_Push.
//==============================================================================

class DHMapData_Hurtgen_Village_Push extends DHMapData;

defaultproperties
{
    // Date (high confidence): 8th Division takes Hürtgen.
    Year=1944
    Month=11
    AxisUnitName="Elements of the 275 ID"
    AlliesUnitName="8th ID; 121st IR; 1st Bn/131st IR  "
    AxisUnitDescription="The remnants of the 275 ID are trying to hold Hürtgen Village."
    AlliesUnitDescription="The Americans are launching the final push to conquer Hürtgen Village."
    AxisReinforcementInterval=17
    AlliesReinforcementInterval=10
    RoundDuration=20
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(1)=75.0
    TempFahrenheit=32
    Season=SEASON_Autumn
    SpawningEnabledTime=20
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
}
