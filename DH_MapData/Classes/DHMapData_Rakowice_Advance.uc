//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rakowice_Advance.
//==============================================================================

class DHMapData_Rakowice_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): RO Hist and Tac Guide: Rakowice Airfield, Kraków, 25 January 1945.
    Year=1945
    Month=1
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Kampfgruppe 78. Sturm Division"
    AlliesUnitName="241st Rifle Division of the 38th Army"
    AxisUnitDescription="This is the remains of a heavily reinforced infantry division, that had found fame across the Eastern Front for the many times it had successfully assaulted heavy Soviet positions. Badly battered now, the Kampfgruppe that remains has to defend hard.||Objectives:||Hold on to as many of the Objectives as possible. The Soviets can be held at the outset, at the Forward Perimeter, for a significant time. But if that Objective falls, the rest must be held, especially the Control Tower."
    AlliesUnitDescription="This division had achieved fame in the liberation of Vinnitsa the previous year. This is a combat-hardened rifle unit, originally formed from one of the pre-war Soviet tank divisions.||Objectives:||The first Objective is to clear the German Forward Perimeter bunkers, to open the way onto the airfield proper. With that taken, there are two subsidiary Objectives to take: the Flak Gun Position and a second Bunker. These both need to be secured so that the final Objective at the Control Tower can be taken."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=7
    AxisReinforcementInterval=13
    AlliesReinforcementInterval=11
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=70.0 // Allies.
    DangerZoneNeutral=156

    // --- Environment ---
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flakvierling38GunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)

    // Allies constructions
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=3,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=29,AlliesReinforcements=27)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1) // Respawn 2:30, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(5)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2) // Respawn 3:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_UniversalCarrierTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.
    VehiclePools(8)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(9)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_BA64ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(11)=(VehicleClass=Class'DH_GMCTruckTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_SnowAntiTank: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(4)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895Weapon')
    RoleItems(5)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_F1GrenadeWeapon')

    // DH_RKKA_SnowAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowAssaultLate',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROPPS43AmmoPouch')

    // DH_RKKA_SnowFireteamLeader: Fireteam Leader
    RoleItems(20)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(22)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_RKKA_SnowGunner: Machine-Gunner
    RoleItems(30)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon')
    RoleItems(31)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(32)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895Weapon')

    // DH_RKKA_SnowGunner (instance 1): Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_RKKA_SnowGunner',Instance=1,Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_SnowGunner',Instance=1,Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(41)=(Role=Class'DH_RKKA_SnowGunner',Instance=1,Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895Weapon')

    // DH_RKKA_SnowRiflemanLate: Rifleman
    RoleItems(50)=(Role=Class'DH_RKKA_SnowRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_SnowSniper: Sniper
    RoleItems(60)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon')
    RoleItems(61)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130ScopedPEWeapon')
    RoleItems(62)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(63)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895BramitWeapon')

    // DH_RKKA_SnowSquadLeaderLate: Squad Leader
    RoleItems(70)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(71)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(72)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_WHAntiTank_Snow: Tank Hunter
    RoleSettings(90)=(Role=Class'DH_WHAntiTank_Snow',Setting=ROLE_Limit,Value=2)
    RoleItems(90)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(91)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(92)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(90)=(Role=Class'DH_WHAntiTank_Snow',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHAntiTank_Snow (instance 1): Tank Hunter
    RoleItems(100)=(Role=Class'DH_WHAntiTank_Snow',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHAntiTank_Snow',Instance=1,Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(102)=(Role=Class'DH_WHAntiTank_Snow',Instance=1,Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHAssault_Snow: Assault Trooper
    RoleItems(110)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(112)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB42Weapon')

    // DH_WHCombatEngineer_SnowTwo: Combat Engineer
    RoleGivenItems(120)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeader_Snow: Corporal
    RoleItems(130)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROG43AmmoPouch')
    RoleItems(132)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROSVT40AmmoPouch')
    RoleGivenItems(130)=(Role=Class'DH_WHFireteamLeader_Snow',Item="")

    // DH_WHGunner_Snow: Machine-Gunner
    RoleSettings(140)=(Role=Class'DH_WHGunner_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WHRifleman_Greatcoat_Winter: Rifleman
    RoleItems(150)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSniper_Snow: Sniper
    RoleItems(160)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHSquadLeader_Snow: Sergeant
    RoleItems(170)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(171)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(172)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(180)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=1)
    RoleItems(180)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
