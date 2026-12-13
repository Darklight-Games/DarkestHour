//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-MyshkovaRiver_Advance.
//==============================================================================

class DHMapData_MyshkovaRiver_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Operation Winter Storm.
    Year=1942
    Month=12
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Army Group Hoth of 6th Panzer Division"
    AlliesUnitName="Soviet Second Guards Army"
    AxisUnitDescription="This unit was formed under Colonel-General Hermann Hoth to spearhead the breakthough to the encircled Sixth Army."
    AlliesUnitDescription="This unit played a major part in the success of Operation Uranus, but has now been diverted to prevent the 6th Panzer's attempt to relieve the Sixth Army."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=4
    AxisReinforcementInterval=16
    AlliesReinforcementInterval=22
    AlliesToAxisRatio=0.48
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=50.0 // Allies.

    // --- Environment ---
    TempFahrenheit=16
    Season=SEASON_Winter

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(3)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(4)=Class'DHConstruction_VehiclePool'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6) // Unlimited total.

    // Allies constructions
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=6,MaxActive=3)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=6,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=32)

    // --- Vehicles ---
    MaxTeamVehicles(0)=3 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=pz4,VehicleClass=Class'DH_PanzerIVGEarlyTank_Snow',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=140.0,MaxSpawns=255,MaxActive=1) // Respawn 2:20, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(3)=(Tag=Pz3L,VehicleClass=Class'DH_PanzerIIILTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=2) // Respawn 2:20, unlimited spawns.
    VehiclePools(4)=(Tag=pz3n,VehicleClass=Class'DH_PanzerIIINTank_SnowTwo',RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(6)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=2) // Respawn 2:30, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(9)=(Tag=T34,VehicleClass=Class'DH_T3476_42TankSnow',RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_SnowSniperEarly: Sniper
    RoleItems(0)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130ScopedWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')
    RoleItems(4)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895BramitWeapon')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleItems(10)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon')
    RoleItems(11)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_RKKA_TanTelogreikaAntiTankEarly_Winter: Anti-Tank Soldier
    RoleSettings(20)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly_Winter',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly_Winter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_RDG1SmokeGrenadeWeapon')

    // DH_RKKA_TanTelogreikaAssaultEarly_Winter: Assault Trooper
    RoleItems(30)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(31)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TanTelogreikaEngineerEarly_Winter: Combat Engineer
    RoleSettings(40)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(41)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_TanTelogreikaFireteamLeaderEarly_Winter: Fireteam Leader
    RoleSettings(50)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderEarly_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_20rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(51)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(52)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_RKKA_TanTelogreikaGunnerEarly_Winter: Machine-Gunner
    RoleItems(60)=(Role=Class'DH_RKKA_TanTelogreikaGunnerEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon')

    // DH_RKKA_TanTelogreikaGunnerEarly_Winter (instance 1): Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_RKKA_TanTelogreikaGunnerEarly_Winter',Instance=1,Setting=ROLE_Limit,Value=2)

    // DH_RKKA_TanTelogreikaRadioOperatorEarly_Winter: Radio Operator
    RoleItems(80)=(Role=Class'DH_RKKA_TanTelogreikaRadioOperatorEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(81)=(Role=Class'DH_RKKA_TanTelogreikaRadioOperatorEarly_Winter',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter: Squad Leader
    RoleSettings(90)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(91)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(92)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_WHAssault_Snow: Assault Trooper
    RoleSettings(100)=(Role=Class'DH_WHAssault_Snow',Setting=ROLE_Limit,Value=2)

    // DH_WHAssault_SnowTwo: Assault Trooper
    RoleSettings(110)=(Role=Class'DH_WHAssault_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleItems(110)=(Role=Class'DH_WHAssault_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHAssault_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHCombatEngineer_SnowTwo: Combat Engineer
    RoleSettings(120)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleItems(120)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M34GrenadeWeapon')
    RoleGivenItems(120)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(121)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(122)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHFireteamLeader_SnowTwo: Corporal
    RoleSettings(130)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleItems(130)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(132)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner_SnowTwo: Machine-Gunner
    RoleSettings(140)=(Role=Class'DH_WHGunner_SnowTwo',Setting=ROLE_Limit,Value=4)
    RoleItems(140)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(141)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_DP27Weapon')
    RoleItems(142)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_ZB30Weapon')
    RoleItems(143)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_WHRadioman: Radio Operator
    RoleSettings(150)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHRifleman_Greatcoat_Winter: Rifleman
    RoleItems(160)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon')

    // DH_WHSniper_SnowTwo: Sniper
    RoleItems(170)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedPEWeapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(171)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon')
    RoleItems(172)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Secondary,Index=2,Item=Class'DH_TT33Weapon')

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleSettings(180)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleItems(180)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(181)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Secondary,Index=2,Item=None)

    // DH_WHTanker: Tank Crewman
    RoleItems(190)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(191)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(192)=(Role=Class'DH_WHTanker',Slot=SLOT_Secondary,Index=0,Item=None)
}
