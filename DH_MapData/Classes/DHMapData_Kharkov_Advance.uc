//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kharkov_Advance.
//==============================================================================

class DHMapData_Kharkov_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Third Battle of Kharkov; description dates 15 March.
    Year=1943
    Month=3
    AxisUnitName="2 SS-Panzer-Grenadier- Division "
    AlliesUnitName="3rd Tank Army by Rybalko P.S."
    AxisUnitDescription="Die dritte Schlacht um Charkow fand während des Kriegs gegen die Sowjetunion 1941–1945 im Februar und März 1943 statt und endete mit der Eroberung der Stadt durch die deutsche Wehrmacht. Nach der Niederlage in der Schlacht von Stalingrad drohte der gesamten deutschen Ostfront der Zusammenbruch, sowjetische Truppen konnten zunächst sogar Charkow befreien. Generalfeldmarschall Erich von Manstein gelang es jedoch, mit einem strategischen Manöver, das oft mit einer Rochade verglichen wird, die Südflanke zu stabilisieren und die Stadt Charkow erneut zu erobern."
    AlliesUnitDescription="The Third Battle of Kharkov was a series of offensive operations on the Eastern Front of World War II, undertaken by the German Army Group South against the Red Army, around the city of Kharkov, between 19 February and 15 March 1943. Known to the Germans as the Donets Campaign, and to the Soviets as the Donbas and Kharkov operations, the German counterstrike led to the destruction of approximately 52 Soviet divisions and the recapture of the cities of Kharkov and Belgorod."
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=15
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=85.0
    BaseMunitionPercentages(1)=85.0
    TempFahrenheit=0
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=6)
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis3GunLateConstruction'
    SetupPhaseDuration=200
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=45)
    MaxTeamVehicles(0)=7
    MaxTeamVehicles(1)=6
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGLateTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIIILTank_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIIINTank_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_Stug3GDestroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_KubelwagenCar_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(Tag=kv,VehicleClass=Class'DH_KV1ETank_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_T3476_43TankSnow',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_T3476_42TankSnow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(13)=(VehicleClass=Class'DH_GAZ67Vehicle',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(17)=(VehicleClass=Class'DH_Marder3MDestroyer_SnowPaintedCamo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(18)=(VehicleClass=Class'DH_KV1sTank_Late_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=5,MaxActive=1)
}
