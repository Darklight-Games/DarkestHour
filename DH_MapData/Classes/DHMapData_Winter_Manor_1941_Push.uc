//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Winter_Manor_1941_Push.
//==============================================================================

class DHMapData_Winter_Manor_1941_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Level description: Winter 1941, Soviet winter offensive.
    Year=1941
    Month=12
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Wehrmacht"
    AlliesUnitName="Red Army"
    AxisUnitDescription="Winter 1941. You are attached to a regimental HQ that supposedly is behind the front lines. Soon however you discover that the Russians have begun a winter offensive and you must scramble to defend the area and prevent being overrun."
    AlliesUnitDescription="Winter 1941. You are the spearhead of an offensive to push the Germans back from the gates of Moscow. You have run into a headquarters of the regimental level, and you now attempt to overrun it."

    // --- Round ---
    RoundDuration=33
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=5

    // --- Environment ---
    TempFahrenheit=85
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=pziii,VehicleClass=Class'DH_PanzerIIIJTank_Snow',RespawnTime=20.0,MaxSpawns=1,MaxActive=1) // Respawn 20 seconds.

    // Allies vehicles
    VehiclePools(1)=(Tag=BT7,VehicleClass=Class'DH_BT7Tank_Snow',RespawnTime=150.0,MaxSpawns=4,MaxActive=1) // Respawn 2:30.
    VehiclePools(2)=(Tag=T60,VehicleClass=Class'DH_T60Tank_Snow',RespawnTime=25.0,MaxSpawns=4,MaxActive=1,OnDepleteActivatePool=BT7) // Respawn 25 seconds.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_RKKA_GreatcoatAssaultEarly_Winter: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_GreatcoatAssaultEarly_Winter',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatAssaultEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_GreatcoatAssaultEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(20)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_RKKA_TanTelogreikaEngineerEarly_Winter: Combat Engineer
    RoleSettings(30)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(31)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(32)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895Weapon')
    RoleItems(33)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter: Squad Leader
    RoleItems(40)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMN9130AmmoPouch')

    // DH_WHAntiTank_SnowTwo: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WHAntiTank_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(51)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(52)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleGivenItems(50)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(51)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="dh_weapons.dh_glweapon")

    // DH_WHAssault_Greatcoat_Winter: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader_Greatcoat: Corporal
    RoleSettings(70)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Setting=ROLE_Limit,Value=1)
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Secondary,Index=1,Item=Class'DH_C96Weapon')
    RoleItems(72)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')

    // DH_WHGunner_Greatcoat_Winter: Machine-Gunner
    RoleItems(80)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(81)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHMortarman_SnowTwo: Mortar Operator
    RoleSettings(90)=(Role=Class'DH_WHMortarman_SnowTwo',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHRadioman: Radio Operator
    RoleSettings(100)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHSniper_Greatcoat: Sniper
    RoleItems(110)=(Role=Class'DH_WHSniper_Greatcoat',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(111)=(Role=Class'DH_WHSniper_Greatcoat',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleItems(120)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon')
    RoleItems(121)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon')
}
