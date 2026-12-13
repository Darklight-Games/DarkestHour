//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Ogledow_Clash.
//==============================================================================

class DHMapData_Ogledow_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): RO Hist and Tac Guide: Ogledow, Poland, 12 August 1944.
    Year=1944
    Month=8
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="18th Panzer Division"
    AlliesUnitName="RKKA 7th Mechanised Corps"
    AxisUnitDescription="Elements of the 18th Panzer Division, 47th Panzer Corps, 2nd Panzer Group"
    AlliesUnitDescription="Mixed units of the RKKA 1st Motorized Rifle Division, 7th Mechanised Corps, 20th Army."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    DangerZoneNeutral=192

    // --- Environment ---
    TempFahrenheit=50

    // --- Setup phase ---
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=27)

    // --- Vehicles ---
    MaxTeamVehicles(0)=3 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=7,MaxActive=1) // Respawn 3:00.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20.
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1) // Respawn 1:20, unlimited spawns.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2) // Respawn 3:00, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_IS2Tank',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=11,MaxActive=2) // Respawn 3:40.
    VehiclePools(10)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00.
    VehiclePools(11)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,RespawnTime=130.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:10.
    VehiclePools(13)=(VehicleClass=Class'DH_Sdkfz251Transport_Soviet',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_T3485Tank_CamoA',bIsInitiallyActive=true,RespawnTime=22.0,MaxSpawns=2,MaxActive=1) // Respawn 22 seconds.
    VehiclePools(15)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_WillysJeep_Soviet',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 10:00, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_StandardAntiTankLate: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAntiTankLate',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(2)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_StandardAntiTankLate',Item="")

    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=6)
    RolePawns(10)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicNocoatLatePawn',Weight=1.0)

    // DH_RKKA_StandardEngineerLate: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_StandardFireteamLeaderLate: Fireteam Leader
    RoleItems(30)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_AVT40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_StandardGunnerLate: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_RKKA_StandardGunnerLate',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardSniperLate: Sniper
    RoleSettings(50)=(Role=Class'DH_RKKA_StandardSniperLate',Setting=ROLE_Limit,Value=2)
    RolePawns(50)=(Role=Class'DH_RKKA_StandardSniperLate',PawnClass=Class'DH_SovietTunicNocoatLatePawn',Weight=1.0)

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleItems(60)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')
    RoleItems(61)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_WHAntiTankC: Tank Hunter
    RoleItems(70)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(70)=(Role=Class'DH_WHAntiTankC',Item="DH_Weapons.DH_PanzerSchreckWeapon")

    // DH_WHAssaultC: Assault Trooper
    RoleItems(80)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')

    // DH_WHCombatEngineerC: Combat Engineer
    RoleSettings(90)=(Role=Class'DH_WHCombatEngineerC',Setting=ROLE_Limit,Value=3)
    RoleGivenItems(90)=(Role=Class'DH_WHCombatEngineerC',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(91)=(Role=Class'DH_WHCombatEngineerC',Item="DH_weapons.dh_glweapon")

    // DH_WHFireteamLeaderC: Corporal
    RoleItems(100)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleGivenItems(100)=(Role=Class'DH_WHFireteamLeaderC',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHGunnerC: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=3)

    // DH_WHSniper: Sniper
    RoleItems(120)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon')
    RoleItems(121)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon')

    // DH_WHSquadLeaderC: Sergeant
    RoleItems(130)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(132)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon')
    RoleGivenItems(130)=(Role=Class'DH_WHSquadLeaderC',Item="")

    // DH_WHTanker: Tank Crewman
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
}
