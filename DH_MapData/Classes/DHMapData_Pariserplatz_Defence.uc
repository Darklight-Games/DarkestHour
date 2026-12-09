//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pariserplatz_Defence.
//==============================================================================

class DHMapData_Pariserplatz_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Kampfgruppe Mohnke in Berlin; description mentions May 1945.
    Year=1945
    Month=5
    AxisUnitName="Kampfgruppe Mohnke"
    AlliesUnitName="765th rifle regiment, 3rd Shock army"
    AxisUnitDescription="Berlin, 1st of May 1945. The end is near. Yesterday Kampfgruppe Babick was pushed from the Konigsplatz by the repeated Soviet attacks. Some of his men have joined our Kampfgruppe. Earlier today we have been forced to retreat from the Tiergarten, and have set up our defences around the Brandenburger Tor. Most of our heavy equipment is lost, we now only have 2 operational Panther G tanks, 1 Tiger tank, a few tank destroyers and several Spähwagens plus Pak guns. Our orders are to hold the north-eastern front. "
    AlliesUnitDescription="Yesterday we took the Reichstag from the facists, despite heavy losses we managed to break their lines and destroy the enemy battlegroup. Our orders now are to take the Brandenburger Tor, which is defended by the totally exhausted Mohnke battlegroup. Nevertheless, heavy resistance is expected."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=5
    RoundDuration=40
    BaseMunitionPercentages(0)=45.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=60
    Season=SEASON_Spring
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=-1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=-1,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=-1,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(1)=Class'DHConstruction_PlatoonHQ_USSR'
    RestrictedConstructions(2)=Class'DHConstruction_PlatoonHQ_Germany'
    RestrictedConstructions(3)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(4)=Class'DH_45mmM1937GunConstruction'
    RestrictedConstructions(5)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(6)=Class'DH_Granatwerfer34MortarConstruction'
    RestrictedConstructions(7)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(8)=Class'DH_BM36MortarConstruction'
    RestrictedConstructions(9)=Class'DHConstruction_VehiclePool'
    SetupPhaseDuration=90
    SpawningEnabledTime=80
    bScaleUpPhaseEndReinforcements=false
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=1100,AlliesReinforcements=1000)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=T3485Bonus,VehicleClass=Class'DH_T3485Tank_Berlin',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=6,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_IS2Tank_Berlin',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(2)=(Tag=TigerReinf,VehicleClass=Class'DH_TigerTank_Ardennes',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(4)=(Tag=PakWagon,VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(Tag=SU76Unlock,VehicleClass=Class'DH_SU76Destroyer_Berlin',RespawnTime=90.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(8)=(Tag=ISU,VehicleClass=Class'DH_ISU152Destroyer_Berlin',RespawnTime=400.0,MaxSpawns=1,MaxActive=1)
}
