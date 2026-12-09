//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Les_Champs_de_Losque_Advance.
//==============================================================================

class DHMapData_Les_Champs_de_Losque_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: fifth day of Operation Cobra, 29 July.
    Year=1944
    Month=7
    AxisUnitName="Kampfgruppe Scholze / Panzer-Lehr-Division accompanied by some Fallschirmjägers"
    AlliesUnitName="Combat Command B, 3rd Armored Division accompanied by 18th Infantry Regiment and the 1st Infantry Division"
    AxisUnitDescription="For two days, no relief for our units. Between untimely allied bombardments and incessant waves of armoured vehicles, the morale starts to weaken. Today, a hard fight is coming. The scouts of the Fallschirmjägers have seen this morning at dawn a grouping of allied armored vehicles. They are located about 1 kilometer north-east of the olivette. Our objective is  to ambush them near the farm. We must block them at all costs!||"
    AlliesUnitDescription="Since the beginning of the week, the losses have been numerous. Many losses in men and materials are to be deplored. In spite of the support of our artillery and air force, the enemy is still fighting fiercely, nothing stops them. Crossing a hedge is like Russian roulette. We don't have much time left to make the junction with group B. For this we will make a direct breakthrough to the south of Champs-de-Losque. In spite of the high enemy concentration, the taking of the wood is now strategic, its high slope will allow us a better visual recognition of the next hedges. "
    AxisReinforcementInterval=17
    AlliesReinforcementInterval=12
    RoundDuration=0
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=60
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=3,MaxActive=1)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_Pak38ATGunConstruction'
}
