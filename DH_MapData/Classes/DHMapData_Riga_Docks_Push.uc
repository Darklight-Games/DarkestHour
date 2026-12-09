//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Riga_Docks_Push.
//==============================================================================

class DHMapData_Riga_Docks_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: October 10 to 29, 1944.
    Year=1944
    Month=10
    AxisUnitName="329. Infantry Division"
    AlliesUnitName=" 22nd Guards Rifle Corps"
    AxisUnitDescription="During the Soviet occupation of Riga, the last remaining German forces, members of the 329. Infantery Division and parts of the parts of the newly formed XXXVIII. Armygroup “Grasser” need to make their way through to the harbour and secure the docks in order to have an organized retreat."
    AlliesUnitDescription="Shortly after having arrived the Riga harbour district by train, soldiers of the 22nd Guards Rifle Corps need to secure the unprotected docks and prevent a german breakthrough."
    AxisReinforcementInterval=13
    AlliesReinforcementInterval=15
    RoundDuration=11
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=70.0
    TempFahrenheit=78
    Season=SEASON_Autumn
    SetupPhaseDuration=90
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=200,AlliesReinforcements=200)
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleSettings(2)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleSettings(3)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=1)
    RoleSettings(4)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_Limit,Value=1)
    RoleSettings(5)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_Limit,Value=1)
    RoleSettings(6)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(2)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
    RoleItems(3)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon')
    RoleItems(4)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_AVT40Weapon')
    RoleItems(5)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon')
    RoleItems(6)=(Role=Class'DH_RKKA_TanTelogreikaSniperLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130ScopedWeapon')
    RoleItems(7)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(8)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP41RWeapon')
    RoleItems(9)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon')
    RoleItems(10)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(11)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon')
    RoleItems(12)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(13)=(Role=Class'DH_WHRifleman_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon')
    RoleItems(14)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon')
    RoleItems(15)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(16)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT38Weapon')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Item="")
}
