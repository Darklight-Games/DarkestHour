//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-MyshkovaRiver_Advance.
//==============================================================================

class DHMapData_MyshkovaRiver_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Operation Winter Storm.
    Year=1942
    Month=12
    AxisUnitName="Army Group Hoth of 6th Panzer Division"
    AlliesUnitName="Soviet Second Guards Army"
    AxisUnitDescription="This unit was formed under Colonel-General Hermann Hoth to spearhead the breakthough to the encircled Sixth Army."
    AlliesUnitDescription="This unit played a major part in the success of Operation Uranus, but has now been diverted to prevent the 6th Panzer's attempt to relieve the Sixth Army."
    AxisReinforcementInterval=16
    AlliesReinforcementInterval=22
    RoundDuration=0
    AlliesToAxisRatio=0.48
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=50.0
    TempFahrenheit=16
    Season=SEASON_Winter
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=6)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=6,MaxActive=3)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=6,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(3)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(4)=Class'DHConstruction_VehiclePool'
    SetupPhaseDuration=180
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=32)
    MaxTeamVehicles(0)=3
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(Tag=pz4,VehicleClass=Class'DH_PanzerIVGEarlyTank_Snow',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=140.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(Tag=Pz3L,VehicleClass=Class'DH_PanzerIIILTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(Tag=pz3n,VehicleClass=Class'DH_PanzerIIINTank_SnowTwo',RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(Tag=T34,VehicleClass=Class'DH_T3476_42TankSnow',RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
}
