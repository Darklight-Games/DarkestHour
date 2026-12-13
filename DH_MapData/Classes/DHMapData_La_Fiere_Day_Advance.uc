//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Fiere_Day_Advance.
//==============================================================================

class DHMapData_La_Fiere_Day_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 82nd Airborne at La Fière.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="Grenadier-Regiment 1057 and Panzer-Ersatz-Abteilung 100"
    AlliesUnitName="Composite of 505th, 507th and 508th PIR, 82nd Airborne"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=20
    BaseMunitionPercentages(0)=80.0 // Axis.

    // --- Environment ---
    TempFahrenheit=72

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(2)=Class'DH_M5GunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(5)=Class'DHConstruction_DragonsTooth'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=2)

    // Allies constructions
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=22,AlliesReinforcements=24)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIILTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIIINTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=3,MaxActive=1,OnDepleteActivatePool=Puma) // Respawn 2:20.
    VehiclePools(2)=(Tag=logi,VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTank82nd: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank82nd',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTank82nd',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_USCorporal82nd: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporal82nd',Setting=ROLE_Limit,Value=3)

    // DH_USEngineer82nd: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineer82nd',Setting=ROLE_Limit,Value=1)
    RoleItems(20)=(Role=Class'DH_USEngineer82nd',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USRifleman82nd: Rifleman
    RoleItems(30)=(Role=Class'DH_USRifleman82nd',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_USSergeant82nd: Sergeant
    RoleSettings(40)=(Role=Class'DH_USSergeant82nd',Setting=ROLE_Limit,Value=3)

    // DH_WHAntiTank: Tank Hunter
    RoleItems(50)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(51)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHAssault: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader: Corporal
    RoleSettings(70)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleGivenItems(70)=(Role=Class'DH_WHFireteamLeader',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHGunner: Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)

    // DH_WHMarksman: Marksman
    RoleSettings(90)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(90)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleSettings(100)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)

    // DH_WHTanker: Tank Crewman
    RoleSettings(110)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(110)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
}
