//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_AlteZiegelei_Stalemate.
//==============================================================================

class DHMapData_Armored_AlteZiegelei_Stalemate extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Domination'

    // --- Briefing ---
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=60
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=48

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_VehiclePool',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // Allies constructions
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_VehiclePool',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=4) // Unlimited total.

    // --- Setup phase ---
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=36 // Axis.
    MaxTeamVehicles(1)=36 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_JagdpantherTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_TigerTank_Ardennes',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=1) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=6) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=2) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=1) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=1) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=1) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_KubelwagenCar_SS',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=1) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_PantherDTank',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=2) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=2) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=1) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=1) // Respawn 35 seconds, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3) // Respawn 2:00, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',bIsInitiallyActive=true,RespawnTime=35.0,MaxSpawns=255,MaxActive=1) // Respawn 35 seconds, unlimited spawns.

    // Allies vehicles
    VehiclePools(15)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_HellcatTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(24)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(25)=(VehicleClass=Class'DH_ShermanTankB_M4A176W',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=5) // Respawn 10 seconds, unlimited spawns.
    VehiclePools(26)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3) // Respawn 2:00, unlimited spawns.
    VehiclePools(27)=(VehicleClass=Class'DH_ShermanTank_M4A3E8',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=16)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_USAntiTank1st: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTank1st',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_USAntiTank1st',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USAntiTank1st',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(12)=(Role=Class'DH_USAntiTank1st',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M1GrenadeWeapon')
    RoleGivenItems(10)=(Role=Class'DH_USAntiTank1st',Item="DH_Weapons.DH_BazookaM9Weapon")
    RoleGivenItems(11)=(Role=Class'DH_USAntiTank1st',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USEngineer1st: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineer1st',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USEngineer1st',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleGivenItems(20)=(Role=Class'DH_USEngineer1st',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(21)=(Role=Class'DH_USEngineer1st',Item="DH_Equipment.DHBinocularsItem")

    // DH_USPlatoonMG1st: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_USPlatoonMG1st',Setting=ROLE_Limit,Value=2)
    RoleSettings(31)=(Role=Class'DH_USPlatoonMG1st',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleItems(30)=(Role=Class'DH_USPlatoonMG1st',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(31)=(Role=Class'DH_USPlatoonMG1st',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleGivenItems(30)=(Role=Class'DH_USPlatoonMG1st',Item="DH_Equipment.DHBinocularsItem")

    // DH_USRadioOperator1st: Radio Operator
    RoleSettings(40)=(Role=Class'DH_USRadioOperator1st',Setting=ROLE_Limit,Value=2)
    RoleSettings(41)=(Role=Class'DH_USRadioOperator1st',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SemiAuto)
    RoleItems(40)=(Role=Class'DH_USRadioOperator1st',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon')
    RoleItems(41)=(Role=Class'DH_USRadioOperator1st',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(42)=(Role=Class'DH_USRadioOperator1st',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleGivenItems(40)=(Role=Class'DH_USRadioOperator1st',Item="DH_Equipment.DH_USRadioItem")
    RoleGivenItems(41)=(Role=Class'DH_USRadioOperator1st',Item="DH_Equipment.DHBinocularsItem")

    // DH_USRifleman1st: Rifleman
    RoleItems(50)=(Role=Class'DH_USRifleman1st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon')
    RoleItems(51)=(Role=Class'DH_USRifleman1st',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(52)=(Role=Class'DH_USRifleman1st',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USSergeant1st: Sergeant
    RoleSettings(60)=(Role=Class'DH_USSergeant1st',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(60)=(Role=Class'DH_USSergeant1st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleGivenItems(60)=(Role=Class'DH_USSergeant1st',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSquadMG1st: Light Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_USSquadMG1st',Setting=ROLE_Limit,Value=3)
    RoleSettings(71)=(Role=Class'DH_USSquadMG1st',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleItems(70)=(Role=Class'DH_USSquadMG1st',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(71)=(Role=Class'DH_USSquadMG1st',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleGivenItems(70)=(Role=Class'DH_USSquadMG1st',Item="DH_Equipment.DHBinocularsItem")

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=18)
    RoleItems(80)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(81)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon')
    RoleItems(82)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon')
    RoleItems(83)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(84)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(90)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(90)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon')
    RoleItems(91)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(92)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')

    // DH_WSSCombatEngineer: Combat Engineer
    RoleItems(100)=(Role=Class'DH_WSSCombatEngineer',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(100)=(Role=Class'DH_WSSCombatEngineer',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(101)=(Role=Class'DH_WSSCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WSSGunner: Machine-Gunner
    RoleItems(110)=(Role=Class'DH_WSSGunner',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(111)=(Role=Class'DH_WSSGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WSSRadioman: Radio Operator
    RoleSettings(120)=(Role=Class'DH_WSSRadioman',Setting=ROLE_Limit,Value=2)
    RoleItems(120)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(120)=(Role=Class'DH_WSSRadioman',Item="DH_Equipment.DH_GerRadioItem")
    RoleGivenItems(121)=(Role=Class'DH_WSSRadioman',Item="DH_Equipment.DHBinocularsItem")

    // DH_WSSRifleman: Rifleman
    RoleItems(130)=(Role=Class'DH_WSSRifleman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')

    // DH_WSSSquadLeader: Sergeant
    RoleSettings(140)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(140)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(141)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon')
}
