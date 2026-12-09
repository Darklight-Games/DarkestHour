//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Valko_Advance.
//==============================================================================

class DHMapData_Valko_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (medium confidence): III Panzer Corps vs 6th Guards Tank Army; description dates October 1944.
    Year=1944
    Month=10
    AxisUnitName="III Panzer Corps"
    AlliesUnitName="6th Guards Tank Army"
    AxisUnitDescription="Fearing encirclement, commander of Army Group South Ukraine Generaloberst (Colonel General) Johannes Friessner requested Hitler's permission to withdraw. Hitler refused to authorize it but promised additional forces for Friessner's army group. Hitler ordered Friessner to start a new offensive with the goal of a destruction of two of Malinovsky's Armies, the 27th Army and the 6th Guards Tank Army. In addition, he was ordered to retake two vital passes in the Southern Carpathians."
    AlliesUnitDescription="October 1944: The great Soviet drive of the summer crested in Hungary where desparate German units, far closer to their supply depots, finally slowed the Soviet spearheads in eastern Hungary. In late October, near the town of Debrecen two German Korps sought to cut off and destroy a Soviet Mechanized group that had outrun its infantry support. "
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=12
    RoundDuration=0
    AlliesToAxisRatio=0.515
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=30
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    SetupPhaseDuration=140
    PhaseEndReinforcements=(AxisReinforcements=31,AlliesReinforcements=28)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=5
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_KubelwagenCar_Snow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_UniversalCarrierTransport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(8)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_Snow',RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(Tag=pziv,VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',RespawnTime=500.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_TigerTank_Snow',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(11)=(Tag=sdkfz2342,VehicleClass=Class'DH_Sdkfz2342ArmoredCar_Snow',RespawnTime=220.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(Tag=Jagdtiger,VehicleClass=Class'DH_JagdtigerTank_Snow',RespawnTime=400.0,MaxSpawns=1,MaxActive=1,OnDepleteActivatePool=tighgger2)
    VehiclePools(13)=(VehicleClass=Class'DH_ISU152Destroyer_Late_Snow',bIsInitiallyActive=true,RespawnTime=160.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(14)=(Tag=kingtiger,VehicleClass=Class'DH_Tiger2BTank_Snow502',RespawnTime=300.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(15)=(VehicleClass=Class'DH_IS2Tank_Late_Snow',bIsInitiallyActive=true,RespawnTime=255.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(16)=(Tag=jhjhj,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_Snow',RespawnTime=200.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(VehicleClass=Class'DH_T3476_43TankSnow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(18)=(Tag=pzivjj,VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(19)=(VehicleClass=Class'DH_HetzerDestroyer_Snow',bIsInitiallyActive=true,RespawnTime=222.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(20)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=166.0,MaxSpawns=18,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(21)=(Tag=stg,VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',RespawnTime=333.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(22)=(VehicleClass=Class'DH_Marder3MDestroyer_SnowPaintedCamo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=6,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(23)=(Tag=stg,VehicleClass=Class'DH_SdKfz2519DTransport_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(24)=(VehicleClass=Class'DH_GMCTruckTransport_LL_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(25)=(VehicleClass=Class'DH_WillysJeep_SnowRoof',bIsInitiallyActive=true,RespawnTime=330.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(26)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet_Snow',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=330.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(27)=(VehicleClass=Class'DH_WespeTankWinter',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
