//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hurtgen_Village_Advance.
//==============================================================================

class DHMapData_Hurtgen_Village_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 8th Division takes Hürtgen.
    Year=1944
    Month=11
    AxisUnitName="Elements of the 275. ID"
    AlliesUnitName="8th ID; 121st IR; 1st Bn/131st IR  "
    AxisUnitDescription="The remnants of the 275 ID are trying to hold Hürtgen Village."
    AlliesUnitDescription="The Americans are launching the final push to conquer Hürtgen Village."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(1)=75.0
    TempFahrenheit=32
    Season=SEASON_Autumn
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=2,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(4)=Class'DH_M5GunConstruction'
    RestrictedConstructions(5)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(6)=Class'DH_LeIG18GunConstruction'
    SetupPhaseDuration=120
    SpawningEnabledTime=20
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=25)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(3)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(4)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(7)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(8)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(9)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(10)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleSettings(11)=(Role=Class'DH_WHAntiTank_Greatcoat',Setting=ROLE_Limit,Value=2)
    RoleSettings(12)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=4)
    RoleSettings(13)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(14)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(15)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(16)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Amount=6,Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=1)
    RoleItems(2)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(3)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(4)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(5)=(Role=Class'DH_USPlatoonMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=1)
    RoleItems(6)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Amount=6,Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(7)=(Role=Class'DH_USSniperAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=1)
    RoleItems(8)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(9)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=6,Attachment=Class'ROG43AmmoPouch')
    RoleItems(11)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(12)=(Role=Class'DH_WHAntiTank_Greatcoat',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(13)=(Role=Class'DH_WHAntiTank_Greatcoat',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(14)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Amount=6,Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(15)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(16)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P08LugerWeapon',Amount=3)
    RoleItems(17)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(18)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(19)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(20)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=6,Attachment=Class'ROG43AmmoPouch')
    RoleItems(21)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank_Greatcoat',Item="DH_Weapons.DH_PanzerfaustWeapon")
}
