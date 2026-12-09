//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_La_Champagne_Advance.
//==============================================================================

class DHMapData_Armored_La_Champagne_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): Level description: Operation Spring.
    Year=1944
    Month=7
    AxisUnitName="1. SS Leibstandarte AH"
    AlliesUnitName="North Nova Scotia Highlanders, 2nd Canadian Armoured Brigade"
    AxisUnitDescription=""
    AlliesUnitDescription="Orders:          Primary Objective:        The Primary objective is to attack and secure the village Tilly-La-Campagne.     The village has been bombarded by numerous Strategic bombers and a 4h Artillery barrage by tree AGRA (Army Groups Royal Artillery).       It is not likely that the enemy has survived the heavy Artillery Barrage. We suspect no or little opposition at Tilly-La-Campangne.         Secondary Objective:    After securing Tilly-La-Campagne move quickly SE to cut off the Highway N158 Cean-Falaise.                                                                   Commander North Nova Scotia Highlanders            Lieutenant-Colonel C. Petch                                                Scenario designers note: If you manage to take and hold all of Tilly at the end this historical scenario...you could consider it a partial success for the Allied side."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.58
    bHardTeamRatio=true
    TempFahrenheit=50
    SetupPhaseDuration=240
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=32,AlliesReinforcements=40)
    VehiclePools(0)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255)
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5)
    VehiclePools(3)=(VehicleClass=Class'DH_WolverineTank_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(7)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_PantherGTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(9)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12)
    VehiclePools(11)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(13)=(VehicleClass=Class'DH_OpelBlitzSupport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(14)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(15)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(16)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
    VehiclePools(17)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(18)=(VehicleClass=Class'DH_JagdpantherTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(19)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(20)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(21)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(22)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(23)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(24)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
}
