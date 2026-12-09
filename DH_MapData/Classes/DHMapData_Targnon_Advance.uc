//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Targnon_Advance.
//==============================================================================

class DHMapData_Targnon_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Kampfgruppe Peiper at Targnon.
    Year=1944
    Month=12
    AxisUnitName="KG “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="30th ID, 119th Regiment, 3rd Batallion supported by M10s from the 740th Tank Battalion"
    AxisUnitDescription="From: Kampfgruppe Peiper||To: HQ 1. SS Panzer-Divison Liebstandarte||“We have taken the town of Stoumont and now must take Targnon to continue our advance. Americans have set up defence in the town with M10 Tank Destroyers, they are no match for our Panthers.”"
    AlliesUnitDescription="From: 3rd Bn., 119th Infantry Regt.||To: HQ 30th US Infantry Division||“The advancing SS and Fallshirmjäger troopers have seized Stoumont from us. We have retreated to the town of Targnon. We cannot let them gain any more ground, We must hold.”||Maj. McCowen"
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.49
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=38
    Season=SEASON_Autumn
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=3,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=21,AlliesReinforcements=24)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank',RespawnTime=60.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(1)=(Tag=panther2,VehicleClass=Class'DH_PantherGTank_ArdennesTwo',RespawnTime=60.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(2)=(Tag=Sherman76,VehicleClass=Class'DH_ShermanTank_M4A376W',RespawnTime=60.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(3)=(Tag=PanzerIV,VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(Tag=Sherman75,VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
