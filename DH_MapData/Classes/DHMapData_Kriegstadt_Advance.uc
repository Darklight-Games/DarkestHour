//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kriegstadt_Advance.
//==============================================================================

class DHMapData_Kriegstadt_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (confirmed confidence): Confirmed by lead leveler: Berlin, around the Moltke Bridge.
    Year=1945
    Month=4
    AxisUnitName="11.SS Division, XVIII Panzergrenadier Div. and Volkssturm elements"
    AlliesUnitName="12th Army, RKKA"
    AxisUnitDescription="Defend Kriegstadt"
    AlliesUnitDescription="Assault Kriegstadt"
    AxisReinforcementInterval=40
    AlliesReinforcementInterval=15
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=30.0
    BaseMunitionPercentages(1)=65.0
    TempFahrenheit=48
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=6,MaxActive=3)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=4,MaxActive=2)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(3)=Class'DH_Granatwerfer34MortarConstruction'
    SetupPhaseDuration=110
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=28)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_T3485Tank_Berlin',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(3)=(Tag=UnlockPanther,VehicleClass=Class'DH_PantherGTank_CamoThree',RespawnTime=60.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_IS2Tank_Berlin',bIsInitiallyActive=true,RespawnTime=280.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_ISU152Destroyer_Berlin',bIsInitiallyActive=true,RespawnTime=280.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(6)=(Tag=UnlockTiger,VehicleClass=Class'DH_TigerTank_CamoOne',RespawnTime=10.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Berlin',bIsInitiallyActive=true,RespawnTime=260.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_HetzerDestroyer_Berlin',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_SU76Destroyer_Berlin',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(12)=(Tag=awardlogi,VehicleClass=Class'DH_ZiS5vTruckSupport',RespawnTime=80.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_PanzerIVJTank',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(15)=(VehicleClass=Class'DH_OpelBlitzSupport_Dunkelgelb',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=8)
    RoleSettings(3)=(Role=Class'DH_RKKA_StandardEngineerLate',Setting=ROLE_Limit,Value=4)
    RoleSettings(4)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(6)=(Role=Class'DH_VSRifleman',Setting=ROLE_Limit,Value=3)
    RoleSettings(7)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=10)
    RoleSettings(8)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleSettings(9)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_LWGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_C96Weapon')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895Weapon')
    RoleItems(2)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')
    RoleItems(3)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P38Weapon')
    RoleItems(4)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')
    RoleItems(5)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(6)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon')
    RoleItems(7)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')
    RoleItems(8)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(9)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(10)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon')
    RoleItems(12)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895Weapon')
    RoleItems(13)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_RPG43GrenadeWeapon')
    RoleItems(14)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Secondary,Index=2,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleItems(15)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Grenade,Index=0,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(16)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(17)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(18)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')
    RoleItems(19)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(20)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(21)=(Role=Class'DH_VSGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(22)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(23)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(24)=(Role=Class'DH_VSRifleman',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(25)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(26)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(27)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_StandardEngineerLate',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(1)=(Role=Class'DH_RKKA_StandardEngineerLate',Item="dh_weapons.DH_satchelcharge10lb10sweapon")
    RoleGivenItems(2)=(Role=Class'DH_WHAntiTankC',Item="DH_weapons.DH_PanzerschreckWeapon")
    RoleGivenItems(3)=(Role=Class'DH_WHAntiTankC',Item="DH_Weapons.DH_GLWeapon")
}
