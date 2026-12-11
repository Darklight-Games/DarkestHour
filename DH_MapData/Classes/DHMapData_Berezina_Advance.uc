//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Berezina_Advance.
//==============================================================================

class DHMapData_Berezina_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Panzer Group 2 racing across western Russia after Minsk fell.
    Year=1941
    Month=7
    AxisUnitName="18th Panzer Division"
    AlliesUnitName="RKKA 7th Mechanised Corps"
    AxisUnitDescription="Elements of the 18th Panzer Division, 47th Panzer Corps, 2nd Panzer Group"
    AlliesUnitDescription="Mixed units of the RKKA 1st Motorized Rifle Division, 7th Mechanised Corps, 20th Army."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.495
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=75.0
    BaseMunitionPercentages(1)=45.0
    TempFahrenheit=80
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1937GunConstruction',Limit=-1,MaxActive=3)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(1)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(2)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(3)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(4)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(5)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(6)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(7)=Class'DH_45mmM1942GunConstruction'
    SetupPhaseDuration=100
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=28)
    MaxTeamVehicles(0)=3
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_EarlyEast',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=KV1,VehicleClass=Class'DH_KV1ETank',RespawnTime=1200.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVF1Tank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_BT7Tank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(VehicleClass=Class'DH_PanzerIIIJTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzTransport_EarlyEast',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
