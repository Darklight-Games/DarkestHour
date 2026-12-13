//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Odessa_Push.
//==============================================================================

class DHMapData_Odessa_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): RO Hist and Tac Guide: Odessa, Black Sea coast, 10 April 1944.
    Year=1944
    Month=4
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="550. Sicherungsabteilung"
    AlliesUnitName="61th rifle division of the 28th Army"
    AxisUnitDescription="This is a small security detachment of perhaps 400 men, left behind in the city. Although fully-equipped, they are relatively inexperienced as front-line troops, but must now hold the Soviets back.||Objectives:||There are 4 Objectives, with two forward and two further back should those fall. It will be hard to hold the forward Objectives and, if they are lost, ensure you defend those further back, including the Headquarters or all will be lost. If you are sure the Tower and HQ can be held, you can try and retake the forward Objectives. Also remember that you have supplies close to the HQ."
    AlliesUnitDescription="61 Rifle Division was originally raised in Armenia and fought through the Caucasus and southern Ukraine, making it an experienced and battle-hardened unit. It has been diverted from the reserves to clear the city.||Objectives:||Move quickly and you can seize the Apartments very quickly. If the defending Germans are not careful, you have the opportunity to take the next Objective just as quickly and then you may even be behind the defenders. However, if they have time to form a defence properly round the Tower and their Headquarters, it will become a hard-fought slogging match to take it from them."

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=4
    AxisReinforcementInterval=18
    AlliesReinforcementInterval=11

    // --- Environment ---
    TempFahrenheit=16
    Season=SEASON_Spring

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // --- Roles ---
    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardGunnerLate: Machine-Gunner
    RoleSettings(10)=(Role=Class'DH_RKKA_StandardGunnerLate',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardRiflemanLate: Rifleman
    RoleItems(20)=(Role=Class'DH_RKKA_StandardRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')

    // DH_RKKA_StandardSniperLate: Sniper
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardSniperLate',Setting=ROLE_Limit,Value=2)

    // DH_RKKF_Assault: Assault Trooper
    RoleSettings(40)=(Role=Class'DH_RKKF_Assault',Setting=ROLE_Limit,Value=2)

    // DH_WHAssault: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(51)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHAssault (instance 1): Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault',Instance=1,Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader: Corporal
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')
}
