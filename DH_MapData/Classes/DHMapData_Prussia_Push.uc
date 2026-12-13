//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Prussia_Push.
//==============================================================================

class DHMapData_Prussia_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (medium confidence): Confirmed by lead leveler as late 1944 to early 1945; January 1945 (East Prussian Offensive) is assumed.
    Year=1945
    Month=1
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="17.SS-Panzergrenadier-Division “Götz von Berlichingen” "
    AlliesUnitName="3rd Infantry Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=6
    NumObjectiveWin=6
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=5
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=0
    Weather=WEATHER_Rainy

    // --- Roles ---
    // DH_RKKA_AmoebaAutumnSniperLate: Sniper
    RoleItems(0)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon')

    // DH_RKKA_GreatcoatFireteamLeaderLate: Fireteam Leader
    RoleSettings(10)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Setting=ROLE_Limit,Value=1)

    // DH_RKKA_GreatcoatRiflemanLate: Rifleman
    RoleItems(20)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')

    // DH_RKKA_GreenTelogreikaAssaultLate: Assault Trooper
    RoleItems(30)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(31)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(32)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',Slot=SLOT_Grenade,Index=0,Item=None)
    RolePawns(30)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultLate',PawnClass=Class'DH_SovietTanTeloLatePawn',Weight=1.0)

    // DH_RKKA_GreenTelogreikaSquadLeaderLate: Squad Leader
    RoleSettings(40)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleItems(40)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(41)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(42)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_WSSAssault: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=1)
    RoleItems(50)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(51)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=2,Item=Class'DH_M712Weapon')

    // DH_WSSGreatcoatFireteamLeader: Corporal
    RoleSettings(60)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(62)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon')

    // DH_WSSGunner: Machine-Gunner
    RoleItems(70)=(Role=Class'DH_WSSGunner',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_WSSMarksman_Autumn: Marksman
    RoleSettings(80)=(Role=Class'DH_WSSMarksman_Autumn',Setting=ROLE_Limit,Value=1)

    // DH_WSSSquadLeader: Sergeant
    RoleSettings(90)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_Limit,Value=1)
    RoleItems(90)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(91)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(92)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(93)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Secondary,Index=0,Item=None)
}
