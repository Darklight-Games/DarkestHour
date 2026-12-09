//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Makhnovo_Advance.
//==============================================================================

class DHMapData_Makhnovo_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: July 7th 1941.
    Year=1941
    Month=7
    AxisUnitName="25. Infanterie-Division (mot.)"
    AlliesUnitName="228th Rifle Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=6
    AlliesReinforcementInterval=12
    RoundDuration=0
    AlliesToAxisRatio=0.49
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=75
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1937GunConstruction',Limit=-1,MaxActive=4)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=4,MaxActive=2)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=4)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(3)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(4)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(5)=Class'DH_45mmM1942GunConstruction'
    SetupPhaseDuration=140
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=26)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105Transport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_EarlyEast',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIIIJTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=22,MaxActive=2)
    VehiclePools(4)=(Tag=KV1,VehicleClass=Class'DH_KV1ETank',RespawnTime=1100.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzTransport_EarlyEast',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_BT7Tank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_PanzerIVF1Tank',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=7,MaxActive=1)
}
