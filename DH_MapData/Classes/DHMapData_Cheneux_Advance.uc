//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Cheneux_Advance.
//==============================================================================

class DHMapData_Cheneux_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates December 20.
    Year=1944
    Month=12
    AxisUnitName="SS-Panzergrenadier-Regiment 2, 1. SS-Panzerdivision LSSAH and Luftwaffe leichte Flak-Sturm-Abteilung 84"
    AlliesUnitName="1st Battalion, 504th PIR, 82nd Airborne Division"
    AxisUnitDescription="December 20-21, 1944. While the bulk of KG Peiper is fighting in Stoumont, our regiment has been tasked with holding our only Bridgehead across the Amblève river. Maintaining control of Cheneux and its bridge is vital if we're to resume our advance once supply lines are restored, and no doubt the Americans will attempt to take it from us. We've received a Flak Battalion and some mixed armor as support."
    AlliesUnitDescription="December 20-21, 1944. The Germans currently hold a vital crossing over the Amblève river at the town of Cheneux. Our objective is to seize the town and eliminate this dangerous bridgehead. The bulk of German forces are currently fighting for Stoumont, but reconnaissance shows the town is still heavily defended by SS-Panzergrenadiers and Luftwaffe Flak troops. "
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=18
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
    SetupPhaseDuration=180
    SpawningEnabledTime=40
    TeamAddSpawningEnabledTime(0)=50
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=26)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=Puma,VehicleClass=Class'DH_Sdkfz2342ArmoredCar_Snow',RespawnTime=180.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank_Snow',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(Tag=KT,VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',RespawnTime=600.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,InitialSpawnTimer=240,RespawnTime=240.0,MaxSpawns=12,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowOne',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=60.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(Tag=Wirble,VehicleClass=Class'DH_WirbelwindTank_Snow',MaxSpawns=1,MaxActive=1)
    VehiclePools(8)=(Tag=KT,VehicleClass=Class'DH_Sdkfz2341ArmoredCar_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1)
}
