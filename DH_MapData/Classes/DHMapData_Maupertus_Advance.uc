//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Maupertus_Advance.
//==============================================================================

class DHMapData_Maupertus_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: June 26th, 1944.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="Kampfgruppe Rohrbach, 709. Infanterie-Division"
    AlliesUnitName="3rd Battalion, 22nd Infantry Regiment, 4th ID"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=11
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=12
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=72

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_M5GunConstruction'
    RestrictedConstructions(3)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(4)=Class'DH_Pak38ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=1,MaxActive=1)

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=45
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=22)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=200.0,MaxSpawns=2,MaxActive=1) // Respawn 3:20.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,InitialSpawnTimer=90,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(2)=(Tag=DH_StuartFactory_British,VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=6,MaxActive=1) // Respawn 1:00.
    VehiclePools(3)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1) // Respawn 1:30.
    VehiclePools(4)=(Tag=AlliedLogi,VehicleClass=Class'DH_GMCTruckSupport',RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_USCorporalSummer: Corporal
    RoleSettings(0)=(Role=Class'DH_USCorporalSummer',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_USCorporalSummer',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_USCorporalSummer',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USEngineerSummer: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineerSummer',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon')

    // DH_USSergeantSummer: Sergeant
    RoleSettings(20)=(Role=Class'DH_USSergeantSummer',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_USSergeantSummer',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSquadMGSummer: Light Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_USSquadMGSummer',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_USSquadMGSummer',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(40)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(50)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHAssault: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader: Corporal
    RoleSettings(70)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)

    // DH_WHSniper: Sniper
    RoleItems(90)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHSPCrew: Assault Gun Crewman
    RoleSettings(100)=(Role=Class'DH_WHSPCrew',Setting=ROLE_Limit,Value=1)
    RoleItems(100)=(Role=Class'DH_WHSPCrew',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHSquadLeader: Sergeant
    RoleSettings(110)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
}
