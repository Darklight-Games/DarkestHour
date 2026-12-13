//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Smolensk_Advance.
//==============================================================================

class DHMapData_Smolensk_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: Smolensk offensive from 7 August 1943 (lead leveler confirmed summer 1943).
    Year=1943
    Month=8
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitDescription="The Axis forces were trying to hold on to the Smolensk region near Moscow at all costs. They had 40% of their units tied at Smolensk at the cost of possibly loosing southern regions to the Soviets. Now it's time to attack and recapture Smolensk!"
    AlliesUnitDescription="Even though the Axis are suffering heavy casualties, they are preparing for an assault to capture the villages and our main point of defence which is the ridge. Repel the Axis counterattack at all costs!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=3
    AxisReinforcementInterval=7
    AlliesReinforcementInterval=20
    BaseMunitionPercentages(0)=70.0 // Axis.
    BaseMunitionPercentages(1)=50.0 // Allies.

    // --- Environment ---
    TempFahrenheit=75

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_PlatoonHQ_USSR'
    RestrictedConstructions(1)=Class'DH_45mmM1937GunConstruction'
    RestrictedConstructions(2)=Class'DH_Bofors40mmGunConstruction'
    RestrictedConstructions(3)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(4)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(5)=Class'DH_Zis3GunConstruction'
    RestrictedConstructions(6)=Class'DH_Zis3GunLateConstruction'

    // Allies constructions
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_USSR',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=17,AlliesReinforcements=18)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=7,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // --- Roles ---
    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RolePawns(0)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicNocoatLatePawn',Weight=1.0)
    RolePawns(1)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicLatePawn',Weight=1.0)
    RolePawns(2)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43PawnA',Weight=1.0)
    RolePawns(3)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43PawnB',Weight=1.0)
    RolePawns(4)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43GreenPawnA',Weight=1.0)
    RolePawns(5)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43GreenPawnB',Weight=1.0)
    RolePawns(6)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43DarkPawnA',Weight=1.0)
    RolePawns(7)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicM43DarkPawnB',Weight=1.0)

    // DH_RKKA_StandardFireteamLeaderLate: Fireteam Leader
    RoleSettings(10)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleItems(10)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(12)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(13)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895Weapon')
    RolePawns(10)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',PawnClass=Class'DH_SovietTunicNocoatLatePawn',Weight=1.0)
    RolePawns(11)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',PawnClass=Class'DH_SovietTunicM43SergeantPawnB',Weight=1.0)
    RolePawns(12)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',PawnClass=Class'DH_SovietTunicM43SergeantGreenPawnB',Weight=1.0)
    RolePawns(13)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',PawnClass=Class'DH_SovietTunicM43SergeantDarkPawnB',Weight=1.0)

    // DH_RKKA_StandardGunnerLate: Machine-Gunner
    RoleItems(20)=(Role=Class'DH_RKKA_StandardGunnerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_DP27Weapon')

    // DH_RKKA_StandardSquadLeaderLate: Squad Leader
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Setting=ROLE_Limit,Value=1)
    RoleItems(30)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHAssault: Assault Trooper
    RoleSettings(40)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHCombatEngineer: Combat Engineer
    RoleItems(50)=(Role=Class'DH_WHCombatEngineer',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleSettings(60)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunner: Machine-Gunner
    RoleItems(70)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_WHMarksmanC: Marksman
    RoleSettings(80)=(Role=Class'DH_WHMarksmanC',Setting=ROLE_Limit,Value=1)
}
