//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Champs_d'Agonie_Advance.
//==============================================================================

class DHMapData_Champs_dAgonie_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): CCB 3rd Armored vs Panzer Lehr around St Lô; description mentions the breakout.
    Year=1944
    Month=7

    // --- Briefing ---
    AxisUnitName="130. Panzer-Lehr-Division"
    AlliesUnitName="Combat Command B, 3rd Armored Division"
    AxisUnitDescription="As the Americans began pressing inland from Normandy, the elite Panzer Lehr Division was transfered from action against the British and Canadians around Caen to the St. Lo sector around the Vire river. Initially intended to counter-attack and push the Americans back to Carentan, they found themselves unable to breakthrough and instead dug in at various points around St. Lo during the battle."
    AlliesUnitDescription="During the Normandy breakout and battle for St. Lo the 3rd Armored Division “Spearhead” fought numerous battles against German forces and would ultimately prove decisive in supporting the drive that would eventually lead to the capture of the town and subsequent Operation Cobra. "

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=75

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=27)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=100.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:40, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:20, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=2) // Respawn 1:10, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_PantherGTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_JagdpanzerIVL48Destroyer',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=255,MaxActive=1) // Respawn 3:40, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.

    // Allies vehicles
    VehiclePools(9)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_WillysJeep_Airborne',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:20, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=170.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:50, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(15)=(Tag=m1t,VehicleClass=Class'DH_WolverineTank_Early',RespawnTime=50.0,MaxSpawns=255,MaxActive=1) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(17)=(Tag=m1t,VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',RespawnTime=150.0,MaxSpawns=255,MaxActive=1) // Respawn 2:30, unlimited spawns.
}
