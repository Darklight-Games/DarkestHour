//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Les_Champs_de_Losque_Advance.
//==============================================================================

class DHMapData_Les_Champs_de_Losque_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: fifth day of Operation Cobra, 29 July.
    Year=1944
    Month=7
    AxisUnitName="Kampfgruppe Scholze / Panzer-Lehr-Division accompanied by some Fallschirmjägers"
    AlliesUnitName="Combat Command B, 3rd Armored Division accompanied by 18th Infantry Regiment and the 1st Infantry Division"
    AxisUnitDescription="For two days, no relief for our units. Between untimely allied bombardments and incessant waves of armoured vehicles, the morale starts to weaken. Today, a hard fight is coming. The scouts of the Fallschirmjägers have seen this morning at dawn a grouping of allied armored vehicles. They are located about 1 kilometer north-east of the olivette. Our objective is  to ambush them near the farm. We must block them at all costs!||"
    AlliesUnitDescription="Since the beginning of the week, the losses have been numerous. Many losses in men and materials are to be deplored. In spite of the support of our artillery and air force, the enemy is still fighting fiercely, nothing stops them. Crossing a hedge is like Russian roulette. We don't have much time left to make the junction with group B. For this we will make a direct breakthrough to the south of Champs-de-Losque. In spite of the high enemy concentration, the taking of the wood is now strategic, its high slope will allow us a better visual recognition of the next hedges. "
    AxisReinforcementInterval=17
    AlliesReinforcementInterval=12
    RoundDuration=0
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=60
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=4,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=3,MaxActive=1)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_Pak38ATGunConstruction'
    SetupPhaseDuration=140
    SpawningEnabledTime=40
    PhaseEndReinforcements=(AxisReinforcements=29,AlliesReinforcements=26)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(1)=(Tag=Jadgpanzer,VehicleClass=Class'DH_JagdpanzerIVL70Destroyer',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(2)=(Tag=Panzer,VehicleClass=Class'DH_PanzerIVHTank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=5,MaxActive=2)
    VehiclePools(3)=(Tag=opel,VehicleClass=Class'DH_OpelBlitzSupport_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(Tag=opel,VehicleClass=Class'DH_OpelBlitzTransport_CamoTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(Tag=Sdkfz,VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(Tag=kubel,VehicleClass=Class'DH_KubelwagenCar_SS',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(Tag=m1a1,VehicleClass=Class'DH_ShermanTankA_M4A176W_Camo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(8)=(Tag=stummel,VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=10,MaxActive=2)
    VehiclePools(11)=(VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=10,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=10,MaxActive=1)
    VehiclePools(13)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_WillysJeep_Roof',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(Tag=truckgmc,VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(18)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=10,MaxActive=1)
    VehiclePools(19)=(Tag=wespe,VehicleClass=Class'DH_WespeTank',RespawnTime=30.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_FJ45Marksman',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_FJ45Rifleman',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_USPlatoonMG1st',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_USSquadMG1st',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_FJ45Marksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(1)=(Role=Class'DH_FJ45Rifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(2)=(Role=Class'DH_FJ45Rifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_FG42Weapon')
    RoleItems(3)=(Role=Class'DH_FJ45Sniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(4)=(Role=Class'DH_FJ45Sniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_FG42ScopedWeapon')
    RoleItems(5)=(Role=Class'DH_FJ45Sniper',Slot=SLOT_Secondary,Index=2,Item=Class'DH_BHPWeapon')
    RoleItems(6)=(Role=Class'DH_PzLehrFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(7)=(Role=Class'DH_PzLehrFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(8)=(Role=Class'DH_PzLehrGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ColtM1914Weapon')
    RoleItems(9)=(Role=Class'DH_PzLehrTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(10)=(Role=Class'DH_USRifleman1st',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Amount=2,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USSergeant1st',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon',Amount=2)
    RoleGivenItems(0)=(Role=Class'DH_FJ45Sniper',Item="DH_Equipment.DHBinocularsItemGerman")
    RoleGivenItems(1)=(Role=Class'DH_PzLehrSquadLeader',Item="DH_Weapons.DH_PanzerfaustWeapon")
}
