//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Villa_Cecilia_Defence.
//==============================================================================

class DHMapData_Villa_Cecilia_Defence extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Defence'
    // Date (high confidence): Sicily landings.
    Year=1943
    Month=7
    AxisNation=NATION_Italy

    // --- Briefing ---
    AxisUnitName="4ª Divisione di fanteria “Livorno”"
    AlliesUnitName="US 82nd Airborne Division"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"

    // --- Round ---
    RoundDuration=20
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=12
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=85

    // --- Setup phase ---
    SetupPhaseDuration=90
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=12,AlliesReinforcements=10)

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // --- Roles ---
    // DH_LivornoAssault: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_LivornoAssault',Setting=ROLE_Limit,Value=4)

    // DH_USCorporal82nd: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporal82nd',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(11)=(Role=Class'DH_USCorporal82nd',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_USRifleman82nd: Rifleman
    RoleItems(20)=(Role=Class'DH_USRifleman82nd',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USSergeant82nd: Sergeant
    RoleItems(30)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(31)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(32)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Primary,Index=2,Item=None)
}
