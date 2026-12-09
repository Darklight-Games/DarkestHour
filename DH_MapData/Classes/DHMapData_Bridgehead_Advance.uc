//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Bridgehead_Advance.
//==============================================================================

class DHMapData_Bridgehead_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): Level description: February 1945, North Rhine River (fictional, loosely Operation Plunder).
    Year=1945
    Month=2
    AxisUnitName="Fallschirmjäger and Panzer Division"
    AlliesUnitName="British and Canadian Forces"
    AxisUnitDescription="Fallschirmjäger and Panzer forces must repel the Allied assault. Hold the bridges long enough to be rigged and demolished. Use the choke points to your advantage. Panzers stick together, separating will result in getting flanked."
    AlliesUnitDescription="British and Canadian forces must move quickly and secure two bridges forming a bridgehead to eradicate Fallschirmjäger and Panzer occupation. Bridges can be rigged for demolition and if not captured in time will be destroyed failing your operation. To break through at choke points, use artillery and smoke. Avoid long distant armor battles and flank heavier armor."
    AxisReinforcementInterval=22
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=40
    Season=SEASON_Spring
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Canada',Limit=-1,MaxActive=18)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=10)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=3,MaxActive=1)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=3,MaxActive=3)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Flakvierling38GunConstruction',Limit=3,MaxActive=1)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_6PounderGunConstruction',Limit=-1,MaxActive=6)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_17PounderGunConstruction',Limit=-1,MaxActive=4)
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_Bofors40mmGunConstruction',Limit=-1,MaxActive=2)
    Constructions(11)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=3,MaxActive=2)
    Constructions(12)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(13)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=4,MaxActive=2)
    Constructions(14)=(TeamIndex=1,ConstructionClass=Class'DH_ML3InchMortarConstruction',Limit=4,MaxActive=2)
}
