//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rederitz_Advance.
//==============================================================================

class DHMapData_Rederitz_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Poland
    // Date (medium confidence): Polish 6th Infantry Division in Pomerania.
    Year=1945
    Month=2
    AxisUnitName="V./Fahnenjunker-Regiment 1, Märkisch-Friedland Division, tank destroyer company 'Emil' and Volkssturm supported by assault guns, cannons and mortars"
    AlliesUnitName="18th Regiment, 2nd Fusilier Company, Polish 6th Infantry Division, supported by 1st Varsovian Heavy Artillery Brigade"
    AxisUnitDescription="The village of Rederitz has been heavily fortified and turned into one of the few strongpoints of the main Pomeranian Wall line, and it is our job and our duty to hold it. We have to buy enough time for our armies to reorganise in the rear, which will allow us to perform devastating counter-attacks on the flank of the 1st Belorussian Front heading towards Berlin,"
    AlliesUnitDescription="As an effort to prevent German armies from reorganising in the Pomeranian region for the future counter-attacks, our unit has been tasked with securing the villlage of Rederitz. This heavily fortified town is the last German strongpoint standing in our way to breach the Pomeranian Wall. After weeks on the road, most of our mechanized vehicles have been immobilized due to lack of fuel, so the armored support is very scarce. "
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.53
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=40.0
    TempFahrenheit=14
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Poland',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=5,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=4,MaxActive=1)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=4,MaxActive=1)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=6,MaxActive=3)
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=2)
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=5,MaxActive=5)
    RestrictedConstructions(0)=Class'DH_Pak36ATGunConstruction'
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=36,AlliesReinforcements=33)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=germlogi,VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=germtruck,VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(Tag=pollogi1,VehicleClass=Class'DH_ZiS5vTruckSupport',RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=pollogi2,VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(Tag=poltruck,VehicleClass=Class'DH_ZiS5vTruckTransport',RespawnTime=170.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(Tag=polht,VehicleClass=Class'DH_UniversalCarrierTransport_PolishSnow',RespawnTime=240.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(Tag=germht,VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=200.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(Tag=BA64,VehicleClass=Class'DH_BA64ArmoredCar_PolishSnow',RespawnTime=220.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz251Transport_PolishSnow',bIsInitiallyActive=true,InitialSpawnTimer=360,MaxSpawns=1,MaxActive=1)
    VehiclePools(9)=(Tag=UnlockStug,VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',RespawnTime=180.0,MaxSpawns=3,MaxActive=1)
}
