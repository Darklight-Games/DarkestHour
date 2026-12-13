//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Carentan_Causeway_Push.
//==============================================================================

class DHMapData_Carentan_Causeway_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): 502nd PIR on the Carentan causeway.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="Fallschirmjäger-Regiment 6"
    AlliesUnitName="502nd Parachute Infantry Regiment, 101st Airborne Division"
    AxisUnitDescription="Originally formed in early 1943 and attached to the 2nd Fallschirm-Division, Fallschirmjäger-Regiment 6 initally saw action in Italy where it was badly mauled. When 2FJD left for Russia, FJR6 was disbanded.|In January 1944 the regiment was reformed in Köln-Wahn and by April 1944 was stationed at Periers on the Cotentin peninsular where it was attached first to 91 Luftlande-Division then to 2FJD.|On D-Day, FJR6 was the only fallschirmjäger formation actually in Normandy and so was commited to battle as an independant unit in the Carentan - Ste. Mare Eglise - Come du Mont area. After a fierce 6 week battle to hold Carentan, the remnants of the regiment withdew to St. Lô where they were surrounded before escaping only to be caught in the Falaise pocket.|By the time the battle for Normandy was over, fewer than 40 men of Fallschirmjäger-Regiment 6 were able to answer roll call."
    AlliesUnitDescription="In July 1941, the United States Army formed the 502nd Parachute Battalion as an experimental unit to test the doctrine and tactics of parachute assault.|The unit was re-designated as the 502nd Parachute Infantry Regiment in March 1942 and in August that year formed part of the new 101st Airborne Division."

    // --- Round ---
    NumObjectiveWin=4
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.57

    // --- Environment ---
    TempFahrenheit=68

    // --- Roles ---
    // DH_FJSniper: Sniper
    RoleItems(0)=(Role=Class'DH_FJSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_FJSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_FG42ScopedWeapon')
}
