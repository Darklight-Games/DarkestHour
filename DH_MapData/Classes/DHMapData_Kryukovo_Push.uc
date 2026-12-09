//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kryukovo_Push.
//==============================================================================

class DHMapData_Kryukovo_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (high confidence): Description dates early December 1941.
    Year=1941
    Month=12
    AxisUnitName="113th Schützen Regiment of 1st Panzer Division"
    AlliesUnitName="112th Tank Regiment Shock Troops"
    AxisUnitDescription="6th December 1941, just 4 days after the capturing of Kryukovo just 40km from Moscow. The Soviets are continously harassing our advance. Yesterday, they've crushed our bridgehead near Kryukovo and are advancing steadily. Not one step back! Stand and  hold your ground until reinforcements arrive!"
    AlliesUnitDescription="6th December 1941. We are continously harassing German lines with strong counter-attacks. On December 2nd 1941 Germans captured a little town named Kryukovo just 40kms from Moscow. Your mission is to crush their positions, take back Kryukovo and drive them back from our lands!"
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    RoundDuration=25
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=34.0
    BaseMunitionPercentages(1)=45.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=17
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
}
