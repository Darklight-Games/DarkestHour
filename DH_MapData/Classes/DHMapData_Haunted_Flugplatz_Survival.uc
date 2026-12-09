//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Flugplatz_Survival.
//==============================================================================

class DHMapData_Haunted_Flugplatz_Survival extends DHMapData;

defaultproperties
{
    // --- Map ---
    AlliedNation=NATION_Canada

    // --- Briefing ---
    AxisUnitName="Army of the dead"
    AlliesUnitName="Survivors"
    AxisUnitDescription="1. Zombies have 300 health (headshot is insta death). 2. Zombies have more stamina. 3. Zombies can't block cap, so you have to kill the survivors to stop them from capping. 4. Zombies are melee only, no weapon pick ups. "
    AlliesUnitDescription="After escaping Berlin you and your fellow survivors have found an airfield. Your job is to find a plane to get out!"

    // --- Round ---
    RoundDuration=22
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=6
    AlliesToAxisRatio=0.415
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.
    AttritionRateCurve=(Points=((InVal=0.0,OutVal=0.0)))
    DangerZoneNeutral=77

    // --- Environment ---
    TempFahrenheit=122
    Season=SEASON_Autumn

    // --- Setup phase ---
    SetupPhaseDuration=30
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // --- Roles ---
    // DH_BritishLanceCorporalOx_Bucks: Lance Corporal
    RoleItems(0)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Primary,Index=0,Item=Class'DH_Winchester1897Weapon')
    RoleItems(1)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Primary,Index=1,Item=Class'DH_PIATWeapon')
    RoleItems(2)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(3)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895Weapon')
    RoleItems(4)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(5)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_BritishRiflemanRMCommando: Rifleman
    RoleSettings(10)=(Role=Class'DH_BritishRiflemanRMCommando',Setting=ROLE_Limit,Value=1)
    RoleSettings(11)=(Role=Class'DH_BritishRiflemanRMCommando',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(12)=(Role=Class'DH_BritishRiflemanRMCommando',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(13)=(Role=Class'DH_BritishRiflemanRMCommando',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Assault)
    RoleItems(10)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1T17CarbineWeapon')
    RoleItems(11)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44ScopedWeapon')
    RoleItems(12)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon')
    RoleItems(13)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Secondary,Index=0,Item=Class'DH_EnfieldNo2Weapon')
    RoleItems(14)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Secondary,Index=1,Item=Class'DHShovelItem_US')
    RoleItems(15)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M34GrenadeAmmo')

    // DH_LWP_GreatcoatSquadLeader_Winter: Sergeant
    RoleSettings(20)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Setting=ROLE_Limit,Value=3)
    RoleSettings(21)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(22)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(23)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(20)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_20rndWeapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(22)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M712Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(23)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DHShovelItem_Russian')
    RoleItems(24)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleItems(25)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(26)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=1)
    RoleItems(30)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(31)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(32)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PanzerFaustWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(33)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Secondary,Index=0,Item=Class'DHShovelItem_Russian')
    RoleItems(34)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Grenade,Index=0,Item=None)
    RolePawns(30)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicNocoatLatePawn',Weight=1.0)
    RolePawns(31)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicLatePawn',Weight=1.0)
    RolePawns(32)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43PawnA',Weight=1.0)
    RolePawns(33)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43PawnB',Weight=1.0)
    RolePawns(34)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43GreenPawnA',Weight=1.0)
    RolePawns(35)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43GreenPawnB',Weight=1.0)
    RolePawns(36)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43DarkPawnA',Weight=1.0)
    RolePawns(37)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43DarkPawnB',Weight=1.0)

    // DH_SovietMadManHalloween: Mad Man
    RoleSettings(40)=(Role=Class'DH_SovietMadManHalloween',Setting=ROLE_Limit,Value=2)

    // DH_USRifleman29th: Rifleman
    RoleSettings(50)=(Role=Class'DH_USRifleman29th',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(51)=(Role=Class'DH_USRifleman29th',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SemiAuto)
    RoleItems(50)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(51)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(52)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(53)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(54)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P38Weapon')
    RoleItems(55)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Grenade,Index=0,Item=None)
    RolePawns(50)=(Role=Class'DH_USRifleman29th',PawnClass=Class'DH_USTrenchcoatPawn',Weight=1.0)
    RolePawns(51)=(Role=Class'DH_USRifleman29th',PawnClass=Class'DH_USVest29thPawn',Weight=1.0)
    RolePawns(52)=(Role=Class'DH_USRifleman29th',PawnClass=Class'DH_USAB101stPawn',Weight=1.0)
    RolePawns(53)=(Role=Class'DH_USRifleman29th',PawnClass=Class'DH_USTankerPawn',Weight=1.0)

    // DH_WHSquadLeader: Sergeant
    RoleSettings(60)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=255) // Unlimited.
    RoleSettings(61)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(60)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SpringfieldA1Weapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(62)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon')
    RoleItems(63)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(64)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(65)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=2,Item=None)

    // DH_ZLeader: Zombie Leader
    RoleSettings(70)=(Role=Class'DH_ZLeader',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(71)=(Role=Class'DH_ZLeader',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(70)=(Role=Class'DH_ZLeader',Slot=SLOT_Primary,Index=0,Item=Class'DHTrenchMaceItem')
    RoleItems(71)=(Role=Class'DH_ZLeader',Slot=SLOT_Primary,Index=1,Item=Class'DHTrenchMaceItem_Bone')
    RoleItems(72)=(Role=Class'DH_ZLeader',Slot=SLOT_Primary,Index=2,Item=Class'DHTrenchMaceItem_Grenade')
    RoleItems(73)=(Role=Class'DH_ZLeader',Slot=SLOT_Secondary,Index=0,Item=None)
}
