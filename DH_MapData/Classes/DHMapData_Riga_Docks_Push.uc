//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Riga_Docks_Push.
//==============================================================================

class DHMapData_Riga_Docks_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: October 10 to 29, 1944.
    Year=1944
    Month=10
    AxisUnitName="329. Infantry Division"
    AlliesUnitName=" 22nd Guards Rifle Corps"
    AxisUnitDescription="During the Soviet occupation of Riga, the last remaining German forces, members of the 329. Infantery Division and parts of the parts of the newly formed XXXVIII. Armygroup “Grasser” need to make their way through to the harbour and secure the docks in order to have an organized retreat."
    AlliesUnitDescription="Shortly after having arrived the Riga harbour district by train, soldiers of the 22nd Guards Rifle Corps need to secure the unprotected docks and prevent a german breakthrough."
    AxisReinforcementInterval=13
    AlliesReinforcementInterval=15
    RoundDuration=11
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=70.0
    TempFahrenheit=78
    Season=SEASON_Autumn
    SetupPhaseDuration=90
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=200,AlliesReinforcements=200)
}
