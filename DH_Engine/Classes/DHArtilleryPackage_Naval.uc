//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Naval gunfire from ships offshore. No nation has it by default, so only maps
// that list it get it. It fires only its own missions at its own ships, never
// the doctrine's other missions or larger scales, and its flat trajectory
// spreads shells mostly along the line of fire.
//==============================================================================

class DHArtilleryPackage_Naval extends DHArtilleryPackage
    abstract;

defaultproperties
{
    SymbolWeapon=WEAPON_Gun
    SymbolWeight=WEIGHT_Medium
    BatteryText="1 Ship"
    BatteriesText="{0} Ships"
    bUsesDoctrine=false
    bHasSheaf=false
    Missions(0)=Class'DHArtilleryMission_Concentration'
    Missions(1)=Class'DHArtilleryMission_SmokeScreen'
}
