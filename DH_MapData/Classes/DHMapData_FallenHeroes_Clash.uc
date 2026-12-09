//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-FallenHeroes_Clash.
//==============================================================================

class DHMapData_FallenHeroes_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: last days of Stalingrad, at the Univermag.
    Year=1943
    Month=1
    AxisUnitName="6th Armee Fuhrungsabt Alarmeinheiten"
    AlliesUnitName="15 Guards Rifle Division, 64th Army"
    AxisUnitDescription="The few remaining combat-worthy troops around the 6th Army headquarters area. The soldiers are experienced, tired and desperate, as the Soviet ring closes in on them, trying to secure a perimeter around the Univermag store.||Objectives:||With the Soviets attacking from across the square, first secure the Univermag itself, then work through the square and on to the Technical School in the far corner. You have the last running armor as support."
    AlliesUnitDescription="15 Guards is leading the charge from the South for 64 Army, with the mission to annihilate the remaining Germans in the city centre, crushing them against 62nd Army that has held the city for so long.||Objectives:||Work your way across Fallen Fighters Square, clearing all remaining opposition. Starting at the Technical School, assault the park and then clear out the Univermag store. The Germans are trying to dig in here for a last defense - so destroy them first!"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=40.0
    BaseMunitionPercentages(1)=70.0
    bIsDangerZoneInitiallyEnabled=false
    DangerZoneBalance=1
    TempFahrenheit=-13
    Season=SEASON_Winter
}
