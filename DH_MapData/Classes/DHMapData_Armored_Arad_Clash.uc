//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Arad_Clash.
//==============================================================================

class DHMapData_Armored_Arad_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Arad, Romanian-Hungarian border, 19 September 1944.
    Year=1944
    Month=9
    AxisUnitDescription="This is another experienced German unit, hastily moved to try and help pre-empt the inevitable Allied offensive. With Allied armour spotted to the north, the Germans turn back to engage.||Objectives:||First, ensure that your own objectives of the south village and field are secure from the Allies, then move on to take the north village and fields. The villages themselves are close quarters, but the flanks are fields.  There is also a supply point at the start. You have artillery available - use it and your smoke to best effect ...."
    AlliesUnitDescription="There are two objectives to take and two to hold. You start with control of the north village and fields and need to hold on to these, while taking the south village and fields from the Germans. You have artillery on call and also a supply point at the start. Use your smoke and artillery wisely ...."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=15
    RoundDuration=35
    SetupPhaseDuration=20
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=13
    MaxTeamVehicles(1)=12
    VehiclePools(0)=(VehicleClass=Class'DH_IS2Tank_Late',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_IS2Tank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(3)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(4)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(5)=(VehicleClass=Class'DH_KV1sTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne_Bushes',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(8)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(9)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(11)=(VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(13)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(VehicleClass=Class'DH_TigerTank_Late',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(18)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(19)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2)
}
