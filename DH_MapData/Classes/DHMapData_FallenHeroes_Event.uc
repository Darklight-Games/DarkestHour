//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-FallenHeroes_Event.
//==============================================================================

class DHMapData_FallenHeroes_Event extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: last days of Stalingrad, at the Univermag.
    Year=1943
    Month=1
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="6th Armee Fuhrungsabt Alarmeinheiten"
    AlliesUnitName="15 Guards Rifle Division, 64th Army"
    AxisUnitDescription="The few remaining combat-worthy troops around the 6th Army headquarters area. The soldiers are experienced, tired and desperate, as the Soviet ring closes in on them, trying to secure a perimeter around the Univermag store.||Objectives:||With the Soviets attacking from across the square, first secure the Univermag itself, then work through the square and on to the Technical School in the far corner. You have the last running armor as support."
    AlliesUnitDescription="15 Guards is leading the charge from the South for 64 Army, with the mission to annihilate the remaining Germans in the city centre, crushing them against 62nd Army that has held the city for so long.||Objectives:||Work your way across Fallen Fighters Square, clearing all remaining opposition. Starting at the Technical School, assault the park and then clear out the Univermag store. The Germans are trying to dig in here for a last defense - so destroy them first!"

    // --- Round ---
    RoundDuration=30
    NumObjectiveWin=8
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=15
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=-13
    Season=SEASON_Winter

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(5)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(6)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(7)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(8)=Class'DH_45mmM1937GunConstruction'
    RestrictedConstructions(9)=Class'DH_45mmM1942GunConstruction'
    RestrictedConstructions(10)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(11)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(12)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(13)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(14)=Class'DHConstruction_Resupply_Vehicles_Germany'
    RestrictedConstructions(15)=Class'DHConstruction_Resupply_Vehicles_USSR'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=1,MaxActive=1)

    // Allies constructions
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=1,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=240
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=25)

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // --- Roles ---
    // DH_RKKA_GreatcoatFireteamLeaderEarly_Winter: Fireteam Leader
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'SVT40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Item="DH_Equipment.DHBinocularsItemSoviet")
    RoleGivenItems(1)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly_Winter',Item="DH_Equipment.DH_USRadioItem")

    // DH_RKKA_SnowSniperEarly: Sniper
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowSniperEarly',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(11)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895BramitWeapon')
    RoleGivenItems(10)=(Role=Class'DH_RKKA_SnowSniperEarly',Item="DH_Equipment.DHBinocularsItemSoviet")

    // DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter: Squad Leader
    RoleSettings(20)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Setting=ROLE_Limit,Value=1)
    RoleItems(20)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(22)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(23)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_WHFireteamLeader_SnowTwo: Corporal
    RoleSettings(30)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(31)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(32)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Ammo')
    RoleGivenItems(30)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Item="DH_Equipment.DHBinocularsItemGerman")
    RoleGivenItems(31)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Item="DH_Equipment.DH_GerRadioItem")

    // DH_WHGunner_SnowTwo: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_WHGunner_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleItems(40)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(41)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_WHSniper_SnowTwo: Sniper
    RoleSettings(50)=(Role=Class'DH_WHSniper_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedPEWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(51)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(50)=(Role=Class'DH_WHSniper_SnowTwo',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleSettings(60)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleGivenItems(60)=(Role=Class'DH_WHSquadLeader_SnowTwo',Item="DH_Equipment.DHBinocularsItemGerman")
}
