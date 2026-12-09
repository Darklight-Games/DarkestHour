//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lutremange_Clash.
//==============================================================================

class DHMapData_Lutremange_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Level description: December 1944 (fictional engagement).
    Year=1944
    Month=12
    AxisUnitName="1st SS and Mixed Forces"
    AlliesUnitName="4th AD, 35th ID"
    AxisUnitDescription="Starting off as Hitler's perosonal guard, the 1st SS Panzer grew to be a full fledged Panzer division.  Supporting the 1st SS are mixed forces of various Axis divisions."
    AlliesUnitDescription="The 4th AD was the spearhead of Patton's 3rd army.  The 35th Division was a National Guard unit until brought to active service for the war, it consists of from Missouri and Kansas."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    TempFahrenheit=12
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
}
