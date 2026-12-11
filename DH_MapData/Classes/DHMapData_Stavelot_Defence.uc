//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Stavelot_Defence.
//==============================================================================

class DHMapData_Stavelot_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    // Date (high confidence): Description dates December 17.
    Year=1944
    Month=12
    AxisUnitName="Kamfgruppe “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="Task Force Hansen, 825th TDB"
    AxisUnitDescription="The Stavelot Bridge is the only intact bridge over the Amblève river capable of supporting the weight of our tanks.  We must capture it without hesitation and open the road toward Trois-Ponts."
    AlliesUnitDescription="Your Company arrived yesterday evening on December 17th in the town of Stavelot.  After unsuccessful attempts to blow up the bridge, we are forced to defend the town.  Use the fifty-sevens to slow the enemy down enough to bring in the tank destroyers.  Try to flank the heavier armor or ambush them."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=15
    RoundDuration=0
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=2)
    RestrictedConstructions(0)=Class'DHConstruction_PlatoonHQ_USA'
    RestrictedConstructions(1)=Class'DHConstruction_PlatoonHQ_Germany'
    RestrictedConstructions(2)=Class'DH_M116GunConstruction'
    RestrictedConstructions(3)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(4)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(5)=Class'DH_M1MortarConstruction'
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=32)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,InitialSpawnTimer=90,RespawnTime=120.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_M16Halftrack_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
