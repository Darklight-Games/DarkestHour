//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Zhitomir1941_Push.
//==============================================================================

class DHMapData_Zhitomir1941_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Level description: July 9th 1941.
    Year=1941
    Month=7
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="62. Infanterie-Division, Heeresgruppe Süd"
    AlliesUnitName="12th Army"
    AxisUnitDescription="Part of Army Group South tasked with encircling Kiev after breaking through the Stalin Line. "
    AlliesUnitDescription="Remnants of the defeated army at the Stalin Line."

    // --- Round ---
    RoundDuration=20
    NumObjectiveWin=5
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=15
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=38.0 // Allies.
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=120

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // --- Roles ---
    // DH_RKKA_StandardAssaultEarly: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAssaultEarly',Setting=ROLE_Limit,Value=1)

    // DH_RKKA_StandardRiflemanEarly: Rifleman
    RoleSettings(10)=(Role=Class'DH_RKKA_StandardRiflemanEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_RKKA_StandardRiflemanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_StandardSquadLeaderEarly: Squad Leader
    RoleSettings(20)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Setting=ROLE_Limit,Value=1)
    RoleItems(20)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'SVT40AmmoPouch')

    // DH_WHAssault: Assault Trooper
    RoleSettings(30)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleSettings(40)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=1)
    RoleItems(40)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPD40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(41)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
    RoleItems(42)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP38Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleItems(50)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(51)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_WHMarksmanC: Marksman
    RoleSettings(60)=(Role=Class'DH_WHMarksmanC',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WHMarksmanC',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleItems(70)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon')
}
