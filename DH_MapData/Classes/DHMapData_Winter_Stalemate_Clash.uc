//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Winter_Stalemate_Clash.
//==============================================================================

class DHMapData_Winter_Stalemate_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    // Date (medium confidence): Level description: "Winter 1942"; 23rd Panzer fought in the December 1942 Stalingrad relief.
    Year=1942
    Month=12
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="23rd Panzer Division"
    AlliesUnitName="6th Guards Rifle Division"
    AxisUnitDescription="Our advance has stalled and we've been in a stalemate with the Soviets for weeks now. The waiting is getting worse and worse as we freeze in our foxholes. But today we are pushing across the no man's land to finally throw the Bolsheviks from their trenches."
    AlliesUnitDescription="We have been looking over the same field for weeks now. Today we finally take action and end this stalemate. Drive the Facists from their trenches and throw them out of our land."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=55.0 // Axis.
    BaseMunitionPercentages(1)=55.0 // Allies.

    // --- Environment ---
    TempFahrenheit=16
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(2)=Class'DH_Bofors40mmGunConstruction'
    RestrictedConstructions(3)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(4)=Class'DH_Zis2GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=2)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=200
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=24)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIIJTank_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=10,MaxActive=1) // Respawn 3:00.
    VehiclePools(1)=(Tag=pziv,VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=5,MaxActive=1) // Respawn 3:20.
    VehiclePools(2)=(Tag=sdkfz,VehicleClass=Class'DH_Sdkfz105TransportArmored_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00.
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(4)=(Tag=sdf251,VehicleClass=Class'DH_Sdkfz251Transport_SnowTwo',RespawnTime=500.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 8:20, unlimited spawns.

    // Allies vehicles
    VehiclePools(5)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=5,MaxActive=1) // Respawn 3:20.
    VehiclePools(6)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=10,MaxActive=1) // Respawn 3:00.
    VehiclePools(8)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=5,MaxActive=1) // Respawn 5:00.

    // --- Roles ---
    // DH_RKKA_SnowAntiTankEarly: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_SnowAntiTankEarly',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_RKKA_SnowEngineer: Combat Engineer
    RoleItems(10)=(Role=Class'DH_RKKA_SnowEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_SnowSquadLeaderEarly: Squad Leader
    RoleItems(20)=(Role=Class'DH_RKKA_SnowSquadLeaderEarly',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(21)=(Role=Class'DH_RKKA_SnowSquadLeaderEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(30)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(31)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_M38Weapon')

    // DH_RKKA_TanTelogreikaAssaultEarly_Winter: Assault Trooper
    RoleItems(40)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(41)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHAntiTank_SnowTwo: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WHAntiTank_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleGivenItems(50)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(51)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="dh_weapons.dh_glweapon")

    // DH_WHAssault_Greatcoat_Winter: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)

    // DH_WHCombatEngineer_SnowTwo: Combat Engineer
    RoleItems(70)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(70)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(71)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeader_SnowTwo: Corporal
    RoleItems(80)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(81)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(82)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner_SnowTwo: Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_WHGunner_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(91)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_WHRadioman: Radio Operator
    RoleSettings(100)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(100)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHRifleman_Greatcoat_Winter: Rifleman
    RoleItems(110)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M34GrenadeWeapon')

    // DH_WHSniper_Snow: Sniper
    RoleItems(120)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedPEWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(120)=(Role=Class'DH_WHSniper_Snow',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleItems(130)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(131)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(141)=(Role=Class'DH_WHTanker',Slot=SLOT_Secondary,Index=0,Item=None)
}
