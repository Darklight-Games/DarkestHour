//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Niscemi_Outskirts_Advance.
//==============================================================================

class DHMapData_Niscemi_Outskirts_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AxisNation=NATION_Italy
    // Date (high confidence): Sicily landings.
    Year=1943
    Month=7
    AxisUnitName="4ª Divisione di fanteria “Livorno”"
    AlliesUnitName="16th Infantry Regiment, 1st Infantry Division “Big Red One”"
    AxisUnitDescription="The town of Niscemi serves as a vital logistics hub for both Italian and German forces held further inland in the Gela sector, and acts as a jumping-off point for counterattacks against the American beachhead. Holding Niscemi and its surrounding highways is essential if the landings at Gela are to be reversed."
    AlliesUnitDescription="Following the successful landings at Gela, the Big Red One has been tasked with pushing inland to secure the town of Niscemi, which Axis forces are using as a staging area for counterattacks against the still vulnerable Allied beachhead."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=82
    SetupPhaseDuration=180
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=26)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_StuartTank_Sicily',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_Sicily',bIsInitiallyActive=true,InitialSpawnTimer=240,RespawnTime=120.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_Semovente4732Destroyer',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_Fiat626TruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(Tag=DUKWLogi,VehicleClass=Class'DH_DUKWSupport',RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_CV33Tank_Camo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=8,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_Autoblinda41ArmoredCar',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_AutocarrettaOMSupportGrey',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
