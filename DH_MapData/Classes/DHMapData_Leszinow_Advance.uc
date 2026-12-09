//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Leszinow_Advance.
//==============================================================================

class DHMapData_Leszinow_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Confirmed by lead leveler as Poland, 1944; July (Soviet advance into Poland) is assumed.
    Year=1944
    Month=7
    AxisReinforcementInterval=18
    AlliesReinforcementInterval=20
    RoundDuration=0
    bHardTeamRatio=true
    Season=SEASON_Spring
    Weather=WEATHER_Rainy
    SetupPhaseDuration=100
    SpawningEnabledTime=15
    PhaseEndReinforcements=(AxisReinforcements=22,AlliesReinforcements=24)
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVHTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=170.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIIINTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
