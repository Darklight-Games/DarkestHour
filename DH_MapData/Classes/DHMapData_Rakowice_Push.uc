//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rakowice_Push.
//==============================================================================

class DHMapData_Rakowice_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Rakowice Airfield, Kraków, 25 January 1945.
    Year=1945
    Month=1
    AxisUnitName="Kampfgruppe 78.Sturm Division"
    AlliesUnitName="241 Rifle Division of 38 Army"
    AxisUnitDescription="This is the remains of a heavily reinforced infantry division, that had found fame across the Eastern Front for the many times it had successfully assaulted heavy Soviet positions. Badly battered now, the Kampfgruppe that remains has to defend hard.||Objectives:||Hold on to as many of the Objectives as possible. The Soviets can be held at the outset, at the Forward Perimeter, for a significant time. But if that Objective falls, the rest must be held, especially the Control Tower."
    AlliesUnitDescription="This division had achieved fame in the liberation of Vinnitsa the previous year. This is a combat-hardened rifle unit, originally formed from one of the pre-war Soviet tank divisions.||Objectives:||The first Objective is to clear the German Forward Perimeter bunkers, to open the way onto the airfield proper. With that taken, there are two subsidiary Objectives to take: the Flak Gun Position and a second Bunker. These both need to be secured so that the final Objective at the Control Tower can be taken."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=15
    AlliesToAxisRatio=0.57
    TempFahrenheit=20
    Season=SEASON_Winter
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_Stug3GDestroyer_SnowOne',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_BA64ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=222.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=111.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_T3476_43TankSnow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=4,MaxActive=1)
}
