//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Carpiquet_Airfield_Advance.
//==============================================================================

class DHMapData_Carpiquet_Airfield_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): Royal Winnipeg Rifles at Carpiquet: Operation Windsor.
    Year=1944
    Month=7
    AxisUnitName="I. Battalion, SS-Panzergrenadier Regiment 26 supported by Flakabteilung 12 and tanks of the Panzerregiment 12"
    AlliesUnitName="Royal Winnipeg Rifles supported by tanks of the Canadian 10th Armoured Regiment (The Fort Garry Horse)"
    AxisUnitDescription="Your task is to hold the Carpiquet Airfield at all costs. A company of Panthers is being held in reserve should the enemy begin to break through. Some fire support is available and though we are lacking in AT weaponry, heavy Flak guns are at your disposal should you wish to employ them."
    AlliesUnitDescription="Your task is to capture the Carpiquet Airfield. The Germans are well entrenched and well equipped, but you will have an advantage in manpower, tank and fire support to clear the way."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.54
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    AttritionRateCurve=(Points=((InVal=0.0,OutVal=0.0)))
    TeamConstructionLoadoutClasses(1)=Class'DHConstructionLoadout_Britain'
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=4,MaxActive=2)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_ML3InchMortarConstruction',Limit=3,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=3,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(4)=Class'DH_Pak36ATGunConstruction'
    SetupPhaseDuration=180
    SpawningEnabledTime=80
    PhaseEndReinforcements=(AxisReinforcements=25,AlliesReinforcements=27)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=4
    VehiclePools(0)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=100.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(5)=(Tag=Panther,VehicleClass=Class'DH_ShermanFireflyTank',RespawnTime=200.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz105Transport_Camo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVHTank_CamoTwo',bIsInitiallyActive=true,InitialSpawnTimer=120,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(11)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_CamoThree',RespawnTime=240.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(12)=(VehicleClass=Class'DH_ChurchillMkVIITank',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=2,MaxActive=1)

    // DH_12thSSAntiTank: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_12thSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_12thSSAntiTank',Item="DH_Weapons.DH_GLWeapon")
    RoleGivenItems(1)=(Role=Class'DH_12thSSAntiTank',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_12thSSAssault: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_12thSSAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_12thSSFireteamLeader: Corporal
    RoleSettings(20)=(Role=Class'DH_12thSSFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_12thSSGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_12thSSGunner',Setting=ROLE_Limit,Value=3)

    // DH_12thSSMarksman: Marksman
    RoleItems(40)=(Role=Class'DH_12thSSMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_12thSSSquadLeader: Sergeant
    RoleSettings(50)=(Role=Class'DH_12thSSSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(51)=(Role=Class'DH_12thSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_CanadianAntiTankRoyalNewBrunswicks: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)

    // DH_CanadianLanceCorporalRoyalNewBrunswicks: Lance Corporal
    RoleSettings(70)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianRadioOperatorRoyalNewBrunswicks: Radio Operator
    RoleItems(80)=(Role=Class'DH_CanadianRadioOperatorRoyalNewBrunswicks',Slot=SLOT_Grenade,Index=0,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_CanadianSergeantRoyalNewBrunswicks: Corporal
    RoleSettings(90)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkIIWeapon')
    RoleItems(91)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_CanadianSquadMGRoyalNewBrunswicks: Light Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_CanadianSquadMGRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_CanadianSquadMGRoyalNewBrunswicks',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_CanadianTanker1stHussars: Tank Crewman
    RoleSettings(110)=(Role=Class'DH_CanadianTanker1stHussars',Setting=ROLE_Limit,Value=4)

    // DH_WSSTanker: Tank Crewman
    RoleSettings(120)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
}
