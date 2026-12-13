//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Noville_Advance.
//==============================================================================

class DHMapData_Noville_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Team Desobry at Noville.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="2. Panzerdivision"
    AlliesUnitName="Team Desobry, 10th Armored Division, Supported by Several TD Battalions and Paratroopers of 1st Battalion, 506th PIR, 101st Airborne"
    AxisUnitDescription="Forward reconnaissance units have encountered American resistance at Noville. Due to the significant fire received from the village, we believe it to be held by a large enemy force. We must remove this obstacle immediately and continue on the road towards our objective at the Meuse River. "
    AlliesUnitDescription="As the Germans are now rushing towards the vital crossroads at the town of Bastogne, we are tasked with holding the small village of Noville and delaying the enemy as long as possible. After initial contact with a full-strength Panzer division, we are now being reinforced by a paratrooper battalion and several battallions of Hellcat tank destroyers. Every second we hold here buys the boys in Bastogne more time to fortify their positions. "

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=15
    BaseMunitionPercentages(0)=70.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=0
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)

    // Allies constructions
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=22,AlliesReinforcements=25)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_SnowOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=1,MaxActive=1,OnDepleteActivatePool=Panther) // Respawn 1:00.
    VehiclePools(1)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_SnowTwo',RespawnTime=60.0,MaxSpawns=3,MaxActive=1,OnDepleteActivatePool=PIV) // Respawn 1:00.
    VehiclePools(2)=(Tag=PIV,VehicleClass=Class'DH_PanzerIVJTank_SnowOne',RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(3)=(Tag=Sdkfz105,VehicleClass=Class'DH_Sdkfz105Transport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=6,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:20.

    // Allies vehicles
    VehiclePools(7)=(Tag=Sherman75,VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1) // Respawn 1:00.
    VehiclePools(8)=(Tag=M36Jackson,VehicleClass=Class'DH_JacksonTank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=1,MaxActive=1,OnDepleteActivatePool=M10Wolverine) // Respawn 1:00.
    VehiclePools(9)=(Tag=M10Wolverine,VehicleClass=Class'DH_HellcatTank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=6,MaxActive=2) // Respawn 1:00.
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_WillysJeep_SnowRoof',RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_GreyhoundArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1) // Respawn 1:30.
    VehiclePools(13)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')

    // DH_USCorporalWinter: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USSquadMGWinter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(30)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WHAssault_Snow: Assault Trooper
    RoleSettings(40)=(Role=Class'DH_WHAssault_Snow',Setting=ROLE_Limit,Value=4)
    RoleItems(40)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeader_Snow: Corporal
    RoleItems(50)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(51)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHMarksman_Snow: Marksman
    RoleSettings(60)=(Role=Class'DH_WHMarksman_Snow',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WHMarksman_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHRadioman: Radio Operator
    RoleSettings(70)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHRifleman_Snow (instance 1): Rifleman
    RoleSettings(80)=(Role=Class'DH_WHRifleman_Snow',Instance=1,Setting=ROLE_Limit,Value=4)
    RoleItems(80)=(Role=Class'DH_WHRifleman_Snow',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHRifleman_Snow',Instance=1,Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader_Snow: Sergeant
    RoleItems(90)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleItems(100)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(100)=(Role=Class'DH_WSSAntiTank_Snow',Item="DH_Weapons.DH_PanzerFaustWeapon")
}
