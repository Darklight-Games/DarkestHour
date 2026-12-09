//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Godolloi_Advance.
//==============================================================================

class DHMapData_Godolloi_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Hungarian Second Army vs 3rd Ukrainian Front near Budapest.
    Year=1944
    Month=12
    AxisUnitName="Remnants of Hungarian Second Army"
    AlliesUnitName="3rd Ukrainian Front"
    AxisUnitDescription="The Second Army had by this time in the war suffered heavy causilties. Especially after the tank battle at Debrecen. Eventhough the battle was a victory for the Axis powers, the Hungarian Second Army had lost most of its tanks which at this point the war were extremely outdated and now only had a handfull of tanks supplied by the Germans. The Second Army would meet its end in the encirclement of Budapest and in the forest surrounding the city. The few survivors would later join the Hungarian Third Army."
    AlliesUnitDescription="The 3rd Ukranian Front had been the spearhead of the Soviet offensives in 1944 and played a role in liberating most of the major cities in the Balkans. The next was to be Budapest. "
    AxisReinforcementInterval=16
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.51
    bHardTeamRatio=true
    TempFahrenheit=28
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    SetupPhaseDuration=120
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=28)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_HetzerDestroyer_SnowOne_Bushes',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_UniversalCarrierTransport_Snow',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank_M4A275W_Soviet_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
}
