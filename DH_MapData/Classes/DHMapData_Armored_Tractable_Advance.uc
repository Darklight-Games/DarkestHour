//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Tractable_Advance.
//==============================================================================

class DHMapData_Armored_Tractable_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): Operation Tractable.
    Year=1944
    Month=8
    AxisUnitName="89. Infanterie-Division and 116. Panzer-Division"
    AlliesUnitName="4th Canadian Armored Division"
    AxisUnitDescription="We must keep the gap open, so our comrades can escape the kessel and keep fighting - hold this area at all costs! Expect lots of opposing armor, but know that our own panzer forces are with you and outclass the enemy. You may fall back when absolutely necessary from outlying areas, trading a little space for precious time. But make the enemy bleed for every metre of ground, and under no circumstance may you give up Saint-Lambert-sur-Dives!"
    AlliesUnitDescription="Take the Saint-Lambert-sur-Dives area - and do it fast! We can't give the enemy time to breathe. Drive on and maintain the momentum at all costs. The longer this takes, the more Germans can escape encirclement in the Falaise pocket. This is a once only opportunity to cut the war short by trapping and destroying most of the enemy forces. We have plenty of armor, as well as good artillery support. The German units are certainly not beaten and we also expect them to have strong armored forces, but you must sweep them aside and seize your objective."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    RoundDuration=75
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=78
    SetupPhaseDuration=180
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(1)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=255)
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(7)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(8)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(13)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=6)
    VehiclePools(14)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(16)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(17)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(18)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(19)=(VehicleClass=Class'DH_HetzerDestroyer_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,OnActivatedEvent=On,OnDeactivatedEvent=On)
    VehiclePools(20)=(VehicleClass=Class'DH_T_5GTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(21)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(22)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(23)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,InitialSpawnTimer=600,MaxSpawns=3,MaxActive=1)
}
