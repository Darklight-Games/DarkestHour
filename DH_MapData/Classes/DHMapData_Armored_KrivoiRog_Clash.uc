//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_KrivoiRog_Clash.
//==============================================================================

class DHMapData_Armored_KrivoiRog_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Krivoi Rog, 26th October 1943.
    Year=1943
    Month=10
    AxisUnitName="11th Panzer Division"
    AlliesUnitName="18 Tank Corps "
    AxisUnitDescription="“11 Panzer Division had already taken a battering over the previous months, before being grabbed from reserve and thrown in against the power of 5 Guards Tank Army. With a few Tigers in support, the remnants of the Division’s armour had to stem the tide. The few Tigers will be vital to your attack as they can out-range and out-shoot the oncoming Russians. ||Objectives:| |The task is simple – grab hold of the ground, prevent the Bolsheviks taking it back from you and move forward to clear the whole area!”"
    AlliesUnitDescription="“18 Tank Corps had fought the SS to a standstill at Kursk and was a truly battle-hardened unit. Equipped primarily with the old T-34/76, its light tanks long destroyed, it was now supported by the heavy KVs of 36 Guards Heavy Tank Regiment and some SU-76s.||Objectives:||Clear the area of German armour, taking the ground on both sides of the central ridge-line. Do not attempt to face any of the German heavy Tigers directly, but look to pin them down and flank them. Remember that their weakness is their lack of speed!”"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=60
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=45
    Season=SEASON_Autumn
}
