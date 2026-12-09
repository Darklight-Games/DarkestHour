//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Celles_Clash.
//==============================================================================

class DHMapData_Armored_Celles_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Celles: 2nd Panzer vs US 2nd Armored at Christmas 1944.
    Year=1944
    Month=12
    AxisUnitName="2nd Panzer Division"
    AlliesUnitName="2nd Armored Division"
    AxisUnitDescription="Elements of 2nd Panzer Division"
    AlliesUnitDescription="Elements of the 2nd Armored Division"
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    RoundDuration=50
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
}
