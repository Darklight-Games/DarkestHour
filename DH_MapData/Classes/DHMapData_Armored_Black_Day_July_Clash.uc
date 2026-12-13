//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Black_Day_July_Clash.
//==============================================================================

class DHMapData_Armored_Black_Day_July_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Prokhorovka: LSSAH vs 5th Guards Tank Army.
    Year=1943
    Month=7
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="LSSAH"
    AlliesUnitName="5th Guards Tank Army"
    AxisUnitDescription="The German forces involved are primarily from two Waffen-SS divisions, all of which have already suffered losses during the preceding days."
    AlliesUnitDescription="The Soviet 5th Guards Tank army morning assault has failed now pushing them back into a defensive position."

    // --- Round ---
    RoundDuration=50
    NumObjectiveWin=6
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.66
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=85

    // --- Setup phase ---
    SetupPhaseDuration=240
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCarTwo_SS',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIIINTank_CamoThree',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=6) // Respawn 2:30, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=3) // Respawn 1:20, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=1100.0,MaxSpawns=255,MaxActive=2) // Respawn 18:20, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_PanzerIIILTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=8) // Respawn 30 seconds, unlimited spawns.

    // Allies vehicles
    VehiclePools(9)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_UniversalCarrierTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_SU76Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=4) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_WillysJeep_Soviet',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=15) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_T_4GEarlyTank')
    VehiclePools(18)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=5) // Respawn 40 seconds, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_StandardAntiTank: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAntiTank',Setting=ROLE_Limit,Value=4)

    // DH_RKKA_StandardAssault: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_Limit,Value=4)

    // DH_RKKA_TankCrewman: Tank Crewman
    RoleSettings(20)=(Role=Class'DH_RKKA_TankCrewman',Setting=ROLE_Limit,Value=20)
    RoleItems(20)=(Role=Class'DH_RKKA_TankCrewman',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(30)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_RPG43GrenadeWeapon')
    RoleGivenItems(30)=(Role=Class'DH_WSSAntiTank',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WSSAssault: Assault Trooper
    RoleItems(40)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSCombatEngineer: Combat Engineer
    RoleItems(50)=(Role=Class'DH_WSSCombatEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleGivenItems(50)=(Role=Class'DH_WSSCombatEngineer',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(51)=(Role=Class'DH_WSSCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WSSFireteamLeader: Corporal
    RoleItems(60)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSTanker: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=16)
    RoleItems(70)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)
}
