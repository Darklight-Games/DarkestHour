//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hurtgen_Village_Push.
//==============================================================================

class DHMapData_Hurtgen_Village_Push extends DHMapData;

defaultproperties
{
    // Date (high confidence): 8th Division takes Hürtgen.
    Year=1944
    Month=11
    AxisUnitName="Elements of the 275 ID"
    AlliesUnitName="8th ID; 121st IR; 1st Bn/131st IR  "
    AxisUnitDescription="The remnants of the 275 ID are trying to hold Hürtgen Village."
    AlliesUnitDescription="The Americans are launching the final push to conquer Hürtgen Village."
    AxisReinforcementInterval=17
    AlliesReinforcementInterval=10
    RoundDuration=20
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(1)=75.0
    TempFahrenheit=32
    Season=SEASON_Autumn
    SpawningEnabledTime=20
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=8,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(2)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(3)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(6)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(7)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(8)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(9)=(Role=Class'DH_WHAntiTank_Greatcoat',Setting=ROLE_Limit,Value=2)
    RoleSettings(10)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=4)
    RoleSettings(11)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(12)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(13)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(14)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Amount=6,Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=1)
    RoleItems(3)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(4)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_ThompsonWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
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
    RoleItems(18)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(19)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=6,Attachment=Class'ROG43AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank_Greatcoat',Item="DH_Weapons.DH_PanzerfaustWeapon")
}
