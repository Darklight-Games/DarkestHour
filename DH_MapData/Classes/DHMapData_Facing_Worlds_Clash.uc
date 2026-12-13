//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Facing_Worlds_Clash.
//==============================================================================

class DHMapData_Facing_Worlds_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Defence'

    // --- Briefing ---
    AxisUnitName="Nazis from the Moon"
    AlliesUnitName="League of Nations 355th Special Space Brigade"
    AxisUnitDescription="Axis"
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=15
    AxisReinforcementInterval=1
    AlliesReinforcementInterval=1
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=-50

    // --- Setup phase ---
    SetupPhaseDuration=0
    SpawningEnabledTime=0
    PhaseEndReinforcements=(AxisReinforcements=14,AlliesReinforcements=14)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_JagdtigerTank',bIsInitiallyActive=true,InitialSpawnTimer=1,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Marder3MDestroyer_SnowSolidWhite',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(2)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.

    // --- Roles ---
    // DH_12thSSAntiTank: Tank Hunter
    RoleGivenItems(0)=(Role=Class'DH_12thSSAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_12thSSAssault: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_12thSSAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(11)=(Role=Class'DH_12thSSAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(10)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP41Weapon')

    // DH_12thSSCombatEngineer: Combat Engineer
    RoleItems(20)=(Role=Class'DH_12thSSCombatEngineer',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon')
    RoleItems(21)=(Role=Class'DH_12thSSCombatEngineer',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB38Weapon')
    RoleGivenItems(20)=(Role=Class'DH_12thSSCombatEngineer',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(21)=(Role=Class'DH_12thSSCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_12thSSFireteamLeader: Corporal
    RoleItems(30)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_FG42Weapon')

    // DH_12thSSRadioman: Radio Operator
    RoleSettings(40)=(Role=Class'DH_12thSSRadioman',Setting=ROLE_Limit,Value=255) // Unlimited.

    // DH_12thSSRifleman: Rifleman
    RoleItems(50)=(Role=Class'DH_12thSSRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_VK98Weapon')

    // DH_12thSSSquadLeader: Sergeant
    RoleItems(60)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41Weapon')

    // DH_RKKA_StandardAntiTank: Anti-Tank Soldier
    RoleItems(70)=(Role=Class'DH_RKKA_StandardAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_KorovinWeapon')
    RoleGivenItems(70)=(Role=Class'DH_RKKA_StandardAntiTank',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(71)=(Role=Class'DH_RKKA_StandardAntiTank',Item="DH_Weapons.DH_RPG43GrenadeWeapon")

    // DH_RKKA_StandardAssault: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(81)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(80)=(Role=Class'DH_RKKA_StandardAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon')
    RoleItems(81)=(Role=Class'DH_RKKA_StandardAssault',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPS43Weapon')

    // DH_RKKA_StandardRifleman: Rifleman
    RoleItems(90)=(Role=Class'DH_RKKA_StandardRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')

    // DH_RKKA_StandardSniper: Sniper
    RoleSettings(100)=(Role=Class'DH_RKKA_StandardSniper',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Sniper)
    RoleItems(100)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon')
    RoleItems(101)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(102)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(103)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Grenade,Index=1,Item=Class'DH_RDG1SmokeGrenadeWeapon')

    // DH_USAntiTank1st: Anti-Tank Soldier
    RoleItems(110)=(Role=Class'DH_USAntiTank1st',Slot=SLOT_Primary,Index=2,Item=Class'DH_StenMkIIWeapon')
    RoleGivenItems(110)=(Role=Class'DH_USAntiTank1st',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(111)=(Role=Class'DH_USAntiTank1st',Item="")

    // DH_USEngineer1st: Combat Engineer
    RoleSettings(120)=(Role=Class'DH_USEngineer1st',Setting=ROLE_Limit,Value=1)
    RoleSettings(121)=(Role=Class'DH_USEngineer1st',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(120)=(Role=Class'DH_USEngineer1st',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon')
    RoleGivenItems(120)=(Role=Class'DH_USEngineer1st',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(121)=(Role=Class'DH_USEngineer1st',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(122)=(Role=Class'DH_USEngineer1st',Item="DH_Equipment.DHShovelItem_US")

    // DH_USPlatoonMG1st: Machine-Gunner
    RoleSettings(130)=(Role=Class'DH_USPlatoonMG1st',Setting=ROLE_Limit,Value=2)

    // DH_USRifleman1st: Rifleman
    RoleItems(140)=(Role=Class'DH_USRifleman1st',Slot=SLOT_Primary,Index=1,Item=Class'DH_EnfieldNo4Weapon')

    // DH_USSniper1st: Sniper
    RoleItems(150)=(Role=Class'DH_USSniper1st',Slot=SLOT_Primary,Index=1,Item=Class'DH_EnfieldNo4ScopedWeapon')
    RoleItems(151)=(Role=Class'DH_USSniper1st',Slot=SLOT_Secondary,Index=1,Item=Class'DH_EnfieldNo2Weapon')

    // DH_USSquadMG1st: Light Machine-Gunner
    RoleSettings(160)=(Role=Class'DH_USSquadMG1st',Setting=ROLE_Limit,Value=1)
    RoleItems(160)=(Role=Class'DH_USSquadMG1st',Slot=SLOT_Primary,Index=1,Item=Class'DH_BrenWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(170)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleItems(170)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIIWeapon')
    RoleItems(171)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Secondary,Index=1,Item=Class'DH_EnfieldNo2Weapon')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(180)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=4)
}
