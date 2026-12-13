//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Balaton_Advance.
//==============================================================================

class DHMapData_Armored_Balaton_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (high confidence): Level description: March 1945, Operation Spring Awakening.
    Year=1945
    Month=3
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="6. Panzerarmee"
    AlliesUnitName="3rd Ukrainian Front"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=60
    NumObjectiveWin=11
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.
    DangerZoneNeutral=255

    // --- Environment ---
    TempFahrenheit=0
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak38ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=6,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=4,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=-1,MaxActive=5) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=5) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=120
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=255 // Axis.
    MaxTeamVehicles(1)=255 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PantherGTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_TigerTank_SnowOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_KubelwagenCar_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_HetzerDestroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_WirbelwindTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_StuH42Destroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_PanzerIVHTank_SnowOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_Tiger2BTank_Snow502',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=4,MaxActive=1) // Respawn 5:00.
    VehiclePools(14)=(VehicleClass=Class'DH_WespeTankWinter',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(15)=(VehicleClass=Class'DH_IS2Tank_Late_Snow',bIsInitiallyActive=true,InitialSpawnTimer=60,RespawnTime=140.0,MaxSpawns=255,MaxActive=2) // Respawn 2:20, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_ISU152Destroyer_Late_Snow',bIsInitiallyActive=true,InitialSpawnTimer=30,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_KV1sTank_Late_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=6) // Respawn 1:00, unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_GMCTruckTransport_LL_Snow',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_WillysJeep_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet_Snow',bIsInitiallyActive=true,InitialSpawnTimer=60,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,InitialSpawnTimer=30,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(24)=(VehicleClass=Class'DH_BA64ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_SnowAntiTankLate: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAntiTankLate',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Secondary,Index=2,Item=Class'DH_SatchelCharge10lb10sWeapon')

    // DH_RKKA_SnowEngineerLate: Combat Engineer
    RoleItems(10)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(10)=(Role=Class'DH_RKKA_SnowEngineerLate',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(11)=(Role=Class'DH_RKKA_SnowEngineerLate',Item="DH_Equipment.DHShovelItem_Russian")

    // DH_RKKA_SnowFireteamLeaderLate: Fireteam Leader
    RoleSettings(20)=(Role=Class'DH_RKKA_SnowFireteamLeaderLate',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_RKKA_SnowFireteamLeaderLate',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(21)=(Role=Class'DH_RKKA_SnowFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_SnowGunnerLate: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_SnowGunnerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_RKKA_SnowGunnerLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_RKKA_SnowSniperLate: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_SnowSniperLate',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_SnowSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedPEWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(41)=(Role=Class'DH_RKKA_SnowSniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895BramitWeapon')

    // DH_RKKA_SnowSquadLeaderLate: Squad Leader
    RoleSettings(50)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=12)

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WSSAntiTank_Snow',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSAssault_Snow: Assault Trooper
    RoleItems(80)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleSettings(90)=(Role=Class'DH_WSSFireteamLeader_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WSSRadioman: Radio Operator
    RoleSettings(110)=(Role=Class'DH_WSSRadioman',Setting=ROLE_Limit,Value=2)
    RoleSettings(111)=(Role=Class'DH_WSSRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleSettings(120)=(Role=Class'DH_WSSSquadLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(120)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(130)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=10)
    RoleItems(130)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
}
