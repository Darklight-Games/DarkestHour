//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Kasserine_Pass_Advance.
//==============================================================================

class DHMapData_Armored_Kasserine_Pass_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Kasserine Pass (map is set to Summer).
    Year=1943
    Month=2
    AxisUnitName="10. Panzerdivision, 21. Panzerdivision"
    AlliesUnitName="2nd Corps"
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=18
    RoundDuration=0
    BaseMunitionPercentages(0)=120.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=90
    Weather=WEATHER_Rainy
    SetupPhaseDuration=240
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=27)
    VehiclePools(0)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=5.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8)
    VehiclePools(7)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=5.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(VehicleClass=Class'DH_TigerTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_PanzerIIILTank_Sand',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255)
    VehiclePools(13)=(VehicleClass=Class'DH_PanzerIVF1Tank_Sand',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=6)
    VehiclePools(14)=(VehicleClass=Class'DH_Marder3MDestroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(VehicleClass=Class'DH_WillysJeep_DesertRoof',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_Sand',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
}
