//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lyes_Krovy_Defence.
//==============================================================================

class DHMapData_Lyes_Krovy_Defence extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Defence'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=7
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="209 SicherungsAbteilung"
    AlliesUnitName="Divisional Scout Company, 24 Rifle Division"
    AxisUnitDescription="209 SicherungsAbteilung was a rear-area security unit, comfortably dug deep into a Soviet hillside, with the mission to protect the Rollbahn in front of the position and to maintain communications along the road. However, they must suddenly become front-line fighters, as the Soviet offensive roars straight at them.||Objectives:||There are 5 Objectives to hold through the trench system. The Soviets will start by hitting the left flank or the centre of the position. If you can move quickly enough you stand a chance of keeping the Soviets completely out of the trenches. Once they break in, it will become bitter close-quarters fighting. Keep an eye on the final Objectives and be prepared to move fast to protect them."
    AlliesUnitDescription="24 Rifle Division was a heavily-decorated Soviet unit. The Scout Company are used to moving quickly and, when necessary, taking enemy positions by surprise and storming them. They are primarily equipped with automatic weapons and can therefore bring considerable fire-power to bear.||Objectives:||There are a total of 4 Objectives to be taken. You will need to start by hitting the right flank or centre of the position in order to break into the trenches. Once in the trenches, expect bitter fighting. Once Objectives are taken, make sure the enemy do not sneak back behind you and retake them!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=3
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=40.0 // Allies.

    // --- Setup phase ---
    PhaseEndReinforcements=(AxisReinforcements=12,AlliesReinforcements=5)

    // --- Roles ---
    // DH_RKKA_AmoebaAssaultLate: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_AmoebaAssaultLate',Setting=ROLE_Limit,Value=255) // Unlimited.

    // DH_RKKA_AmoebaAutumnAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_AmoebaAutumnAssaultLate',Setting=ROLE_Limit,Value=255) // Unlimited.

    // DH_RKKA_AmoebaAutumnEngineerLate: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(22)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(23)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(24)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(25)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleGivenItems(20)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(21)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Item="DH_Equipment.DHShovelItem_Russian")

    // DH_RKKA_AmoebaAutumnSniperLate: Sniper
    RoleItems(30)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedPEWeapon')
    RoleItems(31)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon')
    RoleItems(32)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(33)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(34)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P08LugerWeapon')

    // DH_RKKA_AmoebaUrbanAssaultLate: Assault Trooper
    RoleItems(40)=(Role=Class'DH_RKKA_AmoebaUrbanAssaultLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_RKKA_Leaf1942FireteamLeaderLate: Fireteam Leader
    RoleItems(50)=(Role=Class'DH_RKKA_Leaf1942FireteamLeaderLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(51)=(Role=Class'DH_RKKA_Leaf1942FireteamLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')

    // DH_RKKA_Leaf1944SniperLate: Sniper
    RoleItems(60)=(Role=Class'DH_RKKA_Leaf1944SniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_RKKA_Leaf1944SniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895BramitWeapon')

    // DH_RKKA_Leaf1944SquadLeaderLate: Squad Leader
    RoleItems(70)=(Role=Class'DH_RKKA_Leaf1944SquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(71)=(Role=Class'DH_RKKA_Leaf1944SquadLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895BramitWeapon')

    // DH_WHAssault_Greatcoat: Assault Trooper
    RoleItems(80)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41RWeapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(82)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHFireteamLeader_Greatcoat: Corporal
    RoleItems(90)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon')
    RoleItems(92)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(93)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleItems(94)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')

    // DH_WHGunner_Greatcoat: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WHGunner_Greatcoat',Setting=ROLE_Limit,Value=1)
    RoleSettings(101)=(Role=Class'DH_WHGunner_Greatcoat',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(102)=(Role=Class'DH_WHGunner_Greatcoat',Setting=ROLE_LimitOver44,Value=2)
    RoleItems(100)=(Role=Class'DH_WHGunner_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_ZB30Weapon')
    RoleItems(101)=(Role=Class'DH_WHGunner_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_DP27Weapon')

    // DH_WHRifleman_Greatcoat: Rifleman
    RoleItems(110)=(Role=Class'DH_WHRifleman_Greatcoat',Slot=SLOT_Secondary,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(110)=(Role=Class'DH_WHRifleman_Greatcoat',Item="class'DH_weapons.dh_stielgranateweapon'")

    // DH_WHSquadLeader_Greatcoat: Sergeant
    RoleItems(120)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon')
}
