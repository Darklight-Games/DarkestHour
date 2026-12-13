//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-San_Valentino_Advance.
//==============================================================================

class DHMapData_San_Valentino_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Sicily landings.
    Year=1943
    Month=7
    AxisNation=NATION_Italy

    // --- Briefing ---
    AxisUnitName="4ª Divisione di fanteria “Livorno”"
    AlliesUnitName="1st Infantry Division “Big Red One”"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=85

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M5GunConstruction'
    RestrictedConstructions(1)=Class'DH_M116GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Cannone4732GunConstruction',Limit=-1,MaxActive=4) // Unlimited total.

    // Allies constructions
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=4) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=38,AlliesReinforcements=33)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=jpv,VehicleClass=Class'DH_Semovente9053Destroyer_Desert',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1) // Respawn 4:00, unlimited spawns.
    VehiclePools(1)=(Tag=panthr,VehicleClass=Class'DH_Semovente4732Destroyer',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Fiat508CMTransport_Camo',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Autoblinda41ArmoredCar',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Fiat626TruckTransport_Desert',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Fiat626TruckSupport_DesertCamo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_FiatL640Tank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=4,MaxActive=1) // Respawn 3:00.
    VehiclePools(7)=(VehicleClass=Class'DH_CV33Tank_Desert',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(8)=(VehicleClass=Class'DH_ShermanTank_Sicily',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_WillysJeep_Italy',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_StuartTank_Sicily',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_ItalianTankCrewman: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_ItalianTankCrewman',Setting=ROLE_Limit,Value=2)

    // DH_LivornoAntiTank: Tank Hunter
    RoleSettings(10)=(Role=Class'DH_LivornoAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_LivornoAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_CarcanoM91Weapon',Attachment=Class'DH_CarcanoM91AmmoPouch')

    // DH_LivornoCorporal: Corporal
    RoleSettings(20)=(Role=Class'DH_LivornoCorporal',Setting=ROLE_Limit,Value=3)

    // DH_LivornoGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_LivornoGunner',Setting=ROLE_Limit,Value=4)

    // DH_LivornoSergeant: Sergeant
    RoleSettings(40)=(Role=Class'DH_LivornoSergeant',Setting=ROLE_Limit,Value=3)

    // DH_USCorporal1stIDSicily: Corporal
    RoleSettings(50)=(Role=Class'DH_USCorporal1stIDSicily',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_USCorporal1stIDSicily',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(51)=(Role=Class'DH_USCorporal1stIDSicily',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USEngineer1stIDSicily: Combat Engineer
    RoleItems(60)=(Role=Class'DH_USEngineer1stIDSicily',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USSergeant1stIDSicily: Sergeant
    RoleSettings(70)=(Role=Class'DH_USSergeant1stIDSicily',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_USSergeant1stIDSicily',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USSquadMG1stIDSicily: Light Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_USSquadMG1stIDSicily',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_USSquadMG1stIDSicily',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleItems(90)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=None)
}
