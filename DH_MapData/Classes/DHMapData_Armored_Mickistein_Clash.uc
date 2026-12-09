//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Mickistein_Clash.
//==============================================================================

class DHMapData_Armored_Mickistein_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (medium confidence): 1st Panzer vs 12th Mechanized Corps: Raseiniai.
    Year=1941
    Month=6
    AxisUnitName="1st Panzer Division"
    AlliesUnitName="12th Mechanized corps"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=50
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
}
