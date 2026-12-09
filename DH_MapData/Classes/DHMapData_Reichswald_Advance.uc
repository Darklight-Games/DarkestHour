//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Reichswald_Advance.
//==============================================================================

class DHMapData_Reichswald_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): 53rd Welsh Division: Operation Veritable.
    Year=1945
    Month=2
    AxisUnitName="84th Division (1062nd Grenadier Regiment)"
    AlliesUnitName="53rd (Welsh) Infantry Division Supported by Armor of the 9th Royal Tank Regiment"
    AxisUnitDescription="84th Division are tasked with holding key junctions in the Reichswald forest to stall the Allied advance to the Rhein River. Strong defensive positions have been prepared with excellent fields of fire, and some limited armor support has been allocated in the form of theSchwere Panzerjager Abteilung 655. Make use of the terrain advantage and delay the British advance as long as possible."
    AlliesUnitDescription="Infantry and armor of the 53rd (Welsh) Infantry Division are tasked with clearing German hardpoints and artillery positions in the Reichswald forest as part of Operation Veritable. The terrain is a mix of deforested defensive positions and dense woods. The Commonwealth forces must utilize their superior armor and artillery support, or flank through the dense forest cover to overwhelm the prepared German positions."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=18
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=32
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=3,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak36ATGunConstruction'
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=25)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=120.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz105Transport_Camo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(Tag=secondline_tank,VehicleClass=Class'DH_Cromwell95mmTank',RespawnTime=120.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=8,MaxActive=2)
    VehiclePools(7)=(Tag=FirstLineTaken,VehicleClass=Class'DH_JagdpantherTank',RespawnTime=180.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(Tag=FirstLineTaken,VehicleClass=Class'DH_AchillesTank',RespawnTime=90.0,MaxSpawns=4,MaxActive=1)
}
