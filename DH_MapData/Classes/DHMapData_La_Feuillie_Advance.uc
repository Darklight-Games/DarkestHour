//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Feuillie_Advance.
//==============================================================================

class DHMapData_La_Feuillie_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=7
    AxisUnitName="2. SS Panzer-Division Das Reich"
    AlliesUnitName="4th Armored Division, Combat Command B"
    AxisUnitDescription="Axis forces attempt to defend their sectors around the commune of La Feuillie during the Allied breakout as part of Operation Cobra."
    AlliesUnitDescription="4th Armored Division pushes into German held lines at La Feuillie as part of the larger Operation Cobra breakout."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=8
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=70
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=4,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=3,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=5,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_Pak38ATGunConstruction'
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=39,AlliesReinforcements=36)
    MaxTeamVehicles(0)=4
    MaxTeamVehicles(1)=5
    VehiclePools(0)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(3)=(VehicleClass=Class'DH_ShermanTankA_M4A176W_Camo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(Tag=WespeUnlock,VehicleClass=Class'DH_WespeTankCamoOne',RespawnTime=90.0,MaxSpawns=6,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(8)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=25.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_KubelwagenCar_SS',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(18)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=160.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(19)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1)
}
