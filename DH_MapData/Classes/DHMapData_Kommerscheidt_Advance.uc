//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kommerscheidt_Advance.
//==============================================================================

class DHMapData_Kommerscheidt_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 112th Infantry at Kommerscheidt.
    Year=1944
    Month=11
    AxisUnitName="Grenadier-Regiment 1055, 89. Infanterie-Division and Panzer-Regiment 16, 116. Panzer-Division (Windhund)"
    AlliesUnitName="28th Infantry Division, 112th Infantry Regiment Supported by 893rd Tank Destroyer Battalion and 707th Tank Battalion"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=32
    Season=SEASON_Autumn
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=6)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    SetupPhaseDuration=190
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=30)
    MaxTeamVehicles(0)=4
    MaxTeamVehicles(1)=4
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(3)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(VehicleClass=Class'DH_WillysJeep_Roof',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_HellcatTank',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_CamoTwo',RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(14)=(Tag=sdkfz234,VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(Tag=wolf,VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(16)=(Tag=hetzer,VehicleClass=Class'DH_HetzerDestroyer_CamoThree',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(18)=(VehicleClass=Class'DH_WespeTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_USPlatoonMGAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(4)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=5)
    RoleSettings(6)=(Role=Class'DH_WHAntiTank_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(7)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=4)
    RoleSettings(8)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(9)=(Role=Class'DH_WHFireteamLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(10)=(Role=Class'DH_WHGunner_Autumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(11)=(Role=Class'DH_WHMarksman_Autumn',Setting=ROLE_Limit,Value=1)
    RoleSettings(12)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)
    RoleSettings(13)=(Role=Class'DH_WHSniper_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(14)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(15)=(Role=Class'DH_WHSquadLeader_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(16)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=5)
    RoleItems(0)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(2)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(3)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(4)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(5)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(6)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(7)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')
    RoleItems(8)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=1,Item=Class'DH_ViSWeapon')
    RoleItems(9)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')
    RoleItems(10)=(Role=Class'DH_WHMarksman_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(11)=(Role=Class'DH_WHRadioman',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(12)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(13)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(14)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_Weapons.DH_BazookaM9Weapon")
    RoleGivenItems(1)=(Role=Class'DH_WHSniper_Autumn',Item="DH_Equipment.DHBinocularsItemGerman")
    RoleGivenItems(2)=(Role=Class'DH_WHSquadLeader_Autumn',Item="DH_Weapons.DH_PanzerFaustWeapon")
}
