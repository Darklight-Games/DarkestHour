//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Ponte_Olivo_Airfield_Advance.
//==============================================================================

class DHMapData_Ponte_Olivo_Airfield_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Sicily landings.
    Year=1943
    Month=7
    AxisNation=NATION_Italy

    // --- Briefing ---
    AxisUnitName="4ª Divisione di fanteria “Livorno”"
    AlliesUnitName="1st Infantry Division “The Big Red One”, 2nd Battalion, 18th Infantry"
    AxisUnitDescription="The Italian 4th Infantry Division “Livorno” was positioned near Niscemi and supported by the Italian Mobile Group “E” at Ponte Olivo to respond when invasion points became known."
    AlliesUnitDescription="Daylight facilitated reorganization and permitted observed artillery fire on the Italian lines and artillery positions. After the 33d Field Artillery Battalion pounded the rocky eminence with telling effect, and the cruiser Boise lobbed in 255 rounds, the 2d Battalion, 26th Infantry, surged forward, gained the crest and the tower, and rounded up the remnants of a Livorno Division rifle battalion. While the 1st Battalion, 26th Infantry, swung left and took Monte della Guardia, the 2nd Battalion of the 18th Infantry dashed forward to take Ponte Olivo airfield."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=10
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=85

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M5GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Italy',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Cannone4732GunConstruction',Limit=10,MaxActive=5)

    // Allies constructions
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=120
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=38,AlliesReinforcements=30)

    // --- Vehicles ---
    MaxTeamVehicles(0)=6 // Axis.
    MaxTeamVehicles(1)=4 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Fiat626TruckSupport_DesertCamo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Semovente4732Destroyer',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=4) // Respawn 1:20, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Autoblinda41ArmoredCar',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1) // Respawn 1:20, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Fiat508CMTransport_Camo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Semovente9053Destroyer_Camo',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1) // Respawn 4:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_CV33Tank_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_AutocarrettaOMTransportCamo',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 45 seconds, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_AutocarrettaOMSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(8)=(Tag=ShermanModify,VehicleClass=Class'DH_ShermanTank_Sicily',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_StuartTank_Sicily',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=3) // Respawn 1:20, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_DUKWSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_WillysJeep_Italy',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_DUKWTransport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.

    // --- Roles ---
    // DH_ItalianTankCrewman: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_ItalianTankCrewman',Setting=ROLE_Limit,Value=6)

    // DH_LivornoAntiTank: Tank Hunter
    RoleSettings(10)=(Role=Class'DH_LivornoAntiTank',Setting=ROLE_Limit,Value=2)

    // DH_LivornoCorporal: Corporal
    RoleSettings(20)=(Role=Class'DH_LivornoCorporal',Setting=ROLE_Limit,Value=3)

    // DH_LivornoGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_LivornoGunner',Setting=ROLE_Limit,Value=4)

    // DH_LivornoSergeant: Sergeant
    RoleSettings(40)=(Role=Class'DH_LivornoSergeant',Setting=ROLE_Limit,Value=3)

    // DH_USAntiTank1stIDSicilyBeach: Anti-Tank Soldier
    RoleItems(50)=(Role=Class'DH_USAntiTank1stIDSicilyBeach',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_USCorporal1stIDSicily: Corporal
    RoleSettings(60)=(Role=Class'DH_USCorporal1stIDSicily',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_USCorporal1stIDSicily',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_USEngineer1stIDSicily: Combat Engineer
    RoleItems(70)=(Role=Class'DH_USEngineer1stIDSicily',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_USRadioOperator1stIDSicily: Radio Operator
    RoleItems(80)=(Role=Class'DH_USRadioOperator1stIDSicily',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_USSergeant1stIDSicily: Sergeant
    RoleSettings(90)=(Role=Class'DH_USSergeant1stIDSicily',Setting=ROLE_Limit,Value=3)

    // DH_USSquadMG1stIDSicily: Light Machine-Gunner
    RoleItems(100)=(Role=Class'DH_USSquadMG1stIDSicily',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(110)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleItems(110)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_20rndWeapon')
}
