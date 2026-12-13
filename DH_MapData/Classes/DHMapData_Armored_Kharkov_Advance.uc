//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Kharkov_Advance.
//==============================================================================

class DHMapData_Armored_Kharkov_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Third Battle of Kharkov; description dates 15 March.
    Year=1943
    Month=3
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="2. SS-Panzer-Grenadier-Division "
    AlliesUnitName="3rd Tank Army by Rybalko P.S."
    AxisUnitDescription="Die dritte Schlacht um Charkow fand während des Kriegs gegen die Sowjetunion 1941–1945 im Februar und März 1943 statt und endete mit der Eroberung der Stadt durch die deutsche Wehrmacht. Nach der Niederlage in der Schlacht von Stalingrad drohte der gesamten deutschen Ostfront der Zusammenbruch, sowjetische Truppen konnten zunächst sogar Charkow befreien. Generalfeldmarschall Erich von Manstein gelang es jedoch, mit einem strategischen Manöver, das oft mit einer Rochade verglichen wird, die Südflanke zu stabilisieren und die Stadt Charkow erneut zu erobern."
    AlliesUnitDescription="The Third Battle of Kharkov was a series of offensive operations on the Eastern Front of World War II, undertaken by the German Army Group South against the Red Army, around the city of Kharkov, between 19 February and 15 March 1943. Known to the Germans as the Donets Campaign, and to the Soviets as the Donbas and Kharkov operations, the German counterstrike led to the destruction of approximately 52 Soviet divisions and the recapture of the cities of Kharkov and Belgorod."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=9
    AxisReinforcementInterval=7
    AlliesReinforcementInterval=15
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=85.0 // Axis.
    BaseMunitionPercentages(1)=85.0 // Allies.

    // --- Environment ---
    TempFahrenheit=0
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis3GunLateConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=4,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=5) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // Allies constructions
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=4,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=200
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=45,AlliesReinforcements=55)

    // --- Vehicles ---
    MaxTeamVehicles(0)=255 // Axis.
    MaxTeamVehicles(1)=255 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGLateTank_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIIILTank_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIIINTank_SnowTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(8)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_Stug3GDestroyer_SnowOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(10)=(Tag=kv,VehicleClass=Class'DH_KV1ETank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_T3476_43TankSnow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_T3476_42TankSnow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=18) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_GAZ67Vehicle',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_SnowAntiTankEarly: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_SnowAssaultEarly: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowAssaultEarly',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowAssaultEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_SnowFireteamLeader: Fireteam Leader
    RoleSettings(20)=(Role=Class'DH_RKKA_SnowFireteamLeader',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_SnowGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_SnowGunner',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_SnowSniperEarly: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_SnowSniperEarly',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_SnowSquadLeaderEarly: Squad Leader
    RoleSettings(50)=(Role=Class'DH_RKKA_SnowSquadLeaderEarly',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_RKKA_SnowSquadLeaderEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=25)

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WSSAntiTank_Snow',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(71)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(72)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon')
    RoleItems(73)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Grenade,Index=0,Item=Class'DH_GLWeapon')
    RoleItems(74)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleGivenItems(70)=(Role=Class'DH_WSSAntiTank_Snow',Item="")

    // DH_WSSAssault_Snow: Assault Trooper
    RoleItems(80)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleSettings(90)=(Role=Class'DH_WSSFireteamLeader_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(92)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WSSRadioman: Radio Operator
    RoleSettings(110)=(Role=Class'DH_WSSRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WSSSniper_Snow: Sniper
    RoleItems(120)=(Role=Class'DH_WSSSniper_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleSettings(130)=(Role=Class'DH_WSSSquadLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(130)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP41Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(132)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=2,Item=Class'DH_TT33Weapon')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=20)
    RoleItems(140)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
