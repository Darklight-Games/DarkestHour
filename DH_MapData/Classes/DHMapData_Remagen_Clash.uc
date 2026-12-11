//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Remagen_Clash.
//==============================================================================

class DHMapData_Remagen_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Remagen bridge.
    Year=1945
    Month=3
    AxisUnitName="Kampfgruppe Bratge"
    AlliesUnitName="27th Armored Infantry Battalion, 9th Armored Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=20
    DangerZoneBalance=1
    TempFahrenheit=0
    SetupPhaseDuration=70
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=10,AlliesReinforcements=10)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
}
