//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Brecourt_Push.
//==============================================================================

class DHMapData_Brecourt_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Brecourt Manor: D-Day.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="1st Battalion, Fallschirmjäger-Regiment 6"
    AlliesUnitName="506th PIR, 101st Airborne Division"
    AxisUnitDescription="To: Bn. 1, Fallschirmjägerregiment 6||From: HQ Fallschirmjägerregiment 6||Attention: Continued reports of American Paratroopers in your area. Be on alert for possible Infantry attack.||Your unit will remain responsible for local security for this battery of the 90th Regt. It is vital that the guns remain in operation as they are badly needed to support resistance to the invasion.||Hold the position."
    AlliesUnitDescription="To: CO, E Company||From: 2nd Bn., 506th PIR||“There's fire along that hedgerow there. Take care of it,"

    // --- Round ---
    RoundDuration=15
    NumObjectiveWin=5
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Environment ---
    TempFahrenheit=74

    // --- Roles ---
    // DH_USCorporal506101st: Corporal
    RoleItems(0)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USEngineer506101st: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_USEngineer506101st',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Primary,Index=1,Item=None)
}
