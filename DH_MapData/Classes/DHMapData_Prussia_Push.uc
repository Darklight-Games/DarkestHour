//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Prussia_Push.
//==============================================================================

class DHMapData_Prussia_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (medium confidence): Confirmed by lead leveler as late 1944 to early 1945; January 1945 (East Prussian Offensive) is assumed.
    Year=1945
    Month=1
    AxisUnitName="17.SS-Panzergrenadier-Division “Götz von Berlichingen” "
    AlliesUnitName="3rd Infantry Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=5
    RoundDuration=6
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=0
    Weather=WEATHER_Rainy
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleSettings(2)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=1)
    RoleSettings(3)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Setting=ROLE_Limit,Value=1)
    RoleSettings(4)=(Role=Class'DH_WSSMarksman_Autumn',Setting=ROLE_Limit,Value=1)
    RoleSettings(5)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon')
    RoleItems(2)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')
    RoleItems(3)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(4)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(5)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(6)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(7)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(8)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=2,Item=Class'DH_M712Weapon')
    RoleItems(11)=(Role=Class'DH_WSSAssault',Slot=SLOT_Secondary,Index=0,Item=None,Amount=1)
    RoleItems(12)=(Role=Class'DH_WSSAssault',Slot=SLOT_Secondary,Index=1,Item=None,Amount=1)
    RoleItems(13)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(14)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(15)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon')
    RoleItems(16)=(Role=Class'DH_WSSGunner',Slot=SLOT_Secondary,Index=0,Item=None,Amount=1)
    RoleItems(17)=(Role=Class'DH_WSSRifleman',Slot=SLOT_Secondary,Index=1,Item=None,Amount=1)
    RoleItems(18)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Amount=6)
    RoleItems(19)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(20)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(21)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Secondary,Index=0,Item=None,Amount=1)
}
