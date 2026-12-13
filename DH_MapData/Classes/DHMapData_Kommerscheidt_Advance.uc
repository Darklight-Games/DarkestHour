//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kommerscheidt_Advance.
//==============================================================================

class DHMapData_Kommerscheidt_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 112th Infantry at Kommerscheidt.
    Year=1944
    Month=11

    // --- Briefing ---
    AxisUnitName="Grenadier-Regiment 1055, 89. Infanterie-Division and Panzer-Regiment 16, 116. Panzer-Division (Windhund)"
    AlliesUnitName="28th Infantry Division, 112th Infantry Regiment Supported by 893rd Tank Destroyer Battalion and 707th Tank Battalion"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=32
    Season=SEASON_Autumn
    Weather=WEATHER_Rainy

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6) // Unlimited total.

    // Allies constructions
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=6) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=190
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=30)

    // --- Vehicles ---
    MaxTeamVehicles(0)=4 // Axis.
    MaxTeamVehicles(1)=4 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PantherGTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2) // Respawn 3:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(6)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_CamoTwo',RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.
    VehiclePools(7)=(Tag=sdkfz234,VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(8)=(Tag=hetzer,VehicleClass=Class'DH_HetzerDestroyer_CamoThree',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_WespeTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00.

    // Allies vehicles
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:10, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_WillysJeep_Roof',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_HellcatTank',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30, unlimited spawns.
    VehiclePools(18)=(Tag=wolf,VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_Weapons.DH_BazookaM9Weapon")

    // DH_USCorporalAutumn: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USPlatoonMGAutumn: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(30)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=5)

    // DH_WHAntiTank_Autumn: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_WHAntiTank_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(60)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHAssault_Autumn: Assault Trooper
    RoleSettings(70)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=4)
    RoleItems(70)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeader_Autumn: Corporal
    RoleSettings(80)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(81)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(80)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')

    // DH_WHGunner_Autumn: Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=1,Item=Class'DH_ViSWeapon')
    RoleItems(91)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')

    // DH_WHMarksman_Autumn: Marksman
    RoleSettings(100)=(Role=Class'DH_WHMarksman_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(100)=(Role=Class'DH_WHMarksman_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHRadioman: Radio Operator
    RoleSettings(110)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)
    RoleItems(110)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHSniper_Autumn: Sniper
    RoleSettings(120)=(Role=Class'DH_WHSniper_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(120)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(122)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(120)=(Role=Class'DH_WHSniper_Autumn',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeader_Autumn: Sergeant
    RoleSettings(130)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(131)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleGivenItems(130)=(Role=Class'DH_WHSquadLeader_Autumn',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=5)
}
