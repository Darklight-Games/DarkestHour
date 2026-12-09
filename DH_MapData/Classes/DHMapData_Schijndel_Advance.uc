//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Schijndel_Advance.
//==============================================================================

class DHMapData_Schijndel_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (low confidence): 9th Para Battalion and Royal Scots Greys vs 275th Division near Schijndel.
    Year=1944
    Month=10
    AxisUnitName="1/948 Regiment 275 Grenadier Division"
    AlliesUnitName="9th Battalion, Parachute Regiment/ Royal Scots Greys"
    AxisUnitDescription="From: HQ 275th Infanterie Division||To: 1. Abteilung, 984 Grenadiere Regiment||British Paratroopers have executed landings all around your position at Schijndel. Be prepared for them to link up with medium armored forces reported moving into your sector.||Schijndel is a critical element to disrupt their supply lines needed for the invasion landings. You must destroy the enemy forces and retain control of Schijndel.||A detachment of assault guns is moving now to your support. Hold your positions!||Made by Cpl. van den Dungen [29th ID], 6.0 Port and Edit by Pvt. Kreidelheim [29th ID]"
    AlliesUnitDescription="From: HQ 3rd Parachute Brigade||To: 9th Battalion, Parachute Regiment||Advance on Schijndel with utmost speed and take control of the village.||You will link up on the West side with tanks of Royal Scots Greys.||Aerial reconaissance reports German self-propelled guns in the immediate area. Larger German units are moving toward Schijndel from the East so speed is of the essence.||Use your armoured support well, it is likely the key to victory.||Made by Cpl. van den Dungen [29th ID], 6.0 Port and Edit by Pvt. Kreidelheim [29th ID]"
    AxisReinforcementInterval=22
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.51
    SetupPhaseDuration=125
    SpawningEnabledTime=40
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=28,AlliesReinforcements=28)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true,OnVehicleSpawnedEvent=5)
    VehiclePools(2)=(VehicleClass=Class'DH_Cromwell6PdrTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_PantherGTank',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(8)=(Tag=sdzd,VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',RespawnTime=180.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=210.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_Marder3MDestroyer',bIsInitiallyActive=true,RespawnTime=66.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar',bIsInitiallyActive=true,RespawnTime=210.0,MaxSpawns=3,MaxActive=1)
}
