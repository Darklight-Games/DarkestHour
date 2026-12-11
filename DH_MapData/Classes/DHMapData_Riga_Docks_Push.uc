//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Riga_Docks_Push.
//==============================================================================

class DHMapData_Riga_Docks_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_ExtraSmall
    // Date (high confidence): Level description: October 10 to 29, 1944.
    Year=1944
    Month=10
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="329. Infantry Division"
    AlliesUnitName=" 22nd Guards Rifle Corps"
    AxisUnitDescription="During the Soviet occupation of Riga, the last remaining German forces, members of the 329. Infantery Division and parts of the parts of the newly formed XXXVIII. Armygroup “Grasser” need to make their way through to the harbour and secure the docks in order to have an organized retreat."
    AlliesUnitDescription="Shortly after having arrived the Riga harbour district by train, soldiers of the 22nd Guards Rifle Corps need to secure the unprotected docks and prevent a german breakthrough."

    // --- Round ---
    RoundDuration=11
    AxisReinforcementInterval=13
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=70.0 // Allies.

    // --- Environment ---
    TempFahrenheit=78
    Season=SEASON_Autumn

    // --- Setup phase ---
    SetupPhaseDuration=90
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=200,AlliesReinforcements=200)

    // --- Roles ---
    // DH_RKKA_GreatcoatAssaultLate: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Setting=ROLE_Limit,Value=1)

    // DH_RKKA_GreatcoatRiflemanLate: Rifleman
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_RKKA_GreatcoatSquadLeaderLate: Squad Leader
    RoleSettings(20)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleItems(20)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(21)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
    RoleItems(22)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon')
    RoleGivenItems(20)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Item="")

    // DH_RKKA_TanTelogreikaFireteamLeaderLate: Fireteam Leader
    RoleSettings(30)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleItems(30)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_AVT40Weapon')
    RoleItems(31)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon')

    // DH_RKKA_TanTelogreikaSniperLate: Sniper
    RoleItems(40)=(Role=Class'DH_RKKA_TanTelogreikaSniperLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130ScopedWeapon')

    // DH_WHAssault_Autumn: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(50)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(51)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP41RWeapon')

    // DH_WHFireteamLeader_Autumn: Corporal
    RoleSettings(60)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon')
    RoleItems(61)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(62)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon')
    RoleItems(63)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner_Autumn: Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_Limit,Value=1)

    // DH_WHRifleman_Greatcoat: Rifleman
    RoleItems(80)=(Role=Class'DH_WHRifleman_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon')

    // DH_WHSquadLeader_Autumn: Sergeant
    RoleSettings(90)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(90)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon')
    RoleItems(91)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(92)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT38Weapon')
}
