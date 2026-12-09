//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-MyshkovaRiver_Advance.
//==============================================================================

class DHMapData_MyshkovaRiver_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Operation Winter Storm.
    Year=1942
    Month=12
    AxisUnitName="Army Group Hoth of 6th Panzer Division"
    AlliesUnitName="Soviet Second Guards Army"
    AxisUnitDescription="This unit was formed under Colonel-General Hermann Hoth to spearhead the breakthough to the encircled Sixth Army."
    AlliesUnitDescription="This unit played a major part in the success of Operation Uranus, but has now been diverted to prevent the 6th Panzer's attempt to relieve the Sixth Army."
    AxisReinforcementInterval=16
    AlliesReinforcementInterval=22
    RoundDuration=0
    AlliesToAxisRatio=0.48
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=50.0
    TempFahrenheit=16
    Season=SEASON_Winter
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=6)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=6,MaxActive=3)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=6,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(3)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(4)=Class'DHConstruction_VehiclePool'
    SetupPhaseDuration=180
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=32)
    MaxTeamVehicles(0)=3
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(Tag=pz4,VehicleClass=Class'DH_PanzerIVGEarlyTank_Snow',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=140.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(Tag=Pz3L,VehicleClass=Class'DH_PanzerIIILTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(6)=(Tag=pz3n,VehicleClass=Class'DH_PanzerIIINTank_SnowTwo',RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(Tag=T34,VehicleClass=Class'DH_T3476_42TankSnow',RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly_Winter',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderEarly_Winter',Setting=ROLE_Limit,Value=3)
    RoleSettings(3)=(Role=Class'DH_RKKA_TanTelogreikaGunnerEarly_Winter',Instance=1,Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_WHAssault_Snow',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_WHAssault_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleSettings(7)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleSettings(8)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleSettings(9)=(Role=Class'DH_WHGunner_SnowTwo',Setting=ROLE_Limit,Value=4)
    RoleSettings(10)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(11)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130ScopedWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')
    RoleItems(4)=(Role=Class'DH_RKKA_SnowSniperEarly',Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(5)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon')
    RoleItems(6)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(7)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly_Winter',Slot=SLOT_Grenade,Index=0,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(8)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(9)=(Role=Class'DH_RKKA_TanTelogreikaAssaultEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(10)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(12)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_20rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(13)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(14)=(Role=Class'DH_RKKA_TanTelogreikaFireteamLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(15)=(Role=Class'DH_RKKA_TanTelogreikaGunnerEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon')
    RoleItems(16)=(Role=Class'DH_RKKA_TanTelogreikaRadioOperatorEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(17)=(Role=Class'DH_RKKA_TanTelogreikaRadioOperatorEarly_Winter',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(18)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(19)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(20)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(21)=(Role=Class'DH_WHAssault_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(22)=(Role=Class'DH_WHAssault_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(23)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(24)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M34GrenadeWeapon')
    RoleItems(25)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(26)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(27)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(28)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(29)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_DP27Weapon')
    RoleItems(30)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_ZB30Weapon')
    RoleItems(31)=(Role=Class'DH_WHGunner_SnowTwo',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(32)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon')
    RoleItems(33)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedPEWeapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(34)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon')
    RoleItems(35)=(Role=Class'DH_WHSniper_SnowTwo',Slot=SLOT_Secondary,Index=2,Item=Class'DH_TT33Weapon')
    RoleItems(36)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(37)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Secondary,Index=2,Item=None)
    RoleItems(38)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(39)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(40)=(Role=Class'DH_WHTanker',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(1)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(2)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_GLWeapon")
}
