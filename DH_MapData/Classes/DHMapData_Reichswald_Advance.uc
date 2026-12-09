//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Reichswald_Advance.
//==============================================================================

class DHMapData_Reichswald_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): 53rd Welsh Division: Operation Veritable.
    Year=1945
    Month=2
    AxisUnitName="84th Division (1062nd Grenadier Regiment)"
    AlliesUnitName="53rd (Welsh) Infantry Division Supported by Armor of the 9th Royal Tank Regiment"
    AxisUnitDescription="84th Division are tasked with holding key junctions in the Reichswald forest to stall the Allied advance to the Rhein River. Strong defensive positions have been prepared with excellent fields of fire, and some limited armor support has been allocated in the form of theSchwere Panzerjager Abteilung 655. Make use of the terrain advantage and delay the British advance as long as possible."
    AlliesUnitDescription="Infantry and armor of the 53rd (Welsh) Infantry Division are tasked with clearing German hardpoints and artillery positions in the Reichswald forest as part of Operation Veritable. The terrain is a mix of deforested defensive positions and dense woods. The Commonwealth forces must utilize their superior armor and artillery support, or flank through the dense forest cover to overwhelm the prepared German positions."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=18
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=32
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=3,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak36ATGunConstruction'
}
