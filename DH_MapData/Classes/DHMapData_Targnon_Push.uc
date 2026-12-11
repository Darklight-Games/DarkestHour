//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Targnon_Push.
//==============================================================================

class DHMapData_Targnon_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): Kampfgruppe Peiper at Targnon.
    Year=1944
    Month=12
    AxisUnitName="KG “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="30th ID, 119th Regiment, 3rd Batallion supported by M10s from the 740th Tank Battalion"
    AxisUnitDescription="From: Kampfgruppe Peiper||To: HQ 1. SS Panzer-Divison Liebstandarte||“We have taken the town of Stoumont and now must take Targnon to continue our advance. Americans have set up defence in the town with M10 Tank Destroyers, they are no match for our Panthers.”"
    AlliesUnitDescription="From: 3rd Bn., 119th Infantry Regt.||To: HQ 30th US Infantry Division||“The advancing SS and Fallshirmjäger troopers have seized Stoumont from us. We have retreated to the town of Targnon. We cannot let them gain any more ground, We must hold.”||Maj. McCowen"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=5
    TempFahrenheit=38
    Season=SEASON_Winter
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank',RespawnTime=60.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(1)=(Tag=panther2,VehicleClass=Class'DH_PantherGTank_ArdennesTwo',RespawnTime=60.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(2)=(Tag=Sherman76,VehicleClass=Class'DH_ShermanTank_M4A376W',RespawnTime=60.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(3)=(Tag=PanzerIV,VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(Tag=Sherman75,VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
}
