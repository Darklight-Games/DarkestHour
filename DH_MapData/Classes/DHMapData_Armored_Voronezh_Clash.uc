//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Voronezh_Clash.
//==============================================================================

class DHMapData_Armored_Voronezh_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Voronezh: Case Blue; no units named.
    Year=1942
    Month=7
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    RoundDuration=60
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=80
}
