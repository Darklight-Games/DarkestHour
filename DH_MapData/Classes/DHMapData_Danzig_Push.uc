//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Danzig_Push.
//==============================================================================

class DHMapData_Danzig_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Level description: Danzig, 28th March 1945.
    Year=1945
    Month=3
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Kampfgruppe Weiss"
    AlliesUnitName="313 Rifle Division"
    AxisUnitDescription="Kampfruppe Weiss, like so many others at this stage of the war, was a force pulled together out of the remnants of many different infantry units. These men have survived this far and are trying to hold the Soviets off one more time.||Objectives:||The first task is to try and hold the Soviets back at the canal and prevent them seizing the Bridgehead Objectives. Make this last as long as possible! Once they have crossed, you will be forced to fight hard for the Command Centre and finally for the Langermarkt."
    AlliesUnitDescription="313 Rifle Division was one of those rare Soviet units that made through the whole war intact, having been one of the first reinforcements in 1941. Now the end is in sight.||Objectives:||First you must break across the canal and take the Bridgehead Objectives on the far bank. Once one is seized, it will be important to move very quickly to grab the other. With the Bridgehead established you can chose whether to take the German Command Center or clear the Langermarkt. In either case, beware of German counter-attacks to retake these two."

    // --- Round ---
    RoundDuration=14
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10

    // --- Roles ---
    // DH_RKKA_GreatcoatFireteamLeaderLate: Fireteam Leader
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Setting=ROLE_Limit,Value=1)

    // DH_RKKA_GreatcoatGunnerLate: Machine-Gunner
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')

    // DH_RKKA_GreatcoatRiflemanLate: Rifleman
    RoleItems(20)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')

    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=4)

    // DH_RKKA_StandardSquadLeaderLate: Squad Leader
    RoleSettings(40)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleItems(40)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_WHAssault: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleSettings(60)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunner: Machine-Gunner
    RoleItems(70)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=2,Item=Class'DH_ZB30Weapon')

    // DH_WHRifleman: Rifleman
    RoleItems(80)=(Role=Class'DH_WHRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon')
}
