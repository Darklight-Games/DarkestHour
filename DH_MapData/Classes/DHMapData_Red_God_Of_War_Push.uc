//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Red_God_Of_War_Push.
//==============================================================================

class DHMapData_Red_God_Of_War_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Operation Mars, Tsitsina, November 1942 (lead leveler confirmed Operation Mars).
    Year=1942
    Month=11
    AxisUnitName="2nd Luftwaffe Field Division"
    AlliesUnitName="35th Mechanized Brigade"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=18
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    VehiclePools(0)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
}
