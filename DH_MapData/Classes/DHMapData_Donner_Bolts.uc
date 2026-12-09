//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Donner_Bolts.
//==============================================================================

class DHMapData_Donner_Bolts extends DHMapData;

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

    // DH_BritishRifleman: Rifleman
    RoleItems(0)=(Role=Class'DH_BritishRifleman',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_LWP_StandardRiflemanLate: Rifleman
    RoleItems(10)=(Role=Class'DH_LWP_StandardRiflemanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon')
    RoleItems(11)=(Role=Class'DH_LWP_StandardRiflemanLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon')
    RoleItems(12)=(Role=Class'DH_LWP_StandardRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M38Weapon')
    RoleItems(13)=(Role=Class'DH_LWP_StandardRiflemanLate',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_RKKA_StandardRiflemanLate: Rifleman
    RoleItems(20)=(Role=Class'DH_RKKA_StandardRiflemanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon')
    RoleItems(21)=(Role=Class'DH_RKKA_StandardRiflemanLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon')
    RoleItems(22)=(Role=Class'DH_RKKA_StandardRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')
    RoleItems(23)=(Role=Class'DH_RKKA_StandardRiflemanLate',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_USRifleman29th: Rifleman
    RoleItems(30)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=0,Item=Class'DH_SpringfieldA1Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(31)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WHRifleman: Rifleman
    RoleItems(40)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_VK98Weapon')
    RoleItems(41)=(Role=Class'DH_WHRifleman',Slot=SLOT_Grenade,Index=0,Item=None)
}
