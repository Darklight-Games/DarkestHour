//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lazur_Chemical_Plant_Defence.
//==============================================================================

class DHMapData_Lazur_Chemical_Plant_Defence extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    // Date (medium confidence): Level description: Autumn 1942, Stalingrad.
    Year=1942
    Month=10
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="44th and 71st Infantry Divisions of the 51st Army Corps"
    AlliesUnitName="39th Guards Rifle Division of the 62nd Army"
    AxisUnitDescription="The key to Stalingrad is in your hands. Hold your ground, push the Bolshevik hordes back to Asia, prove to be worthy of our Great Fuhrer's command!||Gott mit uns! Sieg Heil!"
    AlliesUnitDescription="Secure the strategic area of 'Lazur' chemical factory. Crush the German-fascist invaders and make comrade Stalin proud of his Guards!||Uraa! Za Rodiny! Za Stalina!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=6
    AxisReinforcementInterval=13
    AlliesReinforcementInterval=10
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=120
    Season=SEASON_Autumn

    // --- Setup phase ---
    SetupPhaseDuration=90
    PhaseEndReinforcements=(AxisReinforcements=21,AlliesReinforcements=19)

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // --- Roles ---
    // DH_RKKA_StandardAssault: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_Limit,Value=4)
    RoleSettings(1)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)

    // DH_RKKA_StandardEngineer: Combat Engineer
    RoleItems(10)=(Role=Class'DH_RKKA_StandardEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_StandardGunner: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_StandardGunner',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleItems(20)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon')
    RoleItems(21)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_StandardGunner (instance 1): Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardGunner',Instance=1,Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleItems(30)=(Role=Class'DH_RKKA_StandardGunner',Instance=1,Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_StandardRifleman: Rifleman
    RoleSettings(40)=(Role=Class'DH_RKKA_StandardRifleman',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_RKKA_StandardRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_StandardSniper: Sniper
    RoleSettings(50)=(Role=Class'DH_RKKA_StandardSniper',Setting=ROLE_Limit,Value=2)
    RoleSettings(51)=(Role=Class'DH_RKKA_StandardSniper',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Sniper)
    RoleItems(50)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130ScopedWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(51)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130ScopedPEWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(52)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WHAssault: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=5)
    RoleSettings(61)=(Role=Class'DH_WHAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)

    // DH_WHFireteamLeader: Corporal
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_WHGunner',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleItems(80)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(81)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=2,Item=Class'DH_ZB30Weapon')

    // DH_WHMarksmanC: Marksman
    RoleSettings(90)=(Role=Class'DH_WHMarksmanC',Setting=ROLE_Limit,Value=1)
    RoleItems(90)=(Role=Class'DH_WHMarksmanC',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')

    // DH_WHRifleman: Rifleman
    RoleSettings(100)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleItems(110)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
}
