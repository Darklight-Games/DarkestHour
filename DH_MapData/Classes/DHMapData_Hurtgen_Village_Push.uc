//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hurtgen_Village_Push.
//==============================================================================

class DHMapData_Hurtgen_Village_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    // Date (high confidence): 8th Division takes Hürtgen.
    Year=1944
    Month=11

    // --- Briefing ---
    AxisUnitName="Elements of the 275 ID"
    AlliesUnitName="8th ID; 121st IR; 1st Bn/131st IR  "
    AxisUnitDescription="The remnants of the 275 ID are trying to hold Hürtgen Village."
    AlliesUnitDescription="The Americans are launching the final push to conquer Hürtgen Village."

    // --- Round ---
    RoundDuration=20
    AxisReinforcementInterval=17
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(1)=75.0 // Allies.

    // --- Environment ---
    TempFahrenheit=32
    Season=SEASON_Autumn

    // --- Setup phase ---
    SpawningEnabledTime=20
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1) // Respawn 2:00.
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1) // Respawn 2:00.

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(1)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USCorporalAutumn: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(11)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(12)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USPlatoonMGAutumn: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_USPlatoonMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(30)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(31)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(32)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(30)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USSniperAutumn: Sniper
    RoleItems(40)=(Role=Class'DH_USSniperAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(51)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(50)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_WHAntiTank_Autumn: Tank Hunter
    RoleItems(60)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(62)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHAntiTank_Greatcoat: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WHAntiTank_Greatcoat',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WHAntiTank_Greatcoat',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHAntiTank_Greatcoat',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleGivenItems(70)=(Role=Class'DH_WHAntiTank_Greatcoat',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHAssault_Autumn: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=4)
    RoleItems(80)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeader_Autumn: Corporal
    RoleSettings(90)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(90)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon')

    // DH_WHGunner_Autumn: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(100)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHSniper_Autumn: Sniper
    RoleItems(110)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_WHSquadLeader_Autumn: Sergeant
    RoleSettings(120)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(120)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(130)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
}
