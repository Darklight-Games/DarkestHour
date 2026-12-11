//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Jurques_Dusk_Advance.
//==============================================================================

class DHMapData_Jurques_Dusk_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Level description: August 3 1944, Tiger Hill near Jurques.
    Year=1944
    Month=8
    AxisUnitName="Panzer-Grenadier-Regiment 192 and Panzeraufklärungs-Abteilung 21, 21. Panzer-Division, reinforced by 10.SS-Panzer-Regiment, 10.SS-Panzer-Division”Frundsberg”"
    AlliesUnitName="7th Battalion, 130th Brigade, Hampshire Regiment and Sherwood Rangers Yeomanry"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=45.0
    TempFahrenheit=70
    Season=SEASON_Autumn
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Britain',Limit=-1,MaxActive=7)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_M116GunConstruction'
    SetupPhaseDuration=180
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=28,AlliesReinforcements=25)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=4
    VehiclePools(0)=(Tag=kubel,VehicleClass=Class'DH_KubelwagenCar_WH',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(Tag=opel,VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=sdkfz251,VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(Tag=trkk,VehicleClass=Class'DH_GMCTruckTransport',RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(Tag=halftracck,VehicleClass=Class'DH_BrenCarrierTransport',RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(Tag=Sherman,VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(8)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1,OnDepleteActivatePool=achilles)
    VehiclePools(9)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(10)=(Tag=stugg,VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(Tag=kingtiger,VehicleClass=Class'DH_Tiger2BTank_AmbushCamo212',RespawnTime=200.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(13)=(Tag=marder,VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(Tag=achilles,VehicleClass=Class'DH_AchillesTank',RespawnTime=90.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(16)=(VehicleClass=Class'DH_WolverineTank_British',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
}
