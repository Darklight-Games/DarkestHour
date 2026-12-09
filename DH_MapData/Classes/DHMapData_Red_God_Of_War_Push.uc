//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Red_God_Of_War_Push.
//==============================================================================

class DHMapData_Red_God_Of_War_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Operation Mars, Tsitsina, November 1942 (lead leveler confirmed Operation Mars).
    Year=1942
    Month=11
    AxisUnitName="2nd Luftwaffe Field Division"
    AlliesUnitName="35th Mechanized Brigade"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=18
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    VehiclePools(0)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_RKKA_SnowAssaultEarly',Setting=ROLE_Limit,Value=4)
    RoleSettings(2)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WHCombatEngineer_Greatcoat_Winter',Setting=ROLE_Limit,Value=1)
    RoleSettings(5)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1928_20rndWeapon')
    RoleItems(2)=(Role=Class'DH_RKKA_SnowAssaultEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(4)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(5)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Primary,Index=1,Item=Class'DH_DT29Weapon')
    RoleItems(6)=(Role=Class'DH_RKKA_SnowSquadLeaderEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(7)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(8)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon')
    RoleItems(9)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895Weapon')
    RoleItems(10)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_WHCombatEngineer_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(12)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(13)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(14)=(Role=Class'DH_WHSquadLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROG43AmmoPouch')
    RoleItems(15)=(Role=Class'DH_WHSquadLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(1)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Item="DH_Weapons.DH_GLWeapon")
}
