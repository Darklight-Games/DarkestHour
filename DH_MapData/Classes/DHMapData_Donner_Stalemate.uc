//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Donner_Stalemate.
//==============================================================================

class DHMapData_Donner_Stalemate extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_ExtraSmall
    GameTypeClass=Class'DHGameType_Stalemate'

    // --- Briefing ---
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=15
    NumObjectiveWin=1690
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    BaseMunitionPercentages(0)=0.0 // Axis.
    BaseMunitionPercentages(1)=0.0 // Allies.
    bIsDangerZoneInitiallyEnabled=false

    // --- Roles ---
    // DH_USRifleman29th: Rifleman
    RoleItems(0)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=0,Item=Class'DH_SpringfieldA1Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WHRifleman: Rifleman
    RoleItems(10)=(Role=Class'DH_WHRifleman',Slot=SLOT_Grenade,Index=0,Item=None)
}
