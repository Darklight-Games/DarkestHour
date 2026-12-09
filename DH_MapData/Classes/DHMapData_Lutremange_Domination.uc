//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lutremange_Domination.
//==============================================================================

class DHMapData_Lutremange_Domination extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Domination'
    // Date (high confidence): Level description: December 1944 (fictional engagement).
    Year=1944
    Month=12
    AxisUnitName="1st SS Panzer"
    AlliesUnitName="4th AD, 35th ID"
    AxisUnitDescription="1st SS Panzer approach the area from the Northeast. Blitz the Northeast Village and setup a small defense. Utilize the additional armor you are granted for controlling objectives. Make use of the heavier armor and mortars. The deployment area can be serviced to quickly get to areas you control. The enemy will be constantly moving so ambushing and counter-attacking tactics should prevail."
    AlliesUnitDescription="4th AD and 35th ID approach the area from the South. Quickly take and keep control of the Southwest Village. Defense of the areas you control are just as important as taking the areas. Additional armor is obtained for controlling objectives. Take advantage of the deployment area to quickly get to areas you control. You have an abundance of artillery so make use of it."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=40
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    DangerZoneNeutral=255
    TempFahrenheit=12
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=4)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
}
