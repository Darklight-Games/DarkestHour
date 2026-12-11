//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Targnon_Push.
//==============================================================================

class DHMapData_Targnon_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Kampfgruppe Peiper at Targnon.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="KG “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="30th ID, 119th Regiment, 3rd Batallion supported by M10s from the 740th Tank Battalion"
    AxisUnitDescription="From: Kampfgruppe Peiper||To: HQ 1. SS Panzer-Divison Liebstandarte||“We have taken the town of Stoumont and now must take Targnon to continue our advance. Americans have set up defence in the town with M10 Tank Destroyers, they are no match for our Panthers.”"
    AlliesUnitDescription="From: 3rd Bn., 119th Infantry Regt.||To: HQ 30th US Infantry Division||“The advancing SS and Fallshirmjäger troopers have seized Stoumont from us. We have retreated to the town of Targnon. We cannot let them gain any more ground, We must hold.”||Maj. McCowen"

    // --- Round ---
    RoundDuration=5
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Environment ---
    TempFahrenheit=38
    Season=SEASON_Winter

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=panther2,VehicleClass=Class'DH_PantherGTank_ArdennesTwo',RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(1)=(Tag=PanzerIV,VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(2)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank',RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(3)=(Tag=Sherman76,VehicleClass=Class'DH_ShermanTank_M4A376W',RespawnTime=60.0,MaxSpawns=3,MaxActive=1) // Respawn 1:00.
    VehiclePools(4)=(Tag=Sherman75,VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleItems(10)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USEngineerWinter: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineerWinter',Setting=ROLE_Limit,Value=1)
    RoleItems(20)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSniperWinter: Sniper
    RoleItems(30)=(Role=Class'DH_USSniperWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleItems(40)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WSSAntiTank_Autumn: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WSSAntiTank_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(60)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')

    // DH_WSSAssault_Autumn: Assault Trooper
    RoleSettings(70)=(Role=Class'DH_WSSAssault_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WSSCombatEngineer_Snow: Combat Engineer
    RoleItems(80)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(81)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSFireteamLeader_Autumn: Corporal
    RoleSettings(90)=(Role=Class'DH_WSSFireteamLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(90)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSGunner_Autumn: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WSSGunner_Autumn',Setting=ROLE_Limit,Value=3)

    // DH_WSSMortarman_Autumn: Mortar Operator
    RoleSettings(110)=(Role=Class'DH_WSSMortarman_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WSSSniper_Autumn: Sniper
    RoleSettings(120)=(Role=Class'DH_WSSSniper_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WSSSquadLeader_Autumn: Sergeant
    RoleSettings(130)=(Role=Class'DH_WSSSquadLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(130)=(Role=Class'DH_WSSSquadLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WSSSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(130)=(Role=Class'DH_WSSSquadLeader_Autumn',Item="DH_Equipment.DHBinocularsItem")
}
