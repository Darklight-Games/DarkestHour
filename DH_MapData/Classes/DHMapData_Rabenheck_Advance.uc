//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rabenheck_Advance.
//==============================================================================

class DHMapData_Rabenheck_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): 22nd Infantry in the Hürtgen Forest.
    Year=1944
    Month=11

    // --- Briefing ---
    AxisUnitName="275. Infanterie-Division, Supported by 116. Panzer-Division and Static Defenses"
    AlliesUnitName=" 22nd Infantry Regiment, 4th Infantry Division"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=55
    Season=SEASON_Autumn
    Weather=WEATHER_Rainy

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7) // Unlimited total.

    // Allies constructions
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=33,AlliesReinforcements=33)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(1)=(Tag=pziv,VehicleClass=Class'DH_HetzerDestroyer_Bushes',RespawnTime=200.0,MaxSpawns=255,MaxActive=1) // Respawn 3:20, unlimited spawns.
    VehiclePools(2)=(Tag=sdfz,VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(3)=(Tag=opl,VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.

    // Allies vehicles
    VehiclePools(4)=(Tag=trc1,VehicleClass=Class'DH_GMCTruckTransport',RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.
    VehiclePools(5)=(Tag=trc2,VehicleClass=Class'DH_GMCTruckSupport',RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(6)=(Tag=shr1,VehicleClass=Class'DH_ShermanTank_M4A375W',RespawnTime=50.0,MaxSpawns=255,MaxActive=1) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(7)=(Tag=shgernm,VehicleClass=Class'DH_WolverineTank_Early',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.
    VehiclePools(8)=(Tag=hastrs,VehicleClass=Class'DH_M3A1HalftrackTransport',RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(9)=(Tag=Jeep,VehicleClass=Class'DH_WillysJeep_Roof',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(10)=(Tag=sher15,VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(11)=(Tag=jumbo,VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',MaxSpawns=1,MaxActive=1)

    // --- Roles ---
    // DH_USCorporalAutumn: Corporal
    RoleItems(0)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RolePawns(0)=(Role=Class'DH_USCorporalAutumn',PawnClass=Class'DH_USWinterPawn',Weight=1.0)
    RolePawns(1)=(Role=Class'DH_USCorporalAutumn',PawnClass=Class'DH_USTrenchcoatPawn',Weight=0.8)

    // DH_USEngineerAutumn: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon')

    // DH_USRadioOperatorAutumn: Radio Operator
    RoleItems(20)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USRiflemanAutumn: Rifleman
    RolePawns(30)=(Role=Class'DH_USRiflemanAutumn',PawnClass=Class'DH_USWinterPawn',Weight=1.0)
    RolePawns(31)=(Role=Class'DH_USRiflemanAutumn',PawnClass=Class'DH_USTrenchcoatPawn',Weight=1.0)

    // DH_USSniperAutumn: Sniper
    RoleGivenItems(40)=(Role=Class'DH_USSniperAutumn',Item="DH_Equipment.DHBinocularsItem")

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RolePawns(50)=(Role=Class'DH_USSquadMGAutumn',PawnClass=Class'DH_USWinterPawn',Weight=3.0)
    RolePawns(51)=(Role=Class'DH_USSquadMGAutumn',PawnClass=Class'DH_USTrenchcoatPawn',Weight=1.0)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(60)=(Role=Class'DH_USTanker743rd',Item="DH_Equipment.DHBinocularsItem")

    // DH_WHAntiTank_Autumn: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WHAntiTank_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(70)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHAssault_Autumn: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(80)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHCombatEngineer_Autumn: Combat Engineer
    RoleSettings(90)=(Role=Class'DH_WHCombatEngineer_Autumn',Setting=ROLE_Limit,Value=1)
    RoleSettings(91)=(Role=Class'DH_WHCombatEngineer_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(90)=(Role=Class'DH_WHCombatEngineer_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')

    // DH_WHFireteamLeader_Autumn: Corporal
    RoleSettings(100)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(100)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(102)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=1,Item=Class'DH_C96Weapon')
    RoleItems(103)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')

    // DH_WHGunner_Autumn: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=1,Item=Class'DH_BHPWeapon')
    RoleItems(111)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')

    // DH_WHMarksman_Autumn: Marksman
    RoleItems(120)=(Role=Class'DH_WHMarksman_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHMortarman_Autumn: Mortar Operator
    RoleSettings(130)=(Role=Class'DH_WHMortarman_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHRadioman: Radio Operator
    RoleSettings(140)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHRifleman_Autumn: Rifleman
    RoleSettings(150)=(Role=Class'DH_WHRifleman_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHSquadLeader_Autumn: Sergeant
    RoleSettings(160)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(160)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(170)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(171)=(Role=Class'DH_WHTanker',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(170)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
}
