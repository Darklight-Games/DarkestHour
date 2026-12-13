//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Grey_Ghosts_Of_War_Stalemate.
//==============================================================================

class DHMapData_Grey_Ghosts_Of_War_Stalemate extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_ExtraSmall
    GameTypeClass=Class'DHGameType_Stalemate'
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName=""
    AlliesUnitName=""
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    NumObjectiveWin=7
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    BaseMunitionPercentages(0)=0.0 // Axis.
    BaseMunitionPercentages(1)=0.0 // Allies.

    // --- Environment ---
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // --- Roles ---
    // DH_RKKA_GreatcoatRiflemanLate_Winter: Rifleman
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate_Winter',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WHRifleman_Greatcoat_Winter: Rifleman
    RoleItems(10)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_G98Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Grenade,Index=0,Item=None)
}
