//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kasserine_Pass_Advance.
//==============================================================================

class DHMapData_Kasserine_Pass_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Kasserine Pass (map is set to Summer).
    Year=1943
    Month=2
    AxisUnitName="10. Panzerdivision, 21. Panzerdivision"
    AlliesUnitName="2nd Corps"
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=25
    RoundDuration=0
    BaseMunitionPercentages(0)=120.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=90
    Weather=WEATHER_Rainy
}
