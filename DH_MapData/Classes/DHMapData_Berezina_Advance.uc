//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Berezina_Advance.
//==============================================================================

class DHMapData_Berezina_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: Panzer Group 2 racing across western Russia after Minsk fell.
    Year=1941
    Month=7
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="18th Panzer Division"
    AlliesUnitName="RKKA 7th Mechanised Corps"
    AxisUnitDescription="Elements of the 18th Panzer Division, 47th Panzer Corps, 2nd Panzer Group"
    AlliesUnitDescription="Mixed units of the RKKA 1st Motorized Rifle Division, 7th Mechanised Corps, 20th Army."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.495
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=75.0 // Axis.
    BaseMunitionPercentages(1)=45.0 // Allies.

    // --- Environment ---
    TempFahrenheit=80

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(1)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(2)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(3)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(4)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(5)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(6)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(7)=Class'DH_45mmM1942GunConstruction'

    // Allies constructions
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1937GunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=100
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=28)

    // --- Vehicles ---
    MaxTeamVehicles(0)=3 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_EarlyEast',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVF1Tank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIIIJTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3) // Respawn 2:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzTransport_EarlyEast',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(5)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(6)=(Tag=KV1,VehicleClass=Class'DH_KV1ETank',RespawnTime=1200.0,MaxSpawns=2,MaxActive=1) // Respawn 20:00.
    VehiclePools(7)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1) // Respawn 5:00.
    VehiclePools(8)=(VehicleClass=Class'DH_BT7Tank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:20, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_StandardAntiTankEarly: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAntiTankEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_StandardAntiTankEarly',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(1)=(Role=Class'DH_RKKA_StandardAntiTankEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895Weapon')

    // DH_RKKA_StandardAssaultEarly: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_StandardAssaultEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_RKKA_StandardAssaultEarly',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_StandardEngineerEarly: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_StandardEngineerEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT38Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_StandardGunnerEarly: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardGunnerEarly',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_RKKA_StandardGunnerEarly',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_StandardSquadLeaderEarly: Squad Leader
    RoleItems(40)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TankCrewman: Tank Crewman
    RoleItems(50)=(Role=Class'DH_RKKA_TankCrewman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon')

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(61)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(60)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(61)=(Role=Class'DH_WHAntiTank',Item="DH_weapons.dh_glweapon")

    // DH_WHAssault: Assault Trooper
    RoleSettings(70)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=1)
    RoleItems(70)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon')

    // DH_WHCombatEngineer: Combat Engineer
    RoleItems(80)=(Role=Class'DH_WHCombatEngineer',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleGivenItems(80)=(Role=Class'DH_WHCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeader: Corporal
    RoleItems(90)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(101)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')

    // DH_WHRadioman: Radio Operator
    RoleItems(110)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(111)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')

    // DH_WHSniper: Sniper
    RoleItems(120)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHSquadLeader: Sergeant
    RoleItems(130)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon')
    RoleGivenItems(130)=(Role=Class'DH_WHSquadLeader',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHTanker: Tank Crewman
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(141)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
