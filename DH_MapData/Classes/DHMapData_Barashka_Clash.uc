//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Barashka_Clash.
//==============================================================================

class DHMapData_Barashka_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Clash'
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Barashka, Hungary, 25 January 1945.
    Year=1945
    Month=1
    AxisUnitName="5.SS.Panzer Division 'Wiking'"
    AlliesUnitName="135th Tank Brigade of 23rd Tank Corps"
    AxisUnitDescription="The 5.SS.Panzer Regiment, with support from some panzergrenadiers of the 'Westland' Regiment. These are battle-hardened troops, mostly volunteers, sent to relieve the Hungarian capital of Budapest and halt the Soviet offensive.||Objectives:||Start by taking the South Bank of the river and then the two river crossings. Be careful that the Soviets do not cross the river and get behind you. With the crossings taken, push on and take the North Bank. You have Tigers in support, as well as artillery."
    AlliesUnitDescription="A tank brigade, with soldiers of the Motorised Rifle Battalion assisting. The unit is fresh and well-trained, with good equipment, although many of the soldiers are inexperienced. However, 23rd Tank Corps has a long and successful history to live up to.||Objectives:||Consolidate the North Bank of the Buda river, before moving on to take the two river crossings. You have IS-2s from a Heavy Tank Battalion supporting, so make use of their firepower, as well as the available artillery, to hold the Germans back. Finally, cross the river and take the South Bank."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    bHardTeamRatio=true
    TempFahrenheit=16
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=1)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=2,MaxActive=1)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=3,MaxActive=2)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=4,MaxActive=2)
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_45mmM1937GunConstruction'
    RestrictedConstructions(1)=Class'DH_Zis3GunConstruction'
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=25)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=3
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=10,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_UniversalCarrierTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=4,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=21,MaxActive=3)
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckTransport_LL_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=10,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_PantherGTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=5,MaxActive=2)
    VehiclePools(8)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=7,MaxActive=2)
    VehiclePools(10)=(VehicleClass=Class'DH_TigerTank_SnowOne',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_WespeTankWinter',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAssaultLate',Setting=ROLE_Limit,Value=255)
    RoleSettings(1)=(Role=Class'DH_RKKA_SnowEngineerLate',Setting=ROLE_Limit,Value=4)
    RoleSettings(2)=(Role=Class'DH_RKKA_SnowGunnerLate',Setting=ROLE_Limit,Value=3)
    RoleSettings(3)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(4)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=4)
    RoleSettings(5)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_WSSTanker',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(4)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(5)=(Role=Class'DH_RKKA_SnowGunnerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_DP27LateWeapon')
    RoleItems(6)=(Role=Class'DH_RKKA_SnowGunnerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(7)=(Role=Class'DH_RKKA_SnowRadioOperatorLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(8)=(Role=Class'DH_RKKA_SnowRadioOperatorLate',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(9)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(10)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')
    RoleItems(11)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(12)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(13)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(14)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(15)=(Role=Class'DH_WSSAssault_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_ThompsonWeapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(16)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(17)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Grenade,Index=0,Item=Class'DH_GLWeapon')
    RoleItems(18)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(19)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(20)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_C96Weapon')
    RoleItems(21)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(22)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')
    RoleItems(23)=(Role=Class'DH_WSSGreatcoatRifleman_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(24)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_DP27LateWeapon')
    RoleItems(25)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Secondary,Index=1,Item=Class'DH_BHPWeapon')
    RoleItems(26)=(Role=Class'DH_WSSGunner_Snow',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleItems(27)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(28)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(29)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(30)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(31)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=1,Item=Class'DH_ColtM1914Weapon')
    RoleItems(32)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(33)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(34)=(Role=Class'DH_WSSTanker',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(0)=(Role=Class'DH_WSSCombatEngineer_Snow',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(1)=(Role=Class'DH_WSSCombatEngineer_Snow',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(2)=(Role=Class'DH_WSSFireteamLeader_Winter',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(3)=(Role=Class'DH_WSSSquadLeader_Snow',Item="DH_Weapons.DH_PanzerfaustWeapon")
}
