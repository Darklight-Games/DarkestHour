//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kriegstadt_Push_USA.
//==============================================================================

class DHMapData_Kriegstadt_Push_USA extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (confirmed confidence): Confirmed by lead leveler: Berlin, around the Moltke Bridge.
    Year=1945
    Month=4

    // --- Briefing ---
    AxisUnitName="11.SS Division & XVIII Panzergrenadier Div."
    AlliesUnitName="29th Infantry Division, supported by the 4th AD"
    AxisUnitDescription="Defend Kriegstadt"
    AlliesUnitDescription="Assault Kriegstadt"

    // --- Round ---
    RoundDuration=15
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=35.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=57

    // --- Setup phase ---
    SetupPhaseDuration=75
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=UnlockPz4,VehicleClass=Class'DH_PanzerIVJTank',RespawnTime=90.0,MaxSpawns=3,MaxActive=1) // Respawn 1:30.
    VehiclePools(1)=(Tag=UnlockStug,VehicleClass=Class'DH_Stug3GDestroyer_Late',MaxSpawns=1,MaxActive=1)
    VehiclePools(2)=(Tag=UnlockPanther,VehicleClass=Class'DH_PantherGTank_CamoThree',MaxSpawns=1,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // Allies vehicles
    VehiclePools(4)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(6)=(Tag=UnlockHT,VehicleClass=Class'DH_M3A1HalftrackTransport',MaxSpawns=3,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1) // Respawn 5:00.

    // --- Roles ---
    // DH_12thSSMortarman: Mortar Operator
    RoleItems(0)=(Role=Class'DH_12thSSMortarman',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_FJ45CombatEngineer: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_FJ45CombatEngineer',Setting=ROLE_Limit,Value=1)
    RoleGivenItems(10)=(Role=Class'DH_FJ45CombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_FJAssault: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_FJAssault',Setting=ROLE_Limit,Value=1)
    RoleItems(20)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_FG42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(21)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_OstTruppenRifleman: Osttruppe Rifleman
    RoleSettings(30)=(Role=Class'DH_OstTruppenRifleman',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(31)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(32)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(40)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(40)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")

    // DH_USCorporalAutumn: Corporal
    RoleItems(50)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(51)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleItems(60)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleGivenItems(60)=(Role=Class'DH_USEngineerAutumn',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(61)=(Role=Class'DH_USEngineerAutumn',Item="DH_Equipment.DHShovelItem_US")

    // DH_USPlatoonMGAutumn: Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)

    // DH_USSniperAutumn: Sniper
    RoleSettings(80)=(Role=Class'DH_USSniperAutumn',Setting=ROLE_Limit,Value=2)

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_VSAntiTank: Tank Hunter
    RoleSettings(100)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(100)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleGivenItems(100)=(Role=Class'DH_VSAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_VSAssault: Assault Trooper
    RoleSettings(110)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=1)

    // DH_VSGunner: Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)
    RoleItems(120)=(Role=Class'DH_VSGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WHAssault: Assault Trooper
    RoleSettings(130)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(130)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleItems(140)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHRifleman: Rifleman
    RoleSettings(150)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=6)

    // DH_WHTanker: Tank Crewman
    RoleSettings(160)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(160)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSAntiTank: Tank Hunter
    RoleItems(170)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
}
