//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hedgerow_Hell_Advance.
//==============================================================================

class DHMapData_Hedgerow_Hell_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (low confidence): Level description: "1944 - Normandy Bocage Country"; month guessed.
    Year=1944
    Month=7
    AxisUnitName="352nd Infantry Division"
    AlliesUnitName="29th Infantry Division"
    AxisUnitDescription="German 352nd ID"
    AlliesUnitDescription="US 29th Infantry Division, 175th Regiment supported by the 747th Tank Battalion"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.51
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=85
    Weather=WEATHER_Rainy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=6)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=7)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flakvierling38GunConstruction',Limit=-1,MaxActive=1)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=3,MaxActive=1)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=3)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=5)
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=3)
    RestrictedConstructions(0)=Class'DH_M116GunConstruction'
    RestrictedConstructions(1)=Class'DH_Flak38GunConstruction'
    SetupPhaseDuration=180
    SpawningEnabledTime=50
    PhaseEndReinforcements=(AxisReinforcements=34,AlliesReinforcements=30)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=500.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=500.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(Tag=sdkfz25,VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(7)=(Tag=Tiger,VehicleClass=Class'DH_WolverineTank_Early',RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(Tag=stg,VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',RespawnTime=130.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(9)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_CamoTwo',RespawnTime=200.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=140.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(Tag=wirbel,VehicleClass=Class'DH_Sdkfz2341ArmoredCar',RespawnTime=350.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(Tag=stuartt,VehicleClass=Class'DH_StuartTank',RespawnTime=135.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_PanzerIIINTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(Tag=unlockPriest,VehicleClass=Class'DH_M7Priest',RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // DH_USAntiTank29th: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank29th',Setting=ROLE_Limit,Value=2)

    // DH_USCorporal29th: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporal29th',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporal29th',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporal29th',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(12)=(Role=Class'DH_USCorporal29th',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_USEngineer29th: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineer29th',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USPlatoonMG29th: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_USPlatoonMG29th',Setting=ROLE_Limit,Value=2)

    // DH_USRadioOperator29th: Radio Operator
    RoleItems(40)=(Role=Class'DH_USRadioOperator29th',Slot=SLOT_Primary,Index=2,Item=Class'DH_SpringfieldA1Weapon')

    // DH_USSergeant29th: Sergeant
    RoleSettings(50)=(Role=Class'DH_USSergeant29th',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_USSergeant29th',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon')

    // DH_USSniper29th: Sniper
    RoleGivenItems(60)=(Role=Class'DH_USSniper29th',Item="DH_Equipment.DHBinocularsItemAllied")

    // DH_USSquadMG29th: Light Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_USSquadMG29th',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_USSquadMG29th',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)
    RoleItems(80)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHAntiTank: Tank Hunter
    RoleItems(90)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(90)=(Role=Class'DH_WHAntiTank',Item="DH_weapons.DH_PanzerschreckWeapon_Camo")

    // DH_WHAntiTank (instance 1): Tank Hunter
    RoleItems(100)=(Role=Class'DH_WHAntiTank',Instance=1,Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(100)=(Role=Class'DH_WHAntiTank',Instance=1,Item="DH_weapons.DH_PanzerFaustWeapon")

    // DH_WHCombatEngineerC: Combat Engineer
    RoleGivenItems(110)=(Role=Class'DH_WHCombatEngineerC',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(111)=(Role=Class'DH_WHCombatEngineerC',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHFireteamLeader: Corporal
    RoleSettings(120)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(120)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(130)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)

    // DH_WHMarksman: Marksman
    RoleItems(140)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(140)=(Role=Class'DH_WHMarksman',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeader: Sergeant
    RoleSettings(150)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)

    // DH_WHTanker: Tank Crewman
    RoleItems(160)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(161)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
