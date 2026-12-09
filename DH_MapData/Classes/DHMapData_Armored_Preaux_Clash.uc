//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Preaux_Clash.
//==============================================================================

class DHMapData_Armored_Preaux_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    // Date (low confidence): Winter US map; no other evidence.
    Year=1944
    Month=12
    AlliesUnitName="USA"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=12
    RoundDuration=60
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=0
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=8)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=4)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=5)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=6)
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_M116GunConstruction'
}
