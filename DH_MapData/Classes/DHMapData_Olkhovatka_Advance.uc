//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Olkhovatka_Advance.
//==============================================================================

class DHMapData_Olkhovatka_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Kursk north: XLVII Panzer Corps at Olkhovatka.
    Year=1943
    Month=7
    AxisUnitName="XLVII. Panzerkorps"
    AlliesUnitName="17th Guards Rifle Corps"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.49
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=3)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=2)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=-1,MaxActive=3)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(2)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(3)=Class'DH_45mmM1937GunConstruction'
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=23)
    MaxTeamVehicles(0)=3
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIIINTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=75.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(8)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(9)=(VehicleClass=Class'DH_KV1ETank',bIsInitiallyActive=true,InitialSpawnTimer=250,RespawnTime=250.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=250.0,MaxSpawns=6,MaxActive=2)
    VehiclePools(11)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1)

    // DH_RKKA_StandardAntiTank: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_StandardAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_StandardAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_RPG43GrenadeWeapon')

    // DH_RKKA_StandardAssault: Assault Trooper
    RoleItems(10)=(Role=Class'DH_RKKA_StandardAssault',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_RKKA_StandardEngineer: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_StandardEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_StandardGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardGunner',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardSniper: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_StandardSniper',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardSquadLeader: Squad Leader
    RoleItems(50)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_RKKA_TankCrewman: Tank Crewman
    RoleItems(60)=(Role=Class'DH_RKKA_TankCrewman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(70)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHAssault: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_WHAssault',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M34GrenadeWeapon')

    // DH_WHCombatEngineer: Combat Engineer
    RoleSettings(90)=(Role=Class'DH_WHCombatEngineer',Setting=ROLE_Limit,Value=3)
    RoleGivenItems(90)=(Role=Class'DH_WHCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeader: Corporal
    RoleItems(100)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(102)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(103)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)

    // DH_WHSniper: Sniper
    RoleItems(120)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(121)=(Role=Class'DH_WHSniper',Slot=SLOT_Secondary,Index=2,Item=Class'DH_C96Weapon')

    // DH_WHSquadLeader: Sergeant
    RoleItems(130)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
    RoleItems(131)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon')

    // DH_WHTanker: Tank Crewman
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
}
