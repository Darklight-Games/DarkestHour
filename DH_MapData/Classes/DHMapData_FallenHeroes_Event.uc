//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-FallenHeroes_Event.
//==============================================================================

class DHMapData_FallenHeroes_Event extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: last days of Stalingrad, at the Univermag.
    Year=1943
    Month=1
    AxisUnitName="6th Armee Fuhrungsabt Alarmeinheiten"
    AlliesUnitName="15 Guards Rifle Division, 64th Army"
    AxisUnitDescription="The few remaining combat-worthy troops around the 6th Army headquarters area. The soldiers are experienced, tired and desperate, as the Soviet ring closes in on them, trying to secure a perimeter around the Univermag store.||Objectives:||With the Soviets attacking from across the square, first secure the Univermag itself, then work through the square and on to the Technical School in the far corner. You have the last running armor as support."
    AlliesUnitDescription="15 Guards is leading the charge from the South for 64 Army, with the mission to annihilate the remaining Germans in the city centre, crushing them against 62nd Army that has held the city for so long.||Objectives:||Work your way across Fallen Fighters Square, clearing all remaining opposition. Starting at the Technical School, assault the park and then clear out the Univermag store. The Germans are trying to dig in here for a last defense - so destroy them first!"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=15
    RoundDuration=30
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=-13
    Season=SEASON_Winter
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=1,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(5)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(6)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(7)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(8)=Class'DH_45mmM1937GunConstruction'
    RestrictedConstructions(9)=Class'DH_45mmM1942GunConstruction'
    RestrictedConstructions(10)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(11)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(12)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(13)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(14)=Class'DHConstruction_Resupply_Vehicles_Germany'
    RestrictedConstructions(15)=Class'DHConstruction_Resupply_Vehicles_USSR'
    SetupPhaseDuration=240
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=25)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
}
