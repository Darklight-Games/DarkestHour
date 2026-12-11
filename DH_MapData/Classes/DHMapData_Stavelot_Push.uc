//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Stavelot_Push.
//==============================================================================

class DHMapData_Stavelot_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): Description dates December 17.
    Year=1944
    Month=12
    AxisUnitName="Kamfgruppe “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="Taskforce Hansen 825th BTD"
    AxisUnitDescription="The Stavelot Bridge is the only intact bridge over the Amblève river capable of supporting the weight of our tanks.  We must capture it without hesitation and open the road toward Trois-Ponts."
    AlliesUnitDescription="Your Company arrived yesterday evening on December 17th in the town of Stavelot.  After unsuccessful attempts to blow up the bridge, we are forced to defend the town.  Use the fifty-sevens to slow the enemy down enough to bring in the tank destroyers.  Try to flank the heavier armor or ambush them."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=5
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=2,MaxActive=255)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=4,MaxActive=255)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=6,MaxActive=255)
    VehiclePools(3)=(VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=6,MaxActive=255)
    VehiclePools(4)=(VehicleClass=Class'DH_ShermanTankA_M4A176W_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=4,MaxActive=255)
    VehiclePools(5)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=5,MaxActive=255)
    VehiclePools(6)=(VehicleClass=Class'DH_StuartTank_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=5,MaxActive=255)
    VehiclePools(7)=(VehicleClass=Class'DH_M16Halftrack_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
}
