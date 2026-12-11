//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Donner_Stalemate.
//==============================================================================

class DHMapData_Donner_Stalemate extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    GameTypeClass=Class'DHGameType_Stalemate'
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    RoundDuration=15
    BaseMunitionPercentages(0)=0.0
    BaseMunitionPercentages(1)=0.0
    bIsDangerZoneInitiallyEnabled=false

    // DH_USRifleman29th: Rifleman
    RoleItems(0)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=0,Item=Class'DH_SpringfieldA1Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WHRifleman: Rifleman
    RoleItems(10)=(Role=Class'DH_WHRifleman',Slot=SLOT_Grenade,Index=0,Item=None)
}
