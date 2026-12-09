//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Stoumont_Advance.
//==============================================================================

class DHMapData_Stoumont_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Kampfgruppe Peiper at Stoumont.
    Year=1944
    Month=12
    AxisUnitName="1.SS, Leibstandarte, KG Peiper, assisted by 1 company from FJR 6"
    AlliesUnitName="30th ID, 119th Regiment, 3rd Battalion"
    AxisUnitDescription="From: Kampfgruppe Peiper||To: HQ 1st SS Panzer Divison Liebstandarte||“We have succeeded in taking La Gleize and Cheneux and now must take Stoumont. There are indications the Americans defending Stoumont are not well prepared.||We will use all possible speed and aggression to overwhelm their defense. Nothing will slow us down.”"
    AlliesUnitDescription="From: 3rd Bn., 119th Infantry Regt.||To: HQ 30th US Infantry Division||“Fleeing soldiers report that a large German unit spent the night in the forest between Stoumont and La Gleize.||It is only a matter of time before they launch an attack. We are not prepared for such and attack but must do our best until our armored reinforcements arrive”||Maj. McCowen"
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=30
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=3)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=6)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak36ATGunConstruction'
}
