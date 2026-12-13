//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hurtgenwald_Advance.
//==============================================================================

class DHMapData_Hurtgenwald_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): 28th Division in the Hürtgen Forest.
    Year=1944
    Month=11

    // --- Briefing ---
    AxisUnitName="12. Volksgrenadier Division, Infanterie Regiment 27"
    AlliesUnitName="28th Infantry Division, 5th Armored Division"
    AxisUnitDescription="A major American offensive is attempting to encircle us.  Our defensive line at Raffelsbrand will cause a major setback to their movement in the Huertgen forest.  The Americans must be prevented from advancing at all costs."
    AlliesUnitDescription="German defensive strongpoints litter the forest surrounding the Raffelsbrand crossing.  German pillbox lines house heavy anti-tank guns.  Our objective is to clear and capture these pillboxes to secure the crossing to Vossenack."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=8
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true

    // --- Environment ---
    TempFahrenheit=55
    Season=SEASON_Autumn

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=3,MaxActive=1)

    // Allies constructions
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=4,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=90
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=24)

    // --- Vehicles ---
    MaxTeamVehicles(1)=1 // Allies.

    // Allies vehicles
    VehiclePools(0)=(Tag=UnlockTanks,VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',RespawnTime=120.0,MaxSpawns=4,MaxActive=1) // Respawn 2:00.
    VehiclePools(1)=(Tag=UnlockTanks,VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',RespawnTime=200.0,MaxSpawns=4,MaxActive=1) // Respawn 3:20.
    VehiclePools(2)=(Tag=SUPPORT,VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USCorporalAutumn: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineerAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(21)=(Role=Class'DH_USEngineerAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)
    RoleItems(20)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USMortarmanAutumn: Mortar Operator
    RoleSettings(30)=(Role=Class'DH_USMortarmanAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USPlatoonMGAutumn: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USRadioOperatorAutumn: Radio Operator
    RoleSettings(50)=(Role=Class'DH_USRadioOperatorAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)
    RoleItems(50)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(51)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USRiflemanAutumn: Rifleman
    RoleSettings(60)=(Role=Class'DH_USRiflemanAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(70)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USSniperAutumn: Sniper
    RoleSettings(80)=(Role=Class'DH_USSniperAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(91)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_HandType,HandType=HAND_Bare)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(100)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTankC: Tank Hunter
    RoleItems(110)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(110)=(Role=Class'DH_WHAntiTankC',Item="DH_Weapons.DH_PanzerschreckWeapon")

    // DH_WHAssaultC: Assault Trooper
    RoleItems(120)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHFireteamLeaderC: Corporal
    RoleItems(130)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunnerC: Machine-Gunner
    RoleSettings(140)=(Role=Class'DH_WHGunnerC',Setting=ROLE_Limit,Value=3)

    // DH_WHMarksman_Autumn: Marksman
    RoleSettings(150)=(Role=Class'DH_WHMarksman_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(150)=(Role=Class'DH_WHMarksman_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeaderC: Sergeant
    RoleItems(160)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(161)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROMP40AmmoPouch')
}
