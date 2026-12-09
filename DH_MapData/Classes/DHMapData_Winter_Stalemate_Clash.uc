//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Winter_Stalemate_Clash.
//==============================================================================

class DHMapData_Winter_Stalemate_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Level description: "Winter 1942"; 23rd Panzer fought in the December 1942 Stalingrad relief.
    Year=1942
    Month=12
    AxisUnitName="23rd Panzer Division"
    AlliesUnitName="6th Guards Rifle Division"
    AxisUnitDescription="Our advance has stalled and we've been in a stalemate with the Soviets for weeks now. The waiting is getting worse and worse as we freeze in our foxholes. But today we are pushing across the no man's land to finally throw the Bolsheviks from their trenches."
    AlliesUnitDescription="We have been looking over the same field for weeks now. Today we finally take action and end this stalemate. Drive the Facists from their trenches and throw them out of our land."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=55.0
    BaseMunitionPercentages(1)=55.0
    TempFahrenheit=16
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(2)=Class'DH_Bofors40mmGunConstruction'
    RestrictedConstructions(3)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(4)=Class'DH_Zis2GunConstruction'
}
