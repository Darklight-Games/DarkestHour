//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Yaryshivka_Domination.
//==============================================================================

class DHMapData_Armored_Yaryshivka_Domination extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Spring 1943, dying days of the Donets campaign (fictional clash).
    Year=1943
    Month=3
    AxisUnitName="Großdeutschland Panzergrenadier Division"
    AlliesUnitName="69th Soviet Army"
    AxisUnitDescription="Your objective is to continue the offensive in the direction of Belgorod and continue to push the Soviet 40th and 69th armies in front of you. We have been engaged with these armies since the start of March. The offensive will not last much longer as our troops are exhausted and the weather is turning for the worst, so make the best of the time and resources you have."
    AlliesUnitDescription="We have been engaged with the Germans since the the start of March and are falling back on Belgorod. Target their heavy Tiger tanks first, as if we can dent them here and the rains arrive as expected, their offensive will grind to a halt."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=60
    AlliesToAxisRatio=0.55
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=85
    Season=SEASON_Spring
    MaxTeamVehicles(0)=15
    MaxTeamVehicles(1)=15
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVF1Tank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6)
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(3)=(VehicleClass=Class'DH_TigerTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=5)
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_KV1sTank_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(8)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(9)=(VehicleClass=Class'DH_PanzerIIILTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(10)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
}
