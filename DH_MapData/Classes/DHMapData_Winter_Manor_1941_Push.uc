//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Winter_Manor_1941_Push.
//==============================================================================

class DHMapData_Winter_Manor_1941_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Winter 1941, Soviet winter offensive.
    Year=1941
    Month=12
    AxisUnitName="Wehrmacht"
    AlliesUnitName="Red Army"
    AxisUnitDescription="Winter 1941. You are attached to a regimental HQ that supposedly is behind the front lines. Soon however you discover that the Russians have begun a winter offensive and you must scramble to defend the area and prevent being overrun."
    AlliesUnitDescription="Winter 1941. You are the spearhead of an offensive to push the Germans back from the gates of Moscow. You have run into a headquarters of the regimental level, and you now attempt to overrun it."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=5
    RoundDuration=33
    TempFahrenheit=85
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=BT7,VehicleClass=Class'DH_BT7Tank_Snow',RespawnTime=150.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(1)=(Tag=T60,VehicleClass=Class'DH_T60Tank_Snow',RespawnTime=25.0,MaxSpawns=4,MaxActive=1,OnDepleteActivatePool=BT7)
    VehiclePools(2)=(Tag=pziii,VehicleClass=Class'DH_PanzerIIIJTank_Snow',RespawnTime=20.0,MaxSpawns=1,MaxActive=1)
}
