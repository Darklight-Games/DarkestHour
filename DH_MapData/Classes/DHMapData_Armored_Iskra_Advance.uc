//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Iskra_Advance.
//==============================================================================

class DHMapData_Armored_Iskra_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (high confidence): Operation Iskra: 2nd Shock Army vs 18th Army.
    Year=1943
    Month=1
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="18th Army"
    AlliesUnitName="2nd Shock Army"
    AxisUnitDescription="Your orders are to hold the positions you have occupied around Leningrad. The Russians are trying to break through to the city and lift the seige. Do not let them! While Ivan has the numbers, we have have heavy tanks, so use them well."
    AlliesUnitDescription="Your goal is to break the seige of Leningrad, by cutting through the German encirclement and re-opening the land connections with the rest of the Motherland. We have the numerical advantage so use it well!"

    // --- Round ---
    RoundDuration=45
    NumObjectiveWin=5
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.55
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=22
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(1)=Class'DH_PanzerfaustCrateConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // Allies constructions
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=-1,MaxActive=5) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=5) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1937GunConstruction',Limit=-1,MaxActive=3) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Stug3GDestroyer_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIIILTank_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255) // Unlimited spawns, unlimited active.
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_T3476_42TankSnow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255) // Unlimited spawns, unlimited active.
    VehiclePools(8)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_BA64ArmoredCar_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_KV1ETank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_KV1sTank_Late_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.

    // --- Roles ---
    // DH_RKKA_SnowAntiTankEarly: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Grenade,Index=0,Item=Class'DH_RPG43GrenadeWeapon')

    // DH_RKKA_SnowAssaultEarly: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowAssaultEarly',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowAssaultEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_SnowAssaultEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_SnowEngineerLate: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(20)=(Role=Class'DH_RKKA_SnowEngineerLate',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(21)=(Role=Class'DH_RKKA_SnowEngineerLate',Item="DH_Equipment.DHShovelItem_Russian")

    // DH_RKKA_SnowFireteamLeader: Fireteam Leader
    RoleSettings(30)=(Role=Class'DH_RKKA_SnowFireteamLeader',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_SnowGunner: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_RKKA_SnowGunner',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_SnowRadioOperatorEarly: Radio Operator
    RoleSettings(50)=(Role=Class'DH_RKKA_SnowRadioOperatorEarly',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_SnowSquadLeaderEarly: Squad Leader
    RoleSettings(60)=(Role=Class'DH_RKKA_SnowSquadLeaderEarly',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_RKKA_SnowSquadLeaderEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(61)=(Role=Class'DH_RKKA_SnowSquadLeaderEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=22)
    RoleItems(70)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(71)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WHAntiTank_Snow: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_WHAntiTank_Snow',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Grenade,Index=1,Item=Class'DH_GLWeapon')
    RoleGivenItems(80)=(Role=Class'DH_WHAntiTank_Snow',Item="")

    // DH_WHCombatEngineer_Snow: Combat Engineer
    RoleGivenItems(90)=(Role=Class'DH_WHCombatEngineer_Snow',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeader_Snow: Corporal
    RoleSettings(100)=(Role=Class'DH_WHFireteamLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleSettings(110)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_Limit,Value=3)

    // DH_WHTanker: Tank Crewman
    RoleSettings(120)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=18)
    RoleItems(120)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(121)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(122)=(Role=Class'DH_WHTanker',Slot=SLOT_Secondary,Index=1,Item=None)
}
