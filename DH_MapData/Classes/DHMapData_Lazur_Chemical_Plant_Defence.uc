//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lazur_Chemical_Plant_Defence.
//==============================================================================

class DHMapData_Lazur_Chemical_Plant_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Level description: Autumn 1942, Stalingrad.
    Year=1942
    Month=10
    AxisUnitName="44th and 71st Infantry Divisions of the 51st Army Corps"
    AlliesUnitName="39th Guards Rifle Division of the 62nd Army"
    AxisUnitDescription="The key to Stalingrad is in your hands. Hold your ground, push the Bolshevik hordes back to Asia, prove to be worthy of our Great Fuhrer's command!||Gott mit uns! Sieg Heil!"
    AlliesUnitDescription="Secure the strategic area of 'Lazur' chemical factory. Crush the German-fascist invaders and make comrade Stalin proud of his Guards!||Uraa! Za Rodiny! Za Stalina!"
    AxisReinforcementInterval=13
    AlliesReinforcementInterval=10
    RoundDuration=0
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=120
    Season=SEASON_Autumn
    SetupPhaseDuration=90
    PhaseEndReinforcements=(AxisReinforcements=21,AlliesReinforcements=19)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
}
