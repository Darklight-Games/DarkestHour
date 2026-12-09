//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Bremoy_Advance.
//==============================================================================

class DHMapData_Bremoy_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Level description: August 1st 1944, Operation Bluecoat.
    Year=1944
    Month=8
    AxisUnitName="21. Panzer-Division, Panzergrenadier-Regiment 192 supported by schwere Panzer-Abteilung 503"
    AlliesUnitName="Guards Armoured Division & 44th Infantry Brigade,15th (Scottish) Infantry Division"
    AxisUnitDescription="You are point of a retreat column of mobile units attached to Gen. Heinrich Eberbach's Panzergruppe 'West'. Major Rausch, CO of Panzergrenadier-Regiment 192 has ordered you to secure the important road junction of Bremoy, and adjacent Hill 309, from which our retreating columns could be observed and, if possible to deny further enemy's advance.||You have entered Bremoy unopposed. No air attacks on the way, they must be taking a rest after the previous battle. The local population is sullen now that they see you how you are digging in. You have ordered them to evacuate towards your main column. No need for them going on to alert the enemies scouts. So far no sight of any allied troops, but that can change any second."
    AlliesUnitDescription="You have been ordered by the Guards Armoured Division and 15th Scottish Infantry Division to secure the village of Bremoy. Bremoy is an important cross-roads and neighbouring Hill 309 commands a view over wide stretch of the countryside. Capturing Bremoy will cut off the retreat path for mobile German units streaming towards Saint-Pierre Tarentaine and Vire.||Aerial reconnaissance indicates motorised and light German armour passing east on various roads. Nobody knows how far and where they went during the night. It is most likely that you will find Bremoy unoccupied. If that is the case, dig in and hold the cross-roads and Hill 309 at all cost. If the enemy should have entered the village, you must establish a cork there by throwing him out and deny possession of the cross-roads and the hill to him."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.51
    TempFahrenheit=77
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=0,MaxActive=0)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=2)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_17PounderGunConstruction',Limit=2,MaxActive=1)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=3,MaxActive=2)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Bofors40mmGunConstruction',Limit=1,MaxActive=1)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=1,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_Flak88GunConstruction'
}
