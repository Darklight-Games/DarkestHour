//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Fiere_Advance.
//==============================================================================

class DHMapData_La_Fiere_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates 6 June 1944.
    Year=1944
    Month=6
    AxisUnitName="Grenadier-Regiment 1058"
    AlliesUnitName="505th, 507th and 508th PIR, 82nd Airborne Division"
    AxisUnitDescription="Grenadier-Regiment 1058 has been assigned the defence of a vital river crossing in the small hamlet of La Fiere."
    AlliesUnitDescription="Mixed units of the 82nd Airborne must seize and hold a vital crossing over the Merderet river at the hamlet of La Fiere following a night drop in the early morning hours of June 6th, 1944."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=72
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flakvierling38GunConstruction',Limit=1,MaxActive=1)
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(2)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(4)=Class'DH_AT57GunConstruction'
    RestrictedConstructions(5)=Class'DH_M5GunConstruction'
    SetupPhaseDuration=120
    SpawningEnabledTime=40
    PhaseEndReinforcements=(AxisReinforcements=21,AlliesReinforcements=19)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=kubel,VehicleClass=Class'DH_KubelwagenCar_WH',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
