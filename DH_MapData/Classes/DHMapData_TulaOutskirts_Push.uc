//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-TulaOutskirts_Push.
//==============================================================================

class DHMapData_TulaOutskirts_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (medium confidence): Map has snow (lead leveler), so the second German attack on Tula (18 November to 5 December 1941) is assumed; the level description only gives the first arrival on 26 October.
    Year=1941
    Month=11
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="550. Sicherungsabteilung"
    AlliesUnitName="Red Army"
    AxisUnitDescription="Elements of the 3rd and 4th Army.  The Weather and fuel supplies have prevented  armour reaching the front and an all out infantry attack must be staged to capture the railway line and thus completely encircling the town of Tula. |Objectives| Crossing an exposed valley the axis must secure 3 dug in bunkers which will allow reinforcements to  move up.  After this its a  hard fight through the woods clearing the way  ending with the capture of the local HQ."
    AlliesUnitDescription="Members of the Tula People's Militia.  Tasked with protecting  aTula from a German offensive this important  industrial town forms part of the defensive line of Moscow.  The allied forces must prevent the axis from capturing the last railway line into Tula a vital lifeline !|Objectives| The Axis have to approach from an exposed valley and this is the best chance of holding off the attack.  If they manage to break the lines defending the HQ will be a difficult task."

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=4
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.4
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=55.0 // Axis.
    BaseMunitionPercentages(1)=55.0 // Allies.

    // --- Environment ---
    TempFahrenheit=32
    Season=SEASON_Winter

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // --- Roles ---
    // DH_RKKA_TanTelogreikaAssaultEarly_Winter: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_KorovinWeapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter: Squad Leader
    RoleSettings(10)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Setting=ROLE_Limit,Value=1)
    RoleItems(10)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMN9130AmmoPouch')

    // DH_WHAssault_Greatcoat_Winter: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHCombatEngineer_SnowTwo: Combat Engineer
    RoleGivenItems(30)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(31)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeader_Greatcoat_Winter: Corporal
    RoleItems(40)=(Role=Class'DH_WHFireteamLeader_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHGunner_Greatcoat_Winter: Machine-Gunner
    RoleItems(50)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHMarksman_SnowTwo: Marksman
    RoleSettings(60)=(Role=Class'DH_WHMarksman_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WHMarksman_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHRifleman_Greatcoat_Winter: Rifleman
    RoleItems(70)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_M34GrenadeWeapon')

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleSettings(80)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleItems(80)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
}
