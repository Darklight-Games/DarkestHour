//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Makhnovo_Advance.
//==============================================================================

class DHMapData_Makhnovo_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: July 7th 1941.
    Year=1941
    Month=7
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="25. Infanterie-Division (mot.)"
    AlliesUnitName="228th Rifle Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=6
    AlliesReinforcementInterval=12
    AlliesToAxisRatio=0.49
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=75

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(3)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(4)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(5)=Class'DH_45mmM1942GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=4,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // Allies constructions
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=1)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1937GunConstruction',Limit=-1,MaxActive=4) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=140
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=26)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz105Transport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_EarlyEast',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:15, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIIIJTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=22,MaxActive=2) // Respawn 5:00.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzTransport_EarlyEast',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIVF1Tank',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=7,MaxActive=1) // Respawn 3:20.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(8)=(Tag=KV1,VehicleClass=Class'DH_KV1ETank',RespawnTime=1100.0,MaxSpawns=1,MaxActive=1) // Respawn 18:20.
    VehiclePools(9)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_T3476Tank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=1,MaxActive=1) // Respawn 1:30.
    VehiclePools(11)=(VehicleClass=Class'DH_BT7Tank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1) // Respawn 2:00.

    // --- Roles ---
    // DH_RKKA_StandardAssault: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_Limit,Value=1)

    // DH_RKKA_StandardEngineer: Combat Engineer
    RoleItems(10)=(Role=Class'DH_RKKA_StandardEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT38Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_StandardGunner: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_StandardGunner',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardSquadLeader: Squad Leader
    RoleItems(30)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TankCrewman: Tank Crewman
    RoleSettings(40)=(Role=Class'DH_RKKA_TankCrewman',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_TankCrewman',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(50)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHAssault: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader: Corporal
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(71)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHMarksman: Marksman
    RoleSettings(90)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleGivenItems(90)=(Role=Class'DH_WHMarksman',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHRifleman: Rifleman
    RoleItems(100)=(Role=Class'DH_WHRifleman',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M34GrenadeWeapon')

    // DH_WHSquadLeader: Sergeant
    RoleItems(110)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon')

    // DH_WHTanker: Tank Crewman
    RoleItems(120)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(121)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
}
