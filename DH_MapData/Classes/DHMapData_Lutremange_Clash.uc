//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lutremange_Clash.
//==============================================================================

class DHMapData_Lutremange_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Level description: December 1944 (fictional engagement).
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="1st SS and Mixed Forces"
    AlliesUnitName="4th AD, 35th ID"
    AxisUnitDescription="Starting off as Hitler's perosonal guard, the 1st SS Panzer grew to be a full fledged Panzer division.  Supporting the 1st SS are mixed forces of various Axis divisions."
    AlliesUnitDescription="The 4th AD was the spearhead of Patton's 3rd army.  The 35th Division was a National Guard unit until brought to active service for the war, it consists of from Missouri and Kansas."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Environment ---
    TempFahrenheit=12
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Setup phase ---
    SetupPhaseDuration=150
    PhaseEndReinforcements=(AxisReinforcements=20,AlliesReinforcements=20)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=4 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVHTank_SnowOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PantherGTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(3)=(Tag=JagdpantherPool,VehicleClass=Class'DH_JagdpantherTank_Snow',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_StuH42Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1) // Respawn 3:20, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_WirbelwindTank_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(10)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_ShermanTankA_M4A176W_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_GreyhoundArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 25 seconds, unlimited spawns.
    VehiclePools(17)=(Tag=HellcatPool,VehicleClass=Class'DH_HellcatTank_Snow',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_M16Halftrack_Snow',bIsInitiallyActive=true,RespawnTime=360.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 6:00, unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_M7Priest_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTank_M4A3E2_Snow',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.

    // --- Roles ---
    // DH_12thSSRadioman: Radio Operator
    RoleSettings(0)=(Role=Class'DH_12thSSRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTankWinter',Setting=ROLE_Limit,Value=2)

    // DH_USCorporalWinter: Corporal
    RoleSettings(20)=(Role=Class'DH_USCorporalWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USSergeantWinter: Sergeant
    RoleSettings(30)=(Role=Class'DH_USSergeantWinter',Setting=ROLE_Limit,Value=3)

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=5)

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WSSAntiTank_Snow',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleSettings(70)=(Role=Class'DH_WSSFireteamLeader_Winter',Setting=ROLE_Limit,Value=3)

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleSettings(90)=(Role=Class'DH_WSSSquadLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
}
