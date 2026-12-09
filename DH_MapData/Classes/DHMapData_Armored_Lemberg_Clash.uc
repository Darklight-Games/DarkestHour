//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Lemberg_Clash.
//==============================================================================

class DHMapData_Armored_Lemberg_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (low confidence): Lemberg (Lvov): Lvov-Sandomierz offensive; no units named.
    Year=1944
    Month=7
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=3
    AlliesReinforcementInterval=3
    RoundDuration=60
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
}
