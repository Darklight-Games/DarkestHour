//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Fruhlingserwachen_Clash.
//==============================================================================

class DHMapData_Armored_Fruhlingserwachen_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    AlliedNation=NATION_USSR
    // Date (high confidence): Operation Spring Awakening; description dates March 1945.
    Year=1945
    Month=3
    AxisUnitName="HG.-Süd ; 6..Panzerarmee; s.SS Abt.501"
    AlliesUnitName="3rd Ukrainian Front; 6th Guards Tank Army"
    AxisUnitDescription="The 6th Panzer Army, under the command of SS-Oberstgruppenführer Josef 'Sepp' Dietrich, was supposed to lead the main strike against the 3rd Ukrainian Front, southeast of the Balaton-Velence Sea line, under the command of Marshal Fyodor Tolbuchin and, if necessary, push it back across the Danube. This army was reinforced by further divisions of Army Group South (44th and 356th Infantry Division, 23rd Panzer Division, 3rd and 4th Cavalry Division)."
    AlliesUnitDescription="The Soviet High Command (STAVKA) ordered the preparations for the offensive of the 2nd and 3rd Ukrainian Fronts against Bratislava (Pressburg) and Vienna on February 17, 1945. Three days later, information about the planned German attack was available and the 3rd Ukrainian Front was ordered to prepare for the defense. This completely eliminated the moment of surprise, as the Red Army was able to set up three lines of defense with several intermediate positions at the priority sections by March 3. In addition to the four war bridges, a cable car and an oil pipeline were run across the Danube in order to secure supplies during the defense and at the same time to provide the reserves for their own major offensive, which was planned for March 15."
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    RoundDuration=75
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=35
    Season=SEASON_Spring
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=3,MaxActive=3)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
}
