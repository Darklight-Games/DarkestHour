//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Basovka_Push.
//==============================================================================

class DHMapData_Basovka_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Basovka, L'vov, 2 July 1941.
    Year=1941
    Month=7
    AxisUnitName="68.Infanterie Division of 17 Army"
    AlliesUnitName="97th Rifle Division of 6 Rifle Corps"
    AxisUnitDescription="A purely infantry unit, made up of experienced troops who have already fought through Poland and France.||Objectives:||The first part of the fight is for the Anti-Tank Gun Position at the front of the trenches. With this taken, the fighting can then move through the trenches, pushing the Soviets back and taking the Command Bunker at the back of the position. After taking these Objectives, move on to take the final Objective: the partly-demolished Basovka Station building. You will have artillery support on call."
    AlliesUnitDescription="The corps was part of the Kiev Special Military District. The division is made up of well-trained troops, but they have seen little combat so far.||Objectives:||Move quickly into position to hold the forward trenches and the Anti-Tank Gun Position Objective from the initial German attack. If they take this Objective you must either retake it, or hold on to the second Objective: the Command Bunker. Again, if this falls, ensure that it is retaken, or that the final Objective of Basovka Station is held. Remember that you have artillery on call and use it to halt German attacks."
    AxisReinforcementInterval=18
    AlliesReinforcementInterval=18
    RoundDuration=15
    TempFahrenheit=68
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_Limit,Value=4)
    RoleSettings(1)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Assault)
    RoleSettings(2)=(Role=Class'DH_RKKA_StandardFireteamLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SemiAuto)
    RoleSettings(3)=(Role=Class'DH_RKKA_StandardGunner',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleSettings(4)=(Role=Class'DH_RKKA_StandardSniper',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Sniper)
    RoleSettings(5)=(Role=Class'DH_RKKA_StandardSquadLeader',Setting=ROLE_Limit,Value=1)
    RoleSettings(6)=(Role=Class'DH_RKKA_StandardSquadLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleSettings(7)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=4)
    RoleSettings(8)=(Role=Class'DH_WHAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Assault)
    RoleSettings(9)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SemiAuto)
    RoleSettings(10)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(11)=(Role=Class'DH_WHGunner',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleSettings(12)=(Role=Class'DH_WHSniper',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Sniper)
    RoleSettings(13)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=1)
    RoleSettings(14)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(0)=(Role=Class'DH_RKKA_StandardAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPD40Weapon',Amount=6,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_StandardAssault',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon',Amount=2)
    RoleItems(2)=(Role=Class'DH_RKKA_StandardFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Amount=6,Attachment=Class'SVT40AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_StandardFireteamLeader',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon',Amount=2)
    RoleItems(4)=(Role=Class'DH_RKKA_StandardFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(5)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_DP27Weapon',Amount=1)
    RoleItems(6)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon',Amount=1)
    RoleItems(7)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon',Amount=1)
    RoleItems(8)=(Role=Class'DH_RKKA_StandardRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Amount=15,Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(9)=(Role=Class'DH_RKKA_StandardRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Amount=15,Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(10)=(Role=Class'DH_RKKA_StandardRifleman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon',Amount=2)
    RoleItems(11)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130ScopedPEWeapon',Amount=15,Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(12)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Amount=6,Attachment=Class'SVT40AmmoPouch')
    RoleItems(13)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon',Amount=1)
    RoleItems(14)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon',Amount=1)
    RoleItems(15)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Amount=4,Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(16)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Amount=6,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(17)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon',Amount=1)
    RoleItems(18)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleItems(19)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(20)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_RDG1SmokeGrenadeWeapon',Amount=2)
    RoleItems(21)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Amount=6,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(22)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41Weapon',Amount=6,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(23)=(Role=Class'DH_WHAssault',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=1)
    RoleItems(24)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Amount=9,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(25)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(26)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(27)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=1,Item=Class'DH_MG34Weapon',Amount=6)
    RoleItems(28)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon',Amount=1)
    RoleItems(29)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon',Amount=1)
    RoleItems(30)=(Role=Class'DH_WHGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=1)
    RoleItems(31)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon',Amount=18,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(32)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Amount=18,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(33)=(Role=Class'DH_WHRifleman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(34)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedWeapon',Amount=18,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(35)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(36)=(Role=Class'DH_WHSniper',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon',Amount=1)
    RoleItems(37)=(Role=Class'DH_WHSniper',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon',Amount=1)
    RoleItems(38)=(Role=Class'DH_WHSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=1)
    RoleItems(39)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Amount=6,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(40)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(41)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(42)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon',Amount=1)
    RoleItems(43)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon',Amount=1)
    RoleItems(44)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(45)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon',Amount=2)
    RoleItems(46)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=2,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_WHAssault',Item="")
}
