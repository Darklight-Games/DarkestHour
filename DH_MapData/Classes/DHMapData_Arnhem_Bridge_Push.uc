//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Arnhem_Bridge_Push.
//==============================================================================

class DHMapData_Arnhem_Bridge_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    AlliedNation=NATION_Britain
    // Date (high confidence): Arnhem: 1st Airborne vs II SS Panzer Corps.
    Year=1944
    Month=9
    AxisUnitName="II SS Panzer Corps"
    AlliesUnitName="1st Airborne Division 'Red Devils'"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=30
    AlliesToAxisRatio=0.45
    BaseMunitionPercentages(1)=45.0
    bIsDangerZoneInitiallyEnabled=false
    Season=SEASON_Autumn
}
