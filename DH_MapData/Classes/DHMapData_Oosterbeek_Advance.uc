//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Oosterbeek_Advance.
//==============================================================================

class DHMapData_Oosterbeek_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): 1st Airborne at Oosterbeek.
    Year=1944
    Month=9
    AxisUnitName="SS mixed Infantry Battalion (Kampfgruppe Harder & Kampfgruppe Allworden)"
    AlliesUnitName="1st Airborne Divsion"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"
    AxisReinforcementInterval=14
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=85
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
    SetupPhaseDuration=90
    SpawningEnabledTime=15
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=25)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(Tag=churchill8,VehicleClass=Class'DH_ChurchillMkVIITank',RespawnTime=240.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_Cromwell95mmTank',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(Tag=kingtiger,VehicleClass=Class'DH_Tiger2BTank',RespawnTime=210.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=Jagdpanther,VehicleClass=Class'DH_JagdpantherTank_CamoTwo',RespawnTime=240.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
