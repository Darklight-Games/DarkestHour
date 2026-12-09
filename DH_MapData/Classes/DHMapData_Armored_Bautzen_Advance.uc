//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Bautzen_Advance.
//==============================================================================

class DHMapData_Armored_Bautzen_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Poland
    // Date (high confidence): Battle of Bautzen; Polish 2nd Army vs 4th Panzer Army.
    Year=1945
    Month=4
    AxisUnitName="4th Panzer Army, comprising of Hermann Göring Panzer Division, 17th Infantry Division and the remenants of 545th Volksgrenadier Division"
    AlliesUnitName="Polish 2nd Army, comprising of 1st Polish Armoured Corps and the 5th, 7th, 8th, 9th and 10th Infantry Divisions"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=6
    RoundDuration=0
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(0)=40.0
    TempFahrenheit=55
    SetupPhaseDuration=100
    PhaseEndReinforcements=(AxisReinforcements=50,AlliesReinforcements=54)
    VehiclePools(0)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6)
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(6)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(8)=(VehicleClass=Class'DH_Tiger2BTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=6,MaxActive=2)
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(10)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(12)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(13)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(15)=(VehicleClass=Class'DH_IS2Tank_Late_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(16)=(VehicleClass=Class'DH_SU76Destroyer_Polish',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(17)=(VehicleClass=Class'DH_ISU152Destroyer_Late_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(18)=(VehicleClass=Class'DH_BA64ArmoredCar_Polish',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(19)=(VehicleClass=Class'DH_T3485Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(20)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(21)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(22)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(23)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,MaxSpawns=3,MaxActive=1)
    VehiclePools(24)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(25)=(VehicleClass=Class'DH_UniversalCarrierTransport_Polish',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
}
