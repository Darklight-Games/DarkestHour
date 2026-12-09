//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Winter_Manor_1941_Push.
//==============================================================================

class DHMapData_Winter_Manor_1941_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Winter 1941, Soviet winter offensive.
    Year=1941
    Month=12
    AxisUnitName="Wehrmacht"
    AlliesUnitName="Red Army"
    AxisUnitDescription="Winter 1941. You are attached to a regimental HQ that supposedly is behind the front lines. Soon however you discover that the Russians have begun a winter offensive and you must scramble to defend the area and prevent being overrun."
    AlliesUnitDescription="Winter 1941. You are the spearhead of an offensive to push the Germans back from the gates of Moscow. You have run into a headquarters of the regimental level, and you now attempt to overrun it."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=5
    RoundDuration=33
    TempFahrenheit=85
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=BT7,VehicleClass=Class'DH_BT7Tank_Snow',RespawnTime=150.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(1)=(Tag=T60,VehicleClass=Class'DH_T60Tank_Snow',RespawnTime=25.0,MaxSpawns=4,MaxActive=1,OnDepleteActivatePool=BT7)
    VehiclePools(2)=(Tag=pziii,VehicleClass=Class'DH_PanzerIIIJTank_Snow',RespawnTime=20.0,MaxSpawns=1,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreatcoatAssaultEarly_Winter',Setting=ROLE_Limit,Value=4)
    RoleSettings(2)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Setting=ROLE_Limit,Value=3)
    RoleSettings(4)=(Role=Class'DH_WHAntiTank_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Setting=ROLE_Limit,Value=1)
    RoleSettings(7)=(Role=Class'DH_WHMortarman_SnowTwo',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(8)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatAssaultEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_GreatcoatAssaultEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(4)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(5)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(6)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(7)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895Weapon')
    RoleItems(8)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(9)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(11)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(12)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(13)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(14)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Secondary,Index=1,Item=Class'DH_C96Weapon')
    RoleItems(15)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')
    RoleItems(16)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(17)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(18)=(Role=Class'DH_WHSniper_Greatcoat',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(19)=(Role=Class'DH_WHSniper_Greatcoat',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')
    RoleItems(20)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon')
    RoleItems(21)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon')
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(1)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="dh_weapons.dh_glweapon")
}
