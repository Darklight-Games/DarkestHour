//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Black_Day_July_Clash_Event.
//==============================================================================

class DHMapData_Armored_Black_Day_July_Clash_Event extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): Prokhorovka: LSSAH vs 5th Guards Tank Army.
    Year=1943
    Month=7
    AxisUnitName="LSSAH"
    AlliesUnitName="5th Guards Tank Army"
    AxisUnitDescription="The German forces involved are primarily from two Waffen-SS divisions, all of which have already suffered losses during the preceding days."
    AlliesUnitDescription="The Soviet 5th Guards Tank army morning assault has failed now pushing them back into a defensive position."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=5
    RoundDuration=0
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=85
}
