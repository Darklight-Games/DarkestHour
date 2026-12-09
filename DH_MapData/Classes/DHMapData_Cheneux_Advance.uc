//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Cheneux_Advance.
//==============================================================================

class DHMapData_Cheneux_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates December 20.
    Year=1944
    Month=12
    AxisUnitName="SS-Panzergrenadier-Regiment 2, 1. SS-Panzerdivision LSSAH and Luftwaffe leichte Flak-Sturm-Abteilung 84"
    AlliesUnitName="1st Battalion, 504th PIR, 82nd Airborne Division"
    AxisUnitDescription="December 20-21, 1944. While the bulk of KG Peiper is fighting in Stoumont, our regiment has been tasked with holding our only Bridgehead across the Amblève river. Maintaining control of Cheneux and its bridge is vital if we're to resume our advance once supply lines are restored, and no doubt the Americans will attempt to take it from us. We've received a Flak Battalion and some mixed armor as support."
    AlliesUnitDescription="December 20-21, 1944. The Germans currently hold a vital crossing over the Amblève river at the town of Cheneux. Our objective is to seize the town and eliminate this dangerous bridgehead. The bulk of German forces are currently fighting for Stoumont, but reconnaissance shows the town is still heavily defended by SS-Panzergrenadiers and Luftwaffe Flak troops. "
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=18
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
}
