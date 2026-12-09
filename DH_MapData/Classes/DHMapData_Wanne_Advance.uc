//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Wanne_Advance.
//==============================================================================

class DHMapData_Wanne_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates 16 December 1944.
    Year=1944
    Month=12
    AxisUnitName="1. SS-Panzer-Division “Leibstandarte SS Adolf Hitler”"
    AlliesUnitName="505th Infantry Regiment"
    AxisUnitDescription="1. SS-Panzer-Division “Leibstandarte SS Adolf Hitler” (LSSAH) began as Adolf Hitler's personal bodyguard. It eventually grew into an elite division-sized unit during World War II and became part of the Waffen-SS. It participated in many different battles during the war."
    AlliesUnitDescription="German panzers and infantry crashed through the American lines on 16 December 1944, beginning their Ardennes offensive, and catching the Allies by surprise.  Elements of the 82d Airborne, including the 505th PIR, were rushed forward from bases in France to Belgium despite their lack of ammunition, suitable antitank weapons, and cold weather equipment and clothing.  Regardless of these supply shortcomings, the 505th continued to epitomize the airborne spirit; engaged in a life-or-death struggle with the 1st SS Panzer Division, elements of the 505th badly mangled the attacking Germans and held their advance on the vital river crossing at Trois Ponts."
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.49
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=70.0
    TempFahrenheit=25
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2)
}
