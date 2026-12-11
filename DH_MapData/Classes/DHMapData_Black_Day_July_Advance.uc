//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Black_Day_July_Advance.
//==============================================================================

class DHMapData_Black_Day_July_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Prokhorovka: LSSAH vs 5th Guards Tank Army.
    Year=1943
    Month=7
    AxisUnitName="LSSAH"
    AlliesUnitName="5th Guards Tank Army"
    AxisUnitDescription="The German forces involved are primarily from two Waffen-SS divisions, all of which have already suffered losses during the preceding days."
    AlliesUnitDescription="The Soviet 5th Guards Tank army morning assault has failed now pushing them back into a defensive position."
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.48
    bHardTeamRatio=true
    TempFahrenheit=85
    SetupPhaseDuration=170
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=30)
    MaxTeamVehicles(0)=4
    MaxTeamVehicles(1)=6
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCarTwo_SS',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIIINTank_CamoThree',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=6,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_UniversalCarrierTransport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIIILTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_T3476Tank_German',bIsInitiallyActive=true,RespawnTime=1500.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_KV1sTank_Green',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(13)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,MaxSpawns=12,MaxActive=2)
    VehiclePools(16)=(Tag=kv1e,VehicleClass=Class'DH_KV1ETank',RespawnTime=300.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(17)=(Tag=ISU152,VehicleClass=Class'DH_ISU152Destroyer',RespawnTime=240.0,MaxSpawns=2,MaxActive=1)
}
