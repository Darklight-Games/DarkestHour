//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Flakturm_Tiergarten_Defence.
//==============================================================================

class DHMapData_Flakturm_Tiergarten_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    AlliedNation=NATION_Poland
    // Date (medium confidence): Polish 1st Division at the Tiergarten (1 to 2 May 1945).
    Year=1945
    Month=5
    AxisUnitName="A mixed group of defenders consisting of Fallschirmjäger, Volkssturm, Flak Units and remnants of the Panzer-Division Müncheberg."
    AlliesUnitName="2nd Infantry Regiment from 1st Tadeusz Kosciuszko Infantry Division supported by Soviet armored elements."
    AxisUnitDescription="Combination of various Axis units struggling to repel Soviet offensive on Berlin are tasked with holding their ground till the last man to buy time for as many civilians as possible trying to escape the besieged city."
    AlliesUnitDescription="In the next morning after capturing the heavily fortified university buildings, 2nd Infantry Regiment was tasked with carrying an assault through the sports stadium, aiming to capture Tiergarten train station and surrounding streets."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.53
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=40.0
    BaseMunitionPercentages(1)=65.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=47
    Season=SEASON_Spring
    Weather=WEATHER_Rainy
    TeamConstructionLoadoutClasses(1)=Class'DHConstructionLoadout_USSR'
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_PanzerfaustCrateConstruction',Limit=5,MaxActive=5)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=5,MaxActive=2)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=3,MaxActive=3)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=1,MaxActive=1)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=2,MaxActive=2)
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(1)=Class'DHConstruction_PlatoonHQ_Poland'
    RestrictedConstructions(2)=Class'DHConstruction_PlatoonHQ_Germany'
    RestrictedConstructions(3)=Class'DH_BM36MortarConstruction'
    RestrictedConstructions(4)=Class'DH_Granatwerfer34MortarConstruction'
    RestrictedConstructions(5)=Class'DH_M1MortarConstruction'
    RestrictedConstructions(6)=Class'DH_ML3InchMortarConstruction'
    RestrictedConstructions(7)=Class'DH_Model35MortarConstruction'
    RestrictedConstructions(8)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(9)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(10)=Class'DH_45mmM1937GunConstruction'
    SetupPhaseDuration=100
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=21)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=T34,VehicleClass=Class'DH_T3485Tank_Berlin',bIsInitiallyActive=true,InitialSpawnTimer=220,RespawnTime=200.0,MaxSpawns=10,MaxActive=1)
    VehiclePools(1)=(Tag=IS2,VehicleClass=Class'DH_IS2Tank_Berlin',RespawnTime=250.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(2)=(Tag=isu,VehicleClass=Class'DH_ISU152Destroyer_Berlin',RespawnTime=250.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(3)=(Tag=su,VehicleClass=Class'DH_SU76Destroyer_PolishBerlin',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=10,MaxActive=1)
    VehiclePools(4)=(Tag=panzer,VehicleClass=Class'DH_PanzerIVJTank',RespawnTime=220.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(5)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Ardennes',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=200.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoThree',MaxSpawns=1,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzSupport_Dunkelgelb',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
