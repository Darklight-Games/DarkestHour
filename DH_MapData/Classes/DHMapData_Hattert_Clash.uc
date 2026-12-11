//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hattert_Clash.
//==============================================================================

class DHMapData_Hattert_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=10
    AxisUnitName="Panzer-Brigade 107"
    AlliesUnitName="Task Force Wemple, Combat Command R, 7th Armored Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    Season=SEASON_Autumn
    SetupPhaseDuration=90
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=26)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105Transport',bIsInitiallyActive=true,RespawnTime=360.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=700.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=500.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoTwo',RespawnTime=400.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoTwo',RespawnTime=600.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(13)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
