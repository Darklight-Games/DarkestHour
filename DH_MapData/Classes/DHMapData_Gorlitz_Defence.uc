//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Gorlitz_Defence.
//==============================================================================

class DHMapData_Gorlitz_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    AlliedNation=NATION_USSR
    // Date (low confidence): 545th VGD vs 53rd Guards Tank Brigade near Görlitz.
    Year=1945
    Month=4
    AxisUnitName="545th Volksgrenadier Division alongside 359th and 371st Infantry Divisions with supporting Volkssturm"
    AlliesUnitName="53rd Guards Tank Brigade"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.535
    BaseMunitionPercentages(0)=35.0
    TempFahrenheit=50
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_PanzerfaustCrateConstruction',Limit=8,MaxActive=3)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=6,MaxActive=3)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=2,MaxActive=2)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_StielGranateCrateConstruction',Limit=8,MaxActive=4)
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=5,MaxActive=2)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=1)
    Constructions(10)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DHConstruction_Watchtower'
    SetupPhaseDuration=180
    PhaseEndReinforcements=(AxisReinforcements=32,AlliesReinforcements=44)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_IS2Tank_Late',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_T_4GEarlyTank',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_SU76Destroyer',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=444.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_PanzerIVJTank',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(9)=(Tag=pantera,VehicleClass=Class'DH_PantherGTank_CamoThree',MaxSpawns=1,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(13)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=1,MaxActive=1)
}
