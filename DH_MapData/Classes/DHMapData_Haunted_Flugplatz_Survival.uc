//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Flugplatz_Survival.
//==============================================================================

class DHMapData_Haunted_Flugplatz_Survival extends DHMapData;

defaultproperties
{
    AlliedNation=NATION_Canada
    AxisUnitName="Army of the dead"
    AlliesUnitName="Survivors"
    AxisUnitDescription="1. Zombies have 300 health (headshot is insta death). 2. Zombies have more stamina. 3. Zombies can't block cap, so you have to kill the survivors to stop them from capping. 4. Zombies are melee only, no weapon pick ups. "
    AlliesUnitDescription="After escaping Berlin you and your fellow survivors have found an airfield. Your job is to find a plane to get out!"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=6
    RoundDuration=22
    AlliesToAxisRatio=0.415
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    AttritionRateCurve=(Points=((InVal=0.0,OutVal=0.0)))
    DangerZoneNeutral=77
    TempFahrenheit=122
    Season=SEASON_Autumn
    SetupPhaseDuration=30
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
    RoleSettings(0)=(Role=Class'DH_BritishRiflemanRMCommando',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_BritishRiflemanRMCommando',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(2)=(Role=Class'DH_BritishRiflemanRMCommando',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(3)=(Role=Class'DH_BritishRiflemanRMCommando',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Assault)
    RoleSettings(4)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(6)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(7)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleSettings(8)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=1)
    RoleSettings(9)=(Role=Class'DH_SovietMadManHalloween',Setting=ROLE_Limit,Value=2)
    RoleSettings(10)=(Role=Class'DH_USRifleman29th',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(11)=(Role=Class'DH_USRifleman29th',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SemiAuto)
    RoleSettings(12)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=255)
    RoleSettings(13)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleSettings(14)=(Role=Class'DH_ZLeader',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(15)=(Role=Class'DH_ZLeader',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(0)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Primary,Index=0,Item=Class'DH_Winchester1897Weapon')
    RoleItems(1)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Primary,Index=1,Item=Class'DH_PIATWeapon')
    RoleItems(2)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(3)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895Weapon')
    RoleItems(4)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(5)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(6)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1T17CarbineWeapon')
    RoleItems(7)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44ScopedWeapon')
    RoleItems(8)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon')
    RoleItems(9)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Secondary,Index=0,Item=Class'DH_EnfieldNo2Weapon')
    RoleItems(10)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Secondary,Index=1,Item=Class'DHShovelItem_US')
    RoleItems(11)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M34GrenadeAmmo')
    RoleItems(12)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_20rndWeapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(13)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(14)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M712Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(15)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DHShovelItem_Russian')
    RoleItems(16)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleItems(17)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(18)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(19)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(20)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PanzerFaustWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(22)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Secondary,Index=0,Item=Class'DHShovelItem_Russian')
    RoleItems(23)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(24)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Amount=1,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(25)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(26)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(27)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(28)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(29)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P38Weapon')
    RoleItems(30)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(31)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SpringfieldA1Weapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(32)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(33)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon')
    RoleItems(34)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(35)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(36)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=2,Item=None)
    RoleItems(37)=(Role=Class'DH_ZLeader',Slot=SLOT_Primary,Index=0,Item=Class'DHTrenchMaceItem')
    RoleItems(38)=(Role=Class'DH_ZLeader',Slot=SLOT_Primary,Index=1,Item=Class'DHTrenchMaceItem_Bone')
    RoleItems(39)=(Role=Class'DH_ZLeader',Slot=SLOT_Primary,Index=2,Item=Class'DHTrenchMaceItem_Grenade')
    RoleItems(40)=(Role=Class'DH_ZLeader',Slot=SLOT_Secondary,Index=0,Item=None)
}
