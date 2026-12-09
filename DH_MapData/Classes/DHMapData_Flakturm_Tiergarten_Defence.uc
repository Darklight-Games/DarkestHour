//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Flakturm_Tiergarten_Defence.
//==============================================================================

class DHMapData_Flakturm_Tiergarten_Defence extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    // Date (medium confidence): Polish 1st Division at the Tiergarten (1 to 2 May 1945).
    Year=1945
    Month=5
    AlliedNation=NATION_Poland

    // --- Briefing ---
    AxisUnitName="A mixed group of defenders consisting of Fallschirmjäger, Volkssturm, Flak Units and remnants of the Panzer-Division Müncheberg."
    AlliesUnitName="2nd Infantry Regiment from 1st Tadeusz Kosciuszko Infantry Division supported by Soviet armored elements."
    AxisUnitDescription="Combination of various Axis units struggling to repel Soviet offensive on Berlin are tasked with holding their ground till the last man to buy time for as many civilians as possible trying to escape the besieged city."
    AlliesUnitDescription="In the next morning after capturing the heavily fortified university buildings, 2nd Infantry Regiment was tasked with carrying an assault through the sports stadium, aiming to capture Tiergarten train station and surrounding streets."

    // --- Round ---
    RoundDuration=0 // No time limit.
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.53
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=40.0 // Axis.
    BaseMunitionPercentages(1)=65.0 // Allies.
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=47
    Season=SEASON_Spring
    Weather=WEATHER_Rainy

    // --- Constructions ---
    TeamConstructionLoadoutClasses(1)=Class'DHConstructionLoadout_USSR' // Allies.
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(1)=Class'DHConstruction_PlatoonHQ_Poland'
    RestrictedConstructions(2)=Class'DHConstruction_PlatoonHQ_Germany'
    RestrictedConstructions(3)=Class'DH_BM36MortarConstruction'
    RestrictedConstructions(4)=Class'DH_Granatwerfer34MortarConstruction'
    RestrictedConstructions(5)=Class'DH_M1MortarConstruction'
    RestrictedConstructions(6)=Class'DH_ML3InchMortarConstruction'
    RestrictedConstructions(7)=Class'DH_Model35MortarConstruction'
    RestrictedConstructions(8)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(9)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(10)=Class'DH_45mmM1937GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_PanzerfaustCrateConstruction',Limit=5,MaxActive=5)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=5,MaxActive=2)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=3,MaxActive=3)

    // Allies constructions
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=1,MaxActive=1)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=2,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=100
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=21)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=panzer,VehicleClass=Class'DH_PanzerIVJTank',RespawnTime=220.0,MaxSpawns=4,MaxActive=1) // Respawn 3:40.
    VehiclePools(1)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Ardennes',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=200.0,MaxSpawns=1,MaxActive=1) // Respawn 3:20.
    VehiclePools(2)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20.
    VehiclePools(3)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoThree',MaxSpawns=1,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_Dunkelgelb',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(5)=(Tag=T34,VehicleClass=Class'DH_T3485Tank_Berlin',bIsInitiallyActive=true,InitialSpawnTimer=220,RespawnTime=200.0,MaxSpawns=10,MaxActive=1) // Respawn 3:20.
    VehiclePools(6)=(Tag=IS2,VehicleClass=Class'DH_IS2Tank_Berlin',RespawnTime=250.0,MaxSpawns=3,MaxActive=1) // Respawn 4:10.
    VehiclePools(7)=(Tag=isu,VehicleClass=Class'DH_ISU152Destroyer_Berlin',RespawnTime=250.0,MaxSpawns=3,MaxActive=1) // Respawn 4:10.
    VehiclePools(8)=(Tag=su,VehicleClass=Class'DH_SU76Destroyer_PolishBerlin',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=10,MaxActive=1) // Respawn 3:40.
    VehiclePools(9)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_LWGunner: Machine-Gunner
    RoleItems(0)=(Role=Class'DH_LWGunner',Slot=SLOT_Primary,Index=2,Item=Class'DH_FG42Weapon')

    // DH_LWP_GreatcoatGunner: Machine-Gunner
    RoleSettings(10)=(Role=Class'DH_LWP_GreatcoatGunner',Setting=ROLE_Limit,Value=3)

    // DH_LWP_GreatcoatSniper: Sniper
    RoleSettings(20)=(Role=Class'DH_LWP_GreatcoatSniper',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_LWP_GreatcoatSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(21)=(Role=Class'DH_LWP_GreatcoatSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon')

    // DH_LWP_StandardAssaultLight: Assault Trooper
    RoleSettings(30)=(Role=Class'DH_LWP_StandardAssaultLight',Setting=ROLE_Limit,Value=5)
    RoleItems(30)=(Role=Class'DH_LWP_StandardAssaultLight',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_LWP_StandardEngineerGrey: Combat Engineer
    RoleSettings(40)=(Role=Class'DH_LWP_StandardEngineerGrey',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_LWP_StandardEngineerGrey',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(41)=(Role=Class'DH_LWP_StandardEngineerGrey',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(42)=(Role=Class'DH_LWP_StandardEngineerGrey',Slot=SLOT_Secondary,Index=1,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(43)=(Role=Class'DH_LWP_StandardEngineerGrey',Slot=SLOT_Secondary,Index=2,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(44)=(Role=Class'DH_LWP_StandardEngineerGrey',Slot=SLOT_Grenade,Index=1,Item=Class'DH_F1GrenadeWeapon')
    RoleGivenItems(40)=(Role=Class'DH_LWP_StandardEngineerGrey',Item="DH_Equipment.DHWireCuttersItem")

    // DH_LWP_StandardFireteamLeaderLate: Corporal
    RoleSettings(50)=(Role=Class'DH_LWP_StandardFireteamLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleItems(50)=(Role=Class'DH_LWP_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(51)=(Role=Class'DH_LWP_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(52)=(Role=Class'DH_LWP_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(53)=(Role=Class'DH_LWP_StandardFireteamLeaderLate',Slot=SLOT_Secondary,Index=2,Item=None)

    // DH_LWP_StandardFireteamLeaderLight: Corporal
    RoleSettings(60)=(Role=Class'DH_LWP_StandardFireteamLeaderLight',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_LWP_StandardFireteamLeaderLight',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_LWP_StandardFireteamLeaderLight',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(62)=(Role=Class'DH_LWP_StandardFireteamLeaderLight',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_LWP_StandardRiflemanLate: Rifleman
    RoleItems(70)=(Role=Class'DH_LWP_StandardRiflemanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_LWP_StandardRiflemanLight: Rifleman
    RoleSettings(80)=(Role=Class'DH_LWP_StandardRiflemanLight',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_LWP_StandardRiflemanLight',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(81)=(Role=Class'DH_LWP_StandardRiflemanLight',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(82)=(Role=Class'DH_LWP_StandardRiflemanLight',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_LWP_StandardSquadLeaderGrey: Sergeant
    RoleItems(90)=(Role=Class'DH_LWP_StandardSquadLeaderGrey',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(91)=(Role=Class'DH_LWP_StandardSquadLeaderGrey',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(92)=(Role=Class'DH_LWP_StandardSquadLeaderGrey',Slot=SLOT_Primary,Index=2,Item=Class'DH_AVT40Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_LWP_TankCrewman: Tank Crewman
    RoleSettings(100)=(Role=Class'DH_LWP_TankCrewman',Setting=ROLE_Limit,Value=1)

    // DH_LWRifleman: Rifleman
    RoleSettings(110)=(Role=Class'DH_LWRifleman',Setting=ROLE_Limit,Value=7)

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(120)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleItems(120)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_VSAssault: Assault Trooper
    RoleSettings(130)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=1)

    // DH_VSGunner: Machine-Gunner
    RoleSettings(140)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)
    RoleItems(140)=(Role=Class'DH_VSGunner',Slot=SLOT_Primary,Index=1,Item=Class'DH_MG34Weapon')
    RoleItems(141)=(Role=Class'DH_VSGunner',Slot=SLOT_Primary,Index=2,Item=Class'DH_DP27Weapon')

    // DH_VSRifleman: Rifleman
    RoleSettings(150)=(Role=Class'DH_VSRifleman',Setting=ROLE_Limit,Value=3)
    RoleItems(150)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(151)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(152)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon')

    // DH_WHSniperC: Sniper
    RoleItems(160)=(Role=Class'DH_WHSniperC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(161)=(Role=Class'DH_WHSniperC',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleItems(170)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(171)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Secondary,Index=2,Item=Class'DH_C96Weapon')
    RoleGivenItems(170)=(Role=Class'DH_WHSquadLeader',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WSSGreatcoatFireteamLeader: Corporal
    RoleItems(180)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(190)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(190)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
