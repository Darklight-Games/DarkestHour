//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Prussia_Push.
//==============================================================================

class DHMapData_Prussia_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (medium confidence): Confirmed by lead leveler as late 1944 to early 1945; January 1945 (East Prussian Offensive) is assumed.
    Year=1945
    Month=1
    AxisUnitName="17.SS-Panzergrenadier-Division “Götz von Berlichingen” "
    AlliesUnitName="3rd Infantry Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=5
    RoundDuration=6
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=0
    Weather=WEATHER_Rainy
}
