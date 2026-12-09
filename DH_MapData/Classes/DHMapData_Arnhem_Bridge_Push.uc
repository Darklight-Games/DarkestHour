//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Arnhem_Bridge_Push.
//==============================================================================

class DHMapData_Arnhem_Bridge_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    AlliedNation=NATION_Britain
    // Date (high confidence): Arnhem: 1st Airborne vs II SS Panzer Corps.
    Year=1944
    Month=9
    AxisUnitName="II SS Panzer Corps"
    AlliesUnitName="1st Airborne Division 'Red Devils'"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=30
    AlliesToAxisRatio=0.45
    BaseMunitionPercentages(1)=45.0
    bIsDangerZoneInitiallyEnabled=false
    Season=SEASON_Autumn
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=0
    VehiclePools(0)=(Tag=recon,VehicleClass=Class'DH_Sdkfz2341ArmoredCar',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=6,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=recon,VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(Tag=tank,VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=tank,VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1)
}
