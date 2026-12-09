//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Leszinow_Advance.
//==============================================================================

class DHMapData_Leszinow_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Confirmed by lead leveler as Poland, 1944; July (Soviet advance into Poland) is assumed.
    Year=1944
    Month=7
    AxisReinforcementInterval=18
    AlliesReinforcementInterval=20
    RoundDuration=0
    bHardTeamRatio=true
    Season=SEASON_Spring
    Weather=WEATHER_Rainy
}
