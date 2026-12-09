//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Raid_to_Bastogne_Advance.
//==============================================================================

class DHMapData_Armored_Raid_to_Bastogne_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 4th Armored relief of Bastogne.
    Year=1944
    Month=12
    AxisUnitName="Panzer-Lehr-Division & 26.Volksgrenadier-Division"
    AlliesUnitName="4th Armored Division, CCR (37th Tank Battalion & 53d Armored Infantry Battalion)"
    AxisUnitDescription="Halt enemy forces trying to break through to relieve their trapped paratroopers in the town of Bastogne.||Set up blocking positions in front of and inside the villages of Clochimont and Assenois. If we are pushed further back then launch counter attacks from the nearby chateaux - and at all costs hold the high ground where the road crosses a ridge. The enemy must not break through here!||They have mechanised forces with infantry and artillery support. But our panzers and tactics are superior and we hold strong defensive positions. We will prevail!"
    AlliesUnitDescription="Break though to relieve the besieged US forces holding out in the town of Bastogne!||You must fight your way through the enemy held villages of Clochimont and Assenois, then clear them from a nearby chateaux and secure the high ground where the road crosses a ridge.||The enemy have strong panzer forces with supporting infantry, but we outnumber them and have powerful artillery support. However, time is another enemy - you must not get held up here!"
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=12
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=100.0
    DangerZoneNeutral=255
    TempFahrenheit=32
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=10)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=10)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=4)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=5)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=6)
}
