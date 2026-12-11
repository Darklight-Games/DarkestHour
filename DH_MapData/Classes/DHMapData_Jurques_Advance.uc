//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Jurques_Advance.
//==============================================================================

class DHMapData_Jurques_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Level description: August 3 1944, Tiger Hill near Jurques.
    Year=1944
    Month=8
    AxisUnitName="Panzeraufklärungs-Abteilung 21 and Sturmgeschütz-Abteilung 200, 21. Panzer-Division"
    AlliesUnitName="7th Battalion, 130th Brigade, Hampshire Regiment and Sherwood Rangers Yeomanry"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=5
    RoundDuration=0
    TempFahrenheit=75
    Season=SEASON_Autumn
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Britain',Limit=-1,MaxActive=7)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    RestrictedConstructions(0)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_M116GunConstruction'
    SetupPhaseDuration=85
    PhaseEndReinforcements=(AxisReinforcements=32,AlliesReinforcements=29)
    MaxTeamVehicles(0)=3
    MaxTeamVehicles(1)=4
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=99.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(7)=(Tag=fireflspawn,VehicleClass=Class'DH_ShermanFireflyTank',RespawnTime=120.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(8)=(Tag=marder,VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(Tag=pziii,VehicleClass=Class'DH_PanzerIIILTank_Camo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(Tag=pzivspawn,VehicleClass=Class'DH_PanzerIVHTank_21stPanzerDiv_Normandy',bIsInitiallyActive=true,InitialSpawnTimer=120,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(11)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(Tag=stummel,VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_WespeTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_WolverineTank_British',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(16)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
