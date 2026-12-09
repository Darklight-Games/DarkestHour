//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Arad_Clash.
//==============================================================================

class DHMapData_Armored_Arad_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Arad, Romanian-Hungarian border, 19 September 1944.
    Year=1944
    Month=9
    AxisUnitDescription="This is another experienced German unit, hastily moved to try and help pre-empt the inevitable Allied offensive. With Allied armour spotted to the north, the Germans turn back to engage.||Objectives:||First, ensure that your own objectives of the south village and field are secure from the Allies, then move on to take the north village and fields. The villages themselves are close quarters, but the flanks are fields.  There is also a supply point at the start. You have artillery available - use it and your smoke to best effect ...."
    AlliesUnitDescription="There are two objectives to take and two to hold. You start with control of the north village and fields and need to hold on to these, while taking the south village and fields from the Germans. You have artillery on call and also a supply point at the start. Use your smoke and artillery wisely ...."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=15
    RoundDuration=35
}
