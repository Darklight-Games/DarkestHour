//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Jurques_Dusk_Advance.
//==============================================================================

class DHMapData_Jurques_Dusk_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Level description: August 3 1944, Tiger Hill near Jurques.
    Year=1944
    Month=8
    AxisUnitName="Panzer-Grenadier-Regiment 192 and Panzeraufklärungs-Abteilung 21, 21. Panzer-Division, reinforced by 10.SS-Panzer-Regiment, 10.SS-Panzer-Division”Frundsberg”"
    AlliesUnitName="7th Battalion, 130th Brigade, Hampshire Regiment and Sherwood Rangers Yeomanry"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=45.0
    TempFahrenheit=70
    Season=SEASON_Autumn
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Britain',Limit=-1,MaxActive=7)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_M116GunConstruction'
}
