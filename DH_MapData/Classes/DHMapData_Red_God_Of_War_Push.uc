//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Red_God_Of_War_Push.
//==============================================================================

class DHMapData_Red_God_Of_War_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Level description: Operation Mars, Tsitsina, November 1942 (lead leveler confirmed Operation Mars).
    Year=1942
    Month=11
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="2nd Luftwaffe Field Division"
    AlliesUnitName="35th Mechanized Brigade"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=18
    NumObjectiveWin=5
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Vehicles ---
    // Allies vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // --- Roles ---
    // DH_RKKA_GreatcoatFireteamLeaderEarly_Winter: Fireteam Leader
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1928_20rndWeapon')

    // DH_RKKA_SnowAssaultEarly: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowAssaultEarly',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowAssaultEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_SnowEngineerLate: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(21)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')

    // DH_RKKA_SnowGunner: Machine-Gunner
    RoleItems(30)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Primary,Index=1,Item=Class'DH_DT29Weapon')

    // DH_RKKA_SnowSquadLeaderEarly: Squad Leader
    RoleItems(40)=(Role=Class'DH_RKKA_SnowSquadLeaderEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'SVT40AmmoPouch')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(51)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon')
    RoleItems(52)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895Weapon')

    // DH_WHAntiTank_Greatcoat_Winter: Tank Hunter
    RoleItems(60)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(60)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(61)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHAssault_Greatcoat_Winter: Assault Trooper
    RoleSettings(70)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)

    // DH_WHCombatEngineer_Greatcoat_Winter: Combat Engineer
    RoleSettings(80)=(Role=Class'DH_WHCombatEngineer_Greatcoat_Winter',Setting=ROLE_Limit,Value=1)
    RoleItems(80)=(Role=Class'DH_WHCombatEngineer_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHFireteamLeader_Greatcoat_Winter: Corporal
    RoleSettings(90)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Setting=ROLE_Limit,Value=1)
    RoleItems(90)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunner_Greatcoat_Winter: Machine-Gunner
    RoleItems(100)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHSquadLeader_Greatcoat_Winter: Sergeant
    RoleItems(110)=(Role=Class'DH_WHSquadLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROG43AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHSquadLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
}
