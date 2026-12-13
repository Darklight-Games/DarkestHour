//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Barashka_Clash.
//==============================================================================

class DHMapData_Barashka_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): RO Hist and Tac Guide: Barashka, Hungary, 25 January 1945.
    Year=1945
    Month=1
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="5.SS.Panzer Division 'Wiking'"
    AlliesUnitName="135th Tank Brigade of 23rd Tank Corps"
    AxisUnitDescription="The 5.SS.Panzer Regiment, with support from some panzergrenadiers of the 'Westland' Regiment. These are battle-hardened troops, mostly volunteers, sent to relieve the Hungarian capital of Budapest and halt the Soviet offensive.||Objectives:||Start by taking the South Bank of the river and then the two river crossings. Be careful that the Soviets do not cross the river and get behind you. With the crossings taken, push on and take the North Bank. You have Tigers in support, as well as artillery."
    AlliesUnitDescription="A tank brigade, with soldiers of the Motorised Rifle Battalion assisting. The unit is fresh and well-trained, with good equipment, although many of the soldiers are inexperienced. However, 23rd Tank Corps has a long and successful history to live up to.||Objectives:||Consolidate the North Bank of the Buda river, before moving on to take the two river crossings. You have IS-2s from a Heavy Tank Battalion supporting, so make use of their firepower, as well as the available artillery, to hold the Germans back. Finally, cross the river and take the South Bank."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    bHardTeamRatio=true

    // --- Environment ---
    TempFahrenheit=16
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_45mmM1937GunConstruction'
    RestrictedConstructions(1)=Class'DH_Zis3GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)

    // Allies constructions
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=1)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=2,MaxActive=1)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=3,MaxActive=2)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=4,MaxActive=2)
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=25)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=10,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=2) // Respawn 3:00.
    VehiclePools(3)=(VehicleClass=Class'DH_PantherGTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=5,MaxActive=2) // Respawn 3:00.
    VehiclePools(4)=(VehicleClass=Class'DH_TigerTank_SnowOne',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1) // Respawn 3:00.
    VehiclePools(5)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.
    VehiclePools(6)=(VehicleClass=Class'DH_WespeTankWinter',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_UniversalCarrierTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=4,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.
    VehiclePools(8)=(VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=21,MaxActive=3) // Respawn 3:00.
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckTransport_LL_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=10,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.
    VehiclePools(11)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00.
    VehiclePools(12)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=7,MaxActive=2) // Respawn 2:00.

    // --- Roles ---
    // DH_RKKA_SnowAssaultLate: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAssaultLate',Setting=ROLE_Limit,Value=255) // Unlimited.
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_RKKA_SnowEngineerLate: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowEngineerLate',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_SnowFireteamLeader: Fireteam Leader
    RoleItems(20)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(22)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_SnowGunnerLate: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_SnowGunnerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_RKKA_SnowGunnerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_DP27LateWeapon')
    RoleItems(31)=(Role=Class'DH_RKKA_SnowGunnerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_SnowRadioOperatorLate: Radio Operator
    RoleItems(40)=(Role=Class'DH_RKKA_SnowRadioOperatorLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(41)=(Role=Class'DH_RKKA_SnowRadioOperatorLate',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_RKKA_SnowSquadLeaderLate: Squad Leader
    RoleItems(50)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleItems(60)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')
    RoleItems(61)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_WHRadioman: Radio Operator
    RoleSettings(70)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleItems(80)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSAssault_Snow: Assault Trooper
    RoleItems(90)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(92)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_ThompsonWeapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSCombatEngineer_Snow: Combat Engineer
    RoleItems(100)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(101)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Grenade,Index=0,Item=Class'DH_GLWeapon')
    RoleGivenItems(100)=(Role=Class'DH_WSSCombatEngineer_Snow',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(101)=(Role=Class'DH_WSSCombatEngineer_Snow',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleItems(110)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(112)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_C96Weapon')
    RoleItems(113)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(114)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')
    RoleGivenItems(110)=(Role=Class'DH_WSSFireteamLeader_Winter',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WSSGreatcoatRifleman_Winter: Rifleman
    RoleItems(120)=(Role=Class'DH_WSSGreatcoatRifleman_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(130)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=4)
    RoleItems(130)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_DP27LateWeapon')
    RoleItems(131)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Secondary,Index=1,Item=Class'DH_BHPWeapon')
    RoleItems(132)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleItems(140)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(142)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(143)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(144)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=1,Item=Class'DH_ColtM1914Weapon')
    RoleGivenItems(140)=(Role=Class'DH_WSSSquadLeader_Snow',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WSSTanker: Tank Crewman
    RoleSettings(150)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(151)=(Role=Class'DH_WSSTanker',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(150)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(151)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(152)=(Role=Class'DH_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
}
