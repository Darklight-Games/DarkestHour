//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Villa_Cecilia_Defence.
//==============================================================================

class DHMapData_Villa_Cecilia_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Defence'
    AxisNation=NATION_Italy
    // Date (high confidence): Sicily landings.
    Year=1943
    Month=7
    AxisUnitName="4ª Divisione di fanteria “Livorno”"
    AlliesUnitName="US 82nd Airborne Division"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=12
    RoundDuration=20
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=85
    SetupPhaseDuration=90
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=12,AlliesReinforcements=10)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
    RoleSettings(0)=(Role=Class'DH_LivornoAssault',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_USCorporal82nd',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_USCorporal82nd',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(2)=(Role=Class'DH_USRifleman82nd',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(3)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(4)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(5)=(Role=Class'DH_USSergeant82nd',Slot=SLOT_Primary,Index=2,Item=None)
}
