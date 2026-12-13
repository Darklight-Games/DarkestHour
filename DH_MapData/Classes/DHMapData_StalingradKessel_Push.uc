//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-StalingradKessel_Push.
//==============================================================================

class DHMapData_StalingradKessel_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): RO Hist and Tac Guide: Stalingrad Kessel, Stalingrad, 26 December 1942.
    Year=1942
    Month=12
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="The Remnants of 79. Infanterie Division"
    AlliesUnitName="Battlegroup 'Krasnyi Oktyabr' of the 62nd Army"
    AxisUnitDescription="Elements of the 3rd and 4th Army.  The Weather and fuel supplies have prevented  armour reaching the front and an all out infantry attack must be staged to capture the railway line and thus completely encircling the town of Tula. |Objectives| Crossing an exposed valley the axis must secure 3 dug in bunkers which will allow reinforcements to  move up.  After this its a  hard fight through the woods clearing the way  ending with the capture of the local HQ."
    AlliesUnitDescription="Members of the Tula Infantry Division.  Tasked with protecting  aTula from a German offensive this important  industrial town forms part of the defensive line of Moscow.  The allied forces must prevent the axis from capturing the last railway line into Tula a vital lifeline !|Objectives| The Axis have to approach from an exposed valley and this is the best chance of holding off the attack.  If they manage to break the lines defending the HQ will be a difficult task."

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=4
    AxisReinforcementInterval=16
    AlliesReinforcementInterval=15
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=35.0 // Axis.
    BaseMunitionPercentages(1)=50.0 // Allies.

    // --- Environment ---
    TempFahrenheit=25
    Season=SEASON_Winter

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // --- Roles ---
    // DH_RKKA_GreatcoatFireteamLeaderEarly_Winter: Fireteam Leader
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895Weapon')
    RoleItems(2)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')

    // DH_RKKA_GreatcoatGunnerEarly_Winter: Machine-Gunner
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatGunnerEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_DT29Weapon')

    // DH_RKKA_TanTelogreikaAssaultEarly_Winter: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Setting=ROLE_Limit,Value=4)
    RoleItems(20)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter: Squad Leader
    RoleSettings(30)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Setting=ROLE_Limit,Value=1)
    RoleItems(30)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHAssault_Greatcoat_Winter: Assault Trooper
    RoleItems(40)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHFireteamLeader_SnowTwo: Corporal
    RoleItems(50)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon')
    RoleItems(51)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98ScopedZF41Weapon')
    RoleItems(52)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon')
    RoleItems(53)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')

    // DH_WHGunner_SnowTwo: Machine-Gunner
    RoleItems(60)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleItems(70)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon')
}
