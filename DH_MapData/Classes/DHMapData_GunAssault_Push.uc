//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-GunAssault_Push.
//==============================================================================

class DHMapData_GunAssault_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    // Date (high confidence): Level description: late August 1944 in the bocage.
    Year=1944
    Month=8
    AxisUnitName="German Flak and infantry unit"
    AlliesUnitName="82nd Airborne Division"
    AxisUnitDescription="A German 88mm battery, in position for many months in the bocage country of France.  The battery crews are supported by a compnay of regular infantry troops.  As the Allied forces push deeper into France, positions such as this threaten their advance.  Defend your positions!"
    AlliesUnitDescription="Forward elements of 82nd Airborne are charged with locating and destroying a German 88mm battery.  Clear the road toward the objective; occupy the forward Command Post in a local farm house,"
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=7
    RoundDuration=25
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=74
    Weather=WEATHER_Rainy
    VehiclePools(0)=(Tag=PZ3,VehicleClass=Class'DH_PanzerIIINTank',MaxSpawns=1,MaxActive=1)
}
