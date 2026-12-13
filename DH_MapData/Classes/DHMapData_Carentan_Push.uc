//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Carentan_Push.
//==============================================================================

class DHMapData_Carentan_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_ExtraSmall
    // Date (high confidence): 506th PIR at Carentan.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="Fallschirmjäger-Regiment 6"
    AlliesUnitName="506th PIR, 101st Airborne "
    AxisUnitDescription="To: Colonel von der Heydte, CO, Fallschirmjäger-Regiment 6||From: HQ Army Group B||You are commanded to hold the town of Carentan.||This town and the causeway leading to the sea must be in our hands to support our critical counter-attack on the invasion beacheads. The remaining troops of Grenadier-Regiment 1058 are assigned to your command, PanzerGrenadiers have been ordered to move to your support but, using the troops you have, you must hold the town of Carentan, even to the last man.||Signed Erwin Rommel."
    AlliesUnitDescription="To: CO 506th Parachute Infantry Regiment|From: CG 101st U.S. Airborne Division||Elements of the Division continue to maneuver to surround Carentan.||You are ordered to take the town itself and seize and hold the main bridge leading to Isigny to the East.||Intelligence indicates it is lightly held at this time but by high quality troops (6th Parachute Regt). Furthermore, heavier forces are attempting to reinforce its garrison.You must strike and succeed before they can arrive.||Good Luck!"

    // --- Round ---
    RoundDuration=15
    NumObjectiveWin=4
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Environment ---
    TempFahrenheit=80
}
