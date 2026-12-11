//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Klin1941_Advance.
//==============================================================================

class DHMapData_Klin1941_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: November 1941, Operation Typhoon.
    Year=1941
    Month=11
    AxisUnitName="7th Panzer Division of the 56th Motorized Corps, 3rd Panzer Army"
    AlliesUnitName="127th Tank Brigade & 214th Rifle Division of the 16th Army"
    AxisUnitDescription="Operation 'Typhoon' is in progress as 3rd Panzer Army is struggling forward, pressing into the outer defense ring which separates it from the ultimate goal, the capital of the collapsing Bolshevik empire -- Moscow. Here, near the Klin-Moscow Highway, German forces are attempting to breach the newly-constructed defences, sever the communications between Moscow to the southeast and Klin to the north.||Soldaten! Moscow -- is Victory! Moscow -- is the End of War! Moscow -- is Everything!||Vorwärts! With Führer we will win! Heil Hitler!"
    AlliesUnitDescription="The Soviet 16th Army struggles to man an extensive front covering the city of Klin. Every soldier capable of holding arms is brought to the defenses, including injured and poorly equipped local militias. This is the first defensive ring, newly constructed, covering the Soviet capital of Moscow. Furious German attacks are occurring all along the front in an effort to sever the Klin-Moscow highway, a few kilometers east of this position. Use time and strategic withdrawals to hold your defensive lines, comrades!||Otstoim Moskvy! Za Rodiny! Za Stalina!"
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.48
    bHardTeamRatio=true
    TempFahrenheit=25
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=7)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1937GunConstruction',Limit=-1,MaxActive=8)
    RestrictedConstructions(0)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(1)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(5)=Class'DH_45mmM1942GunConstruction'
    RestrictedConstructions(6)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(7)=Class'DH_Pak40ATGunConstruction'
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=34)
    MaxTeamVehicles(0)=4
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIIJTank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(1)=(Tag=T34,VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(Tag=kv1e,VehicleClass=Class'DH_KV1ETank_Snow',RespawnTime=1200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(Tag=sdf,VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(9)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=14,MaxActive=2,bIgnoreMaxTeamVehicles=true)
}
