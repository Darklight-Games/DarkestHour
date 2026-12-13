//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Basovka_Push.
//==============================================================================

class DHMapData_Basovka_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): RO Hist and Tac Guide: Basovka, L'vov, 2 July 1941.
    Year=1941
    Month=7
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="68.Infanterie Division of 17 Army"
    AlliesUnitName="97th Rifle Division of 6 Rifle Corps"
    AxisUnitDescription="A purely infantry unit, made up of experienced troops who have already fought through Poland and France.||Objectives:||The first part of the fight is for the Anti-Tank Gun Position at the front of the trenches. With this taken, the fighting can then move through the trenches, pushing the Soviets back and taking the Command Bunker at the back of the position. After taking these Objectives, move on to take the final Objective: the partly-demolished Basovka Station building. You will have artillery support on call."
    AlliesUnitDescription="The corps was part of the Kiev Special Military District. The division is made up of well-trained troops, but they have seen little combat so far.||Objectives:||Move quickly into position to hold the forward trenches and the Anti-Tank Gun Position Objective from the initial German attack. If they take this Objective you must either retake it, or hold on to the second Objective: the Command Bunker. Again, if this falls, ensure that it is retaken, or that the final Objective of Basovka Station is held. Remember that you have artillery on call and use it to halt German attacks."

    // --- Round ---
    RoundDuration=15
    NumObjectiveWin=3
    AxisReinforcementInterval=18
    AlliesReinforcementInterval=18

    // --- Environment ---
    TempFahrenheit=68

    // --- Roles ---
    // DH_RKKA_StandardAssault: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_Limit,Value=4)
    RoleSettings(1)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Assault)

    // DH_RKKA_StandardFireteamLeader: Fireteam Leader
    RoleSettings(10)=(Role=Class'DH_RKKA_StandardFireteamLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SemiAuto)
    RoleItems(10)=(Role=Class'DH_RKKA_StandardFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_RKKA_StandardGunner: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_StandardGunner',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleItems(20)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(21)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')

    // DH_RKKA_StandardRifleman: Rifleman
    RoleItems(30)=(Role=Class'DH_RKKA_StandardRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_StandardSniper: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_StandardSniper',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Sniper)
    RoleItems(40)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(41)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')

    // DH_RKKA_StandardSquadLeader: Squad Leader
    RoleSettings(50)=(Role=Class'DH_RKKA_StandardSquadLeader',Setting=ROLE_Limit,Value=1)
    RoleSettings(51)=(Role=Class'DH_RKKA_StandardSquadLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(50)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(51)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleItems(52)=(Role=Class'DH_RKKA_StandardSquadLeader',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WHAssault: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=4)
    RoleSettings(61)=(Role=Class'DH_WHAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Assault)
    RoleItems(60)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(60)=(Role=Class'DH_WHAssault',Item="")

    // DH_WHFireteamLeader: Corporal
    RoleSettings(70)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SemiAuto)
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(81)=(Role=Class'DH_WHGunner',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleItems(80)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(81)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')
    RoleItems(82)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')
    RoleItems(83)=(Role=Class'DH_WHGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHSniper: Sniper
    RoleSettings(90)=(Role=Class'DH_WHSniper',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Sniper)
    RoleItems(90)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(91)=(Role=Class'DH_WHSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHSquadLeader: Sergeant
    RoleSettings(100)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=1)
    RoleSettings(101)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(100)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(102)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(103)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Grenade,Index=2,Item=None)
}
