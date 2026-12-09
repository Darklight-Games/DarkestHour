//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lyes_Krovy_Defence.
//==============================================================================

class DHMapData_Lyes_Krovy_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Defence'
    AlliedNation=NATION_USSR
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=7
    AxisUnitName="209 SicherungsAbteilung"
    AlliesUnitName="Divisional Scout Company, 24 Rifle Division"
    AxisUnitDescription="209 SicherungsAbteilung was a rear-area security unit, comfortably dug deep into a Soviet hillside, with the mission to protect the Rollbahn in front of the position and to maintain communications along the road. However, they must suddenly become front-line fighters, as the Soviet offensive roars straight at them.||Objectives:||There are 5 Objectives to hold through the trench system. The Soviets will start by hitting the left flank or the centre of the position. If you can move quickly enough you stand a chance of keeping the Soviets completely out of the trenches. Once they break in, it will become bitter close-quarters fighting. Keep an eye on the final Objectives and be prepared to move fast to protect them."
    AlliesUnitDescription="24 Rifle Division was a heavily-decorated Soviet unit. The Scout Company are used to moving quickly and, when necessary, taking enemy positions by surprise and storming them. They are primarily equipped with automatic weapons and can therefore bring considerable fire-power to bear.||Objectives:||There are a total of 4 Objectives to be taken. You will need to start by hitting the right flank or centre of the position in order to break into the trenches. Once in the trenches, expect bitter fighting. Once Objectives are taken, make sure the enemy do not sneak back behind you and retake them!"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=40.0
    PhaseEndReinforcements=(AxisReinforcements=12,AlliesReinforcements=5)
    RoleSettings(0)=(Role=Class'DH_RKKA_AmoebaAssaultLate',Setting=ROLE_Limit,Value=255)
    RoleSettings(1)=(Role=Class'DH_RKKA_AmoebaAutumnAssaultLate',Setting=ROLE_Limit,Value=255)
    RoleSettings(2)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Setting=ROLE_Limit,Value=3)
    RoleSettings(3)=(Role=Class'DH_WHGunner_Greatcoat',Setting=ROLE_Limit,Value=1)
    RoleSettings(4)=(Role=Class'DH_WHGunner_Greatcoat',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(5)=(Role=Class'DH_WHGunner_Greatcoat',Setting=ROLE_LimitOver44,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(3)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(4)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(5)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(6)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedPEWeapon')
    RoleItems(7)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon')
    RoleItems(8)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(9)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(10)=(Role=Class'DH_RKKA_AmoebaAutumnSniperLate',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P08LugerWeapon')
    RoleItems(11)=(Role=Class'DH_RKKA_AmoebaUrbanAssaultLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(12)=(Role=Class'DH_RKKA_Leaf1942FireteamLeaderLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(13)=(Role=Class'DH_RKKA_Leaf1942FireteamLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')
    RoleItems(14)=(Role=Class'DH_RKKA_Leaf1944SniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(15)=(Role=Class'DH_RKKA_Leaf1944SniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(16)=(Role=Class'DH_RKKA_Leaf1944SquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(17)=(Role=Class'DH_RKKA_Leaf1944SquadLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(18)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(19)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41RWeapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(20)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=3)
    RoleItems(22)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(23)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon')
    RoleItems(24)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(25)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleItems(26)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')
    RoleItems(27)=(Role=Class'DH_WHGunner_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_ZB30Weapon')
    RoleItems(28)=(Role=Class'DH_WHGunner_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_DP27Weapon')
    RoleItems(29)=(Role=Class'DH_WHRifleman_Greatcoat',Slot=SLOT_Secondary,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleItems(30)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(31)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(1)=(Role=Class'DH_RKKA_AmoebaAutumnEngineerLate',Item="DH_Equipment.DHShovelItem_Russian")
    RoleGivenItems(2)=(Role=Class'DH_WHRifleman_Greatcoat',Item="class'DH_weapons.dh_stielgranateweapon'")
}
