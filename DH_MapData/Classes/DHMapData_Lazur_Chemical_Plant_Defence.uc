//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lazur_Chemical_Plant_Defence.
//==============================================================================

class DHMapData_Lazur_Chemical_Plant_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    AlliedNation=NATION_USSR
    // Date (medium confidence): Level description: Autumn 1942, Stalingrad.
    Year=1942
    Month=10
    AxisUnitName="44th and 71st Infantry Divisions of the 51st Army Corps"
    AlliesUnitName="39th Guards Rifle Division of the 62nd Army"
    AxisUnitDescription="The key to Stalingrad is in your hands. Hold your ground, push the Bolshevik hordes back to Asia, prove to be worthy of our Great Fuhrer's command!||Gott mit uns! Sieg Heil!"
    AlliesUnitDescription="Secure the strategic area of 'Lazur' chemical factory. Crush the German-fascist invaders and make comrade Stalin proud of his Guards!||Uraa! Za Rodiny! Za Stalina!"
    AxisReinforcementInterval=13
    AlliesReinforcementInterval=10
    RoundDuration=0
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=120
    Season=SEASON_Autumn
    SetupPhaseDuration=90
    PhaseEndReinforcements=(AxisReinforcements=21,AlliesReinforcements=19)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_Limit,Value=4)
    RoleSettings(1)=(Role=Class'DH_RKKA_StandardAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleSettings(2)=(Role=Class'DH_RKKA_StandardGunner',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleSettings(3)=(Role=Class'DH_RKKA_StandardGunner',Instance=1,Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleSettings(4)=(Role=Class'DH_RKKA_StandardRifleman',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_RKKA_StandardSniper',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_RKKA_StandardSniper',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Sniper)
    RoleSettings(7)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=5)
    RoleSettings(8)=(Role=Class'DH_WHAssault',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleSettings(9)=(Role=Class'DH_WHGunner',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_LMG)
    RoleSettings(10)=(Role=Class'DH_WHMarksmanC',Setting=ROLE_Limit,Value=1)
    RoleSettings(11)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_RKKA_StandardEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon')
    RoleItems(2)=(Role=Class'DH_RKKA_StandardGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(3)=(Role=Class'DH_RKKA_StandardGunner',Instance=1,Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(4)=(Role=Class'DH_RKKA_StandardRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(5)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130ScopedWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(6)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130ScopedPEWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(7)=(Role=Class'DH_RKKA_StandardSniper',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(8)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(10)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(11)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=2,Item=Class'DH_ZB30Weapon')
    RoleItems(12)=(Role=Class'DH_WHMarksmanC',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
    RoleItems(13)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(14)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(15)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
}
