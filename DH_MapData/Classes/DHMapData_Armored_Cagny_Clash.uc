//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Cagny_Clash.
//==============================================================================

class DHMapData_Armored_Cagny_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_Britain
    // Date (high confidence): Level description: VIII Corps armoured advance through Cagny (Operation Goodwood).
    Year=1944
    Month=7
    AxisUnitDescription="Kampfgruppe von Luck"
    AlliesUnitDescription="11th Armoured Division"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=30
    bHardTeamRatio=true
    TempFahrenheit=80
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=6)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(3)=(VehicleClass=Class'DH_TigerTank_Late',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=15.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(8)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=10)
    VehiclePools(9)=(VehicleClass=Class'DH_Cromwell6PdrTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(11)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,RespawnTime=10.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(13)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
}
