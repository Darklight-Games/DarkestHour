//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Ogledow_Clash.
//==============================================================================

class DHMapData_Ogledow_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Ogledow, Poland, 12 August 1944.
    Year=1944
    Month=8
    AxisUnitName="18th Panzer Division"
    AlliesUnitName="RKKA 7th Mechanised Corps"
    AxisUnitDescription="Elements of the 18th Panzer Division, 47th Panzer Corps, 2nd Panzer Group"
    AlliesUnitDescription="Mixed units of the RKKA 1st Motorized Rifle Division, 7th Mechanised Corps, 20th Army."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    DangerZoneNeutral=192
    TempFahrenheit=50
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=27)
    MaxTeamVehicles(0)=3
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=7,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_IS2Tank',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=11,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,RespawnTime=130.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_Soviet',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_T3485Tank_CamoA',bIsInitiallyActive=true,RespawnTime=22.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_WillysJeep_Soviet',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1)
}
