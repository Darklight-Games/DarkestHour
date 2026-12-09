//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rabenheck_Advance.
//==============================================================================

class DHMapData_Rabenheck_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): 22nd Infantry in the Hürtgen Forest.
    Year=1944
    Month=11
    AxisUnitName="275. Infanterie-Division, Supported by 116. Panzer-Division and Static Defenses"
    AlliesUnitName=" 22nd Infantry Regiment, 4th Infantry Division"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=55
    Season=SEASON_Autumn
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7)
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=33,AlliesReinforcements=33)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=trc1,VehicleClass=Class'DH_GMCTruckTransport',RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=trc2,VehicleClass=Class'DH_GMCTruckSupport',RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=pziv,VehicleClass=Class'DH_HetzerDestroyer_Bushes',RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(Tag=shr1,VehicleClass=Class'DH_ShermanTank_M4A375W',RespawnTime=50.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(Tag=shgernm,VehicleClass=Class'DH_WolverineTank_Early',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(Tag=hastrs,VehicleClass=Class'DH_M3A1HalftrackTransport',RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(Tag=Jeep,VehicleClass=Class'DH_WillysJeep_Roof',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=sdfz,VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(Tag=sher15,VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(Tag=opl,VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(Tag=jumbo,VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',MaxSpawns=1,MaxActive=1)
}
