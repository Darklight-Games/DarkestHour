//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Nyiregyhaza_Push.
//==============================================================================

class DHMapData_Nyiregyhaza_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    AxisUnitName="Panzer Corps Feldherrnhalle"
    AlliesUnitName="Cavalry Mechanized Group Pliyev"
    AxisUnitDescription="Our HQ which was built in the park is not complete.|We should get out of the park and protect the street near church."
    AlliesUnitDescription="We enter the town from the west side, and we have to capture the space at the church.|Next we should go through the tram line to enter the park"
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=8
    RoundDuration=19
    AlliesToAxisRatio=0.6
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=70
    Season=SEASON_Autumn
}
