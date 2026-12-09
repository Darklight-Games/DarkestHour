//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Oosterbeek_Advance.
//==============================================================================

class DHMapData_Oosterbeek_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): 1st Airborne at Oosterbeek.
    Year=1944
    Month=9
    AxisUnitName="SS mixed Infantry Battalion (Kampfgruppe Harder & Kampfgruppe Allworden)"
    AlliesUnitName="1st Airborne Divsion"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"
    AxisReinforcementInterval=14
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=85
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
}
