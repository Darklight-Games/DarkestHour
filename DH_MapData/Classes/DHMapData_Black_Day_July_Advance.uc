//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Black_Day_July_Advance.
//==============================================================================

class DHMapData_Black_Day_July_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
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
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.48
    bHardTeamRatio=true

    // --- Environment ---
    TempFahrenheit=85

    // --- Setup phase ---
    SetupPhaseDuration=170
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=30)

    // --- Vehicles ---
    MaxTeamVehicles(0)=4 // Axis.
    MaxTeamVehicles(1)=6 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCarTwo_SS',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIIINTank_CamoThree',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=5,MaxActive=1) // Respawn 1:15.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=255,MaxActive=2) // Respawn 1:15, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(6)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=6,MaxActive=2) // Respawn 5:00.
    VehiclePools(7)=(VehicleClass=Class'DH_PanzerIIILTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_T3476Tank_German',bIsInitiallyActive=true,RespawnTime=1500.0,MaxSpawns=1,MaxActive=1) // Respawn 25:00.

    // Allies vehicles
    VehiclePools(9)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_UniversalCarrierTransport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_KV1sTank_Green',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=4,MaxActive=1) // Respawn 2:00.
    VehiclePools(13)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.
    VehiclePools(14)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,MaxSpawns=12,MaxActive=2)
    VehiclePools(16)=(Tag=kv1e,VehicleClass=Class'DH_KV1ETank',RespawnTime=300.0,MaxSpawns=2,MaxActive=1) // Respawn 5:00.
    VehiclePools(17)=(Tag=ISU152,VehicleClass=Class'DH_ISU152Destroyer',RespawnTime=240.0,MaxSpawns=2,MaxActive=1) // Respawn 4:00.

    // --- Roles ---
    // DH_RKKA_GreenTelogreikaAntiTank: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_RPG43GrenadeWeapon')

    // DH_RKKA_GreenTelogreikaAssault: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_GreenTelogreikaAssault',Setting=ROLE_Limit,Value=4)

    // DH_RKKA_GreenTelogreikaGunner: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_GreenTelogreikaGunner',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_GreenTelogreikaRadioOperatorEarly: Radio Operator
    RoleSettings(30)=(Role=Class'DH_RKKA_GreenTelogreikaRadioOperatorEarly',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_GreenTelogreikaRifleman: Rifleman
    RoleItems(40)=(Role=Class'DH_RKKA_GreenTelogreikaRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_GreenTelogreikaSniperEarly: Sniper
    RoleSettings(50)=(Role=Class'DH_RKKA_GreenTelogreikaSniperEarly',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_GreenTelogreikaSquadLeader: Squad Leader
    RoleSettings(60)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TankCrewman: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_RKKA_TankCrewman',Setting=ROLE_Limit,Value=6)

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(80)=(Role=Class'DH_WSSAntiTank',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(81)=(Role=Class'DH_WSSAntiTank',Item="dh_weapons.dh_glweapon")

    // DH_WSSAssault: Assault Trooper
    RoleItems(90)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSCombatEngineer: Combat Engineer
    RoleItems(100)=(Role=Class'DH_WSSCombatEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleGivenItems(100)=(Role=Class'DH_WSSCombatEngineer',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(101)=(Role=Class'DH_WSSCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WSSFireteamLeader: Corporal
    RoleItems(110)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(111)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(112)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSGunner: Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit,Value=3)

    // DH_WSSRadioman: Radio Operator
    RoleSettings(130)=(Role=Class'DH_WSSRadioman',Setting=ROLE_Limit,Value=2)

    // DH_WSSTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=4)
    RoleItems(140)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(141)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
}
