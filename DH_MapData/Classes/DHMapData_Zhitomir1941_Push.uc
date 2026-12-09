//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Zhitomir1941_Push.
//==============================================================================

class DHMapData_Zhitomir1941_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: July 9th 1941.
    Year=1941
    Month=7
    AxisUnitName="62. Infanterie-Division, Heeresgruppe Süd"
    AlliesUnitName="12th Army"
    AxisUnitDescription="Part of Army Group South tasked with encircling Kiev after breaking through the Stalin Line. "
    AlliesUnitDescription="Remnants of the defeated army at the Stalin Line."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=15
    RoundDuration=20
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=38.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=120
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAssaultEarly',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_RKKA_StandardRiflemanEarly',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Setting=ROLE_Limit,Value=1)
    RoleSettings(3)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=1)
    RoleSettings(5)=(Role=Class'DH_WHMarksmanC',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_RKKA_StandardRiflemanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'SVT40AmmoPouch')
    RoleItems(3)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(4)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPD40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(5)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
    RoleItems(6)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP38Weapon')
    RoleItems(7)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(8)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(9)=(Role=Class'DH_WHMarksmanC',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WHRifleman',Slot=SLOT_Grenade,Index=1,Item=None,Amount=1)
    RoleItems(11)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon')
}
