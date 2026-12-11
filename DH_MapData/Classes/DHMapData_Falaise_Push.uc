//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Falaise_Push.
//==============================================================================

class DHMapData_Falaise_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Level description: Falaise Pocket, 12 to 21 August 1944 (its units are 352nd ID vs 29th ID).
    Year=1944
    Month=8

    // --- Briefing ---
    AxisUnitName="German 352.ID, 914th Regiment supported by various Luftwaffe and static defenses"
    AlliesUnitName="US 29th Infantry Division, 175th Regiment supported by the 747th Tank Battalion"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"

    // --- Round ---
    RoundDuration=30
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15

    // --- Environment ---
    TempFahrenheit=85

    // --- Roles ---
    // DH_USSergeant29th: Sergeant
    RoleItems(0)=(Role=Class'DH_USSergeant29th',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon')

    // DH_USSquadMG29th: Light Machine-Gunner
    RoleSettings(10)=(Role=Class'DH_USSquadMG29th',Setting=ROLE_Limit,Value=1)

    // DH_WHAssault: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=1)

    // DH_WHSquadLeader: Sergeant
    RoleSettings(30)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=1)
}
