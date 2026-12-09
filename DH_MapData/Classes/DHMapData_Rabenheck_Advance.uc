//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rabenheck_Advance.
//==============================================================================

class DHMapData_Rabenheck_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): 22nd Infantry in the Hürtgen Forest.
    Year=1944
    Month=11
    AxisUnitName="275. Infanterie-Division, Supported by 116. Panzer-Division and Static Defenses"
    AlliesUnitName=" 22nd Infantry Regiment, 4th Infantry Division"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=55
    Season=SEASON_Autumn
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7)
    SetupPhaseDuration=160
    PhaseEndReinforcements=(AxisReinforcements=33,AlliesReinforcements=33)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=trc1,VehicleClass=Class'DH_GMCTruckTransport',RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=trc2,VehicleClass=Class'DH_GMCTruckSupport',RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=pziv,VehicleClass=Class'DH_HetzerDestroyer_Bushes',RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(Tag=shr1,VehicleClass=Class'DH_ShermanTank_M4A375W',RespawnTime=50.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(Tag=shgernm,VehicleClass=Class'DH_WolverineTank_Early',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(Tag=hastrs,VehicleClass=Class'DH_M3A1HalftrackTransport',RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(Tag=Jeep,VehicleClass=Class'DH_WillysJeep_Roof',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=sdfz,VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(Tag=sher15,VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(Tag=opl,VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(Tag=jumbo,VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',MaxSpawns=1,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_WHAntiTank_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(3)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(4)=(Role=Class'DH_WHCombatEngineer_Autumn',Setting=ROLE_Limit,Value=1)
    RoleSettings(5)=(Role=Class'DH_WHCombatEngineer_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(6)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(7)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(8)=(Role=Class'DH_WHMortarman_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(9)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(10)=(Role=Class'DH_WHRifleman_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(11)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(12)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(13)=(Role=Class'DH_WHTanker',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(0)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(2)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon')
    RoleItems(3)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(4)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(5)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleItems(6)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(7)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(8)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WHCombatEngineer_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(10)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(11)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(12)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=1,Item=Class'DH_C96Weapon')
    RoleItems(13)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')
    RoleItems(14)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=1,Item=Class'DH_BHPWeapon')
    RoleItems(15)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')
    RoleItems(16)=(Role=Class'DH_WHMarksman_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(17)=(Role=Class'DH_WHSquadLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(18)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_USSniperAutumn',Item="DH_Equipment.DHBinocularsItem")
    RoleGivenItems(1)=(Role=Class'DH_USTanker743rd',Item="DH_Equipment.DHBinocularsItem")
}
