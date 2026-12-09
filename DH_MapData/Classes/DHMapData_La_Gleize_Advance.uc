//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Gleize_Advance.
//==============================================================================

class DHMapData_La_Gleize_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates 18 December 1944.
    Year=1944
    Month=12
    AxisUnitName="Kamfgruppe “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="30th ID, 119th regiment, 3rd batallion, Major Mc Cown"
    AxisUnitDescription="December 18th, 1944.  After we succesfully took the nearby town of Stavelot this morning, we intended to cross the bridges at Trois ponts, but the Americans blew them up as we arrived.  Now we are forced to take La Gleize in order to continue our march toward the Meuse.  The enemy is reported to be low on equipment.  You're expected to take this village without delay.  Fürs Vaterland!  "
    AlliesUnitDescription="December 18th, 1944.  This afternoon our radio reported that the Germans took Stavelot and our forces were repulsed from Trois Ponts.  We expect them to head your way now.  We've setup a defence on the East side of the village.  Armor reinforcements are in route from Stoumont.  Be prepared to deal with enemy armor until then.  Hold the village at all costs!"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.49
    TempFahrenheit=26
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_M116GunConstruction'
}
