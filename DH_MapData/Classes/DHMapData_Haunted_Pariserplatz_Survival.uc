//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Pariserplatz_Survival.
//==============================================================================

class DHMapData_Haunted_Pariserplatz_Survival extends DHMapData;

defaultproperties
{
    AlliedNation=NATION_USSR
    AxisUnitName="Army of the dead"
    AlliesUnitName="Survivors "
    AxisUnitDescription="1. Zombies have 300 health (headshot is insta death). 2. Zombies have more stamina. 3. Zombies can't block cap, so you have to kill the survivors to stop them from capping. 4. Zombies are melee only, no weapon pick ups.  "
    AlliesUnitDescription="October 31st, 1945... Long after the Allied Victory over WW2, a new threat has risen from the ground. As a last ditch effort, the Ahnenerbe made a pact with the old relics found by Nazi excavations all over the world, as a way for counter-measuring the allied victory over europe. Soon, Occupational Forces found out the true meaning of Hitler will live for a 1000 years. Soon, all Hell broke loose. Communications are lost all over German territory. It is up to you and a handfull of survivors to stop Hitler's 1000 year old Reich and survive just one more time. It is expected that none of you will survive... To escape Berlin we need to turn on the power and find a radio. We don't know what to expect so keep you eyes open!"
    AxisReinforcementInterval=16
    AlliesReinforcementInterval=6
    RoundDuration=17
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=70.0
    TempFahrenheit=122
    Season=SEASON_Autumn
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
    RoleSettings(12)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=1)
    RoleSettings(13)=(Role=Class'DH_ZLeader',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(14)=(Role=Class'DH_ZLeader',Setting=ROLE_LimitOver44,Value=1)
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
    RoleItems(10)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M34GrenadeAmmo')
    RoleItems(11)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_20rndWeapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(12)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(13)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M712Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(14)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DHShovelItem_Russian')
    RoleItems(15)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleItems(16)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(17)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(18)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(19)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(20)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PanzerFaustWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Secondary,Index=0,Item=Class'DHShovelItem_Russian')
    RoleItems(22)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(23)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Amount=1,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(24)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(25)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(26)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')
    RoleItems(27)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Secondary,Index=1,Item=Class'DH_C96Weapon')
    RoleItems(28)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895BramitAmmo')
    RoleItems(29)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(30)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_Vz24ScopedWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(31)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(32)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_EnfieldNo4ScopedWeapon')
    RoleItems(33)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(34)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(35)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=2,Item=None)
    RoleItems(36)=(Role=Class'DH_ZLeader',Slot=SLOT_Primary,Index=0,Item=Class'DHTrenchMaceItem')
    RoleItems(37)=(Role=Class'DH_ZLeader',Slot=SLOT_Primary,Index=1,Item=Class'DHTrenchMaceItem_Bone')
    RoleItems(38)=(Role=Class'DH_ZLeader',Slot=SLOT_Primary,Index=2,Item=Class'DHTrenchMaceItem_Grenade')
    RoleItems(39)=(Role=Class'DH_ZLeader',Slot=SLOT_Secondary,Index=0,Item=None)
}
