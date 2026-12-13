//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Niscemi_Outskirts_Advance.
//==============================================================================

class DHMapData_Niscemi_Outskirts_Advance extends DHMapData;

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
    AlliesUnitName="16th Infantry Regiment, 1st Infantry Division “Big Red One”"
    AxisUnitDescription="The town of Niscemi serves as a vital logistics hub for both Italian and German forces held further inland in the Gela sector, and acts as a jumping-off point for counterattacks against the American beachhead. Holding Niscemi and its surrounding highways is essential if the landings at Gela are to be reversed."
    AlliesUnitDescription="Following the successful landings at Gela, the Big Red One has been tasked with pushing inland to secure the town of Niscemi, which Axis forces are using as a staging area for counterattacks against the still vulnerable Allied beachhead."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=6
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=82

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=26)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Semovente4732Destroyer',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Fiat626TruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_CV33Tank_Camo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=8,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.
    VehiclePools(3)=(VehicleClass=Class'DH_Autoblinda41ArmoredCar',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=5,MaxActive=1) // Respawn 1:30.
    VehiclePools(4)=(VehicleClass=Class'DH_AutocarrettaOMSupportGrey',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(5)=(VehicleClass=Class'DH_StuartTank_Sicily',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank_Sicily',bIsInitiallyActive=true,InitialSpawnTimer=240,RespawnTime=120.0,MaxSpawns=5,MaxActive=1) // Respawn 2:00.
    VehiclePools(7)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(8)=(Tag=DUKWLogi,VehicleClass=Class'DH_DUKWSupport',RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // --- Roles ---
    // DH_ItalianTankCrewman: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_ItalianTankCrewman',Setting=ROLE_Limit,Value=2)

    // DH_LivornoCombatEngineer: Combat Engineer
    RoleGivenItems(10)=(Role=Class'DH_LivornoCombatEngineer',Item="DH_Equipment.DHWireCuttersItem")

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
    RoleItems(60)=(Role=Class'DH_USEngineer1stIDSicily',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(61)=(Role=Class'DH_USEngineer1stIDSicily',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_USSergeant1stIDSicily: Sergeant
    RoleSettings(70)=(Role=Class'DH_USSergeant1stIDSicily',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_USSergeant1stIDSicily',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSquadMG1stIDSicily: Light Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_USSquadMG1stIDSicily',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_USSquadMG1stIDSicily',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleItems(90)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_20rndWeapon')
}
