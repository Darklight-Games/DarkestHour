//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Targnon_Advance.
//==============================================================================

class DHMapData_Targnon_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Kampfgruppe Peiper at Targnon.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="KG “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="30th ID, 119th Regiment, 3rd Batallion supported by M10s from the 740th Tank Battalion"
    AxisUnitDescription="From: Kampfgruppe Peiper||To: HQ 1. SS Panzer-Divison Liebstandarte||“We have taken the town of Stoumont and now must take Targnon to continue our advance. Americans have set up defence in the town with M10 Tank Destroyers, they are no match for our Panthers.”"
    AlliesUnitDescription="From: 3rd Bn., 119th Infantry Regt.||To: HQ 30th US Infantry Division||“The advancing SS and Fallshirmjäger troopers have seized Stoumont from us. We have retreated to the town of Targnon. We cannot let them gain any more ground, We must hold.”||Maj. McCowen"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=20
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.49
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=38
    Season=SEASON_Autumn

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)

    // Allies constructions
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=3,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=21,AlliesReinforcements=24)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=panther2,VehicleClass=Class'DH_PantherGTank_ArdennesTwo',RespawnTime=60.0,MaxSpawns=3,MaxActive=1) // Respawn 1:00.
    VehiclePools(1)=(Tag=PanzerIV,VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(3)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank',RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(4)=(Tag=Sherman76,VehicleClass=Class'DH_ShermanTank_M4A376W',RespawnTime=60.0,MaxSpawns=3,MaxActive=1) // Respawn 1:00.
    VehiclePools(5)=(Tag=Sherman75,VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(1)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleItems(10)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USEngineerWinter: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineerWinter',Setting=ROLE_Limit,Value=1)
    RoleItems(20)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSniperWinter: Sniper
    RoleItems(30)=(Role=Class'DH_USSniperWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(41)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WSSAntiTank_Autumn: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WSSAntiTank_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(60)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')

    // DH_WSSAssault_Autumn: Assault Trooper
    RoleSettings(70)=(Role=Class'DH_WSSAssault_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WSSCombatEngineer_Snow: Combat Engineer
    RoleSettings(80)=(Role=Class'DH_WSSCombatEngineer_Snow',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(81)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSFireteamLeader_Autumn: Corporal
    RoleSettings(90)=(Role=Class'DH_WSSFireteamLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(90)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WSSGunner_Autumn: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WSSGunner_Autumn',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WSSGunner_Autumn',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')
    RoleItems(101)=(Role=Class'DH_WSSGunner_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P08LugerWeapon')

    // DH_WSSMarksman_Autumn: Marksman
    RoleSettings(110)=(Role=Class'DH_WSSMarksman_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(110)=(Role=Class'DH_WSSMarksman_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSMortarman_Autumn: Mortar Operator
    RoleSettings(120)=(Role=Class'DH_WSSMortarman_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WSSSquadLeader_Autumn: Sergeant
    RoleSettings(130)=(Role=Class'DH_WSSSquadLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(130)=(Role=Class'DH_WSSSquadLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WSSSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(130)=(Role=Class'DH_WSSSquadLeader_Autumn',Item="DH_Equipment.DHBinocularsItem")
}
