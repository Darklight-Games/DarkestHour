//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Nuenen_Advance.
//==============================================================================

class DHMapData_Nuenen_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Easy Company at Nuenen.
    Year=1944
    Month=9
    AxisUnitName="Panzer-Brigade 107"
    AlliesUnitName="Easy Company, 506th PIR, 101st AB supported by B Squadron, 44th Royal Tank Regiment"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=70.0
    BaseMunitionPercentages(1)=75.0
    TempFahrenheit=70
    Season=SEASON_Autumn
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=4)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=12)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=6,MaxActive=2)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=4,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(1)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_M5GunConstruction'
    SetupPhaseDuration=180
    PhaseEndReinforcements=(AxisReinforcements=37,AlliesReinforcements=33)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(Tag=ModifyTheseDownto1ActiveAfterFirstCap,VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(Tag=UnlockAfterFirstCap,VehicleClass=Class'DH_PantherGTank_CamoOne',RespawnTime=180.0,MaxSpawns=6,MaxActive=2,OnDepletedEvent=PantherDepletedEvent)
    VehiclePools(3)=(Tag=UnlockAfterThirdCap,VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoOne',RespawnTime=140.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(5)=(Tag=ShermanFirefly,VehicleClass=Class'DH_ShermanFireflyTank',RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(Tag=UnlockAfterSecondCap,VehicleClass=Class'DH_Sdkfz105Transport_Camo',RespawnTime=120.0,MaxSpawns=7,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=UnlockAfterThirdCapStug,VehicleClass=Class'DH_Stug3GDestroyer_Late',RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(9)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=2,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_USAntiTank506101st',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_USCorporal506101st',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_USPlatoonMG506101st',Setting=ROLE_Limit,Value=3)
    RoleSettings(3)=(Role=Class'DH_USSergeant506101st',Setting=ROLE_Limit,Value=3)
    RoleSettings(4)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=6)
    RoleSettings(5)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)
    RoleSettings(7)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_BritishTanker7th',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(1)=(Role=Class'DH_USAntiTank506101st',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(2)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(3)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(4)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(5)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(6)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(7)=(Role=Class'DH_USRadioOperator506101st',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(8)=(Role=Class'DH_USRadioOperator506101st',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(9)=(Role=Class'DH_USSergeant506101st',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(10)=(Role=Class'DH_USSergeant506101st',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(11)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(12)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(13)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(14)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(15)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(16)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(17)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_USAntiTank506101st',Item="DH_Weapons.DH_BazookaM9Weapon")
    RoleGivenItems(1)=(Role=Class'DH_USSniper506101st',Item="DH_Equipment.DHBinocularsItemAllied")
    RoleGivenItems(2)=(Role=Class'DH_WHMarksmanC',Item="DH_Equipment.DHBinocularsItemGerman")
}
