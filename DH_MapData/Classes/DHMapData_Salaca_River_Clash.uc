//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Salaca_River_Clash.
//==============================================================================

class DHMapData_Salaca_River_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Level description: Courland, July 1944 to May 1945; the Salaca was fought over in September 1944 (Riga offensive).
    Year=1944
    Month=9
    AxisUnitName="58th Infantry Division of the 18th Army"
    AlliesUnitName="33rd Rifle Division of the 16th Rifle Corps"
    AxisUnitDescription="Experianced from the invasions of Poland and France. This infantry division is now faced with the task of clearing the flanks of the Army North panzers. A small pocket of defence in eastern Latvia is their next target on the road to Leningrad. ||Objectives:|| There are a total of five objectives. The central bridge objective is a priority for this mission. Once that is taken the last two objectives are unlocked. Satchel pickups can be found scattered around the map and should be used to disable the numerous Soviet anti-tank guns. Light artillery is also available and should be put to effective use on the Russian heavy tanks."
    AlliesUnitDescription="With the Soviet units being destroyed to the north of them, the 33rd Rifle Division has escaped disaster thus far. They now must delay the axis war machine by holding their own fortified positions against German infantry and tanks. ||Objectives:|| Take and hold all five objectives for victory. The bridge objective must be captured in order to unlock the last two objectives. Tank support and light artillery is available. Anti-tank guns can be found covering the road and should be manned at all times."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
}
