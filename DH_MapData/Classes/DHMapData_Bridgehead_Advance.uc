//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Bridgehead_Advance.
//==============================================================================

class DHMapData_Bridgehead_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Canada
    // Date (high confidence): Level description: February 1945, North Rhine River (fictional, loosely Operation Plunder).
    Year=1945
    Month=2
    AxisUnitName="Fallschirmjäger and Panzer Division"
    AlliesUnitName="British and Canadian Forces"
    AxisUnitDescription="Fallschirmjäger and Panzer forces must repel the Allied assault. Hold the bridges long enough to be rigged and demolished. Use the choke points to your advantage. Panzers stick together, separating will result in getting flanked."
    AlliesUnitDescription="British and Canadian forces must move quickly and secure two bridges forming a bridgehead to eradicate Fallschirmjäger and Panzer occupation. Bridges can be rigged for demolition and if not captured in time will be destroyed failing your operation. To break through at choke points, use artillery and smoke. Avoid long distant armor battles and flank heavier armor."
    AxisReinforcementInterval=22
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=40
    Season=SEASON_Spring
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Canada',Limit=-1,MaxActive=18)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=10)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=3,MaxActive=1)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=3,MaxActive=3)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Flakvierling38GunConstruction',Limit=3,MaxActive=1)
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_6PounderGunConstruction',Limit=-1,MaxActive=6)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_17PounderGunConstruction',Limit=-1,MaxActive=4)
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_Bofors40mmGunConstruction',Limit=-1,MaxActive=2)
    Constructions(11)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=3,MaxActive=2)
    Constructions(12)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(13)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=4,MaxActive=2)
    Constructions(14)=(TeamIndex=1,ConstructionClass=Class'DH_ML3InchMortarConstruction',Limit=4,MaxActive=2)
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=43,AlliesReinforcements=41)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=5
    VehiclePools(0)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=8,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(Tag=JagdPantherPool,VehicleClass=Class'DH_JagdpantherTank_ArdennesOne',RespawnTime=500.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(5)=(Tag=PantherPool,VehicleClass=Class'DH_PantherGTank_ArdennesTwo',RespawnTime=180.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(8)=(VehicleClass=Class'DH_Cromwell6PdrTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(9)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(10)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=220.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_Cromwell95mmTank',bIsInitiallyActive=true,RespawnTime=250.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(16)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(17)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(18)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(19)=(Tag=churchill,VehicleClass=Class'DH_ChurchillMkVIITank',RespawnTime=300.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(20)=(VehicleClass=Class'DH_OpelBlitzTransport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(21)=(VehicleClass=Class'DH_GMCTruckTransport_LL',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(22)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=500.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(23)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(24)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(25)=(VehicleClass=Class'DH_WespeTankCamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=5)

    // DH_CanadianAntiTankRoyalNewBrunswicks: Tank Hunter
    RoleSettings(10)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=Class'DH_StenMkIIIWeapon')

    // DH_CanadianEngineerRoyalNewBrunswicks: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_CanadianEngineerRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianLanceCorporalRoyalNewBrunswicks: Lance Corporal
    RoleSettings(30)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianRadioOperatorRoyalNewBrunswicks: Radio Operator
    RoleSettings(40)=(Role=Class'DH_CanadianRadioOperatorRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_CanadianRadioOperatorRoyalNewBrunswicks',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_CanadianSergeantRoyalNewBrunswicks: Corporal
    RoleSettings(50)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIIWeapon')

    // DH_CanadianSniperRoyalNewBrunswicks: Sniper
    RoleSettings(60)=(Role=Class'DH_CanadianSniperRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)

    // DH_CanadianSquadMGRoyalNewBrunswicks: Light Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_CanadianSquadMGRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_FJ45AntiTank: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_FJ45AntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_FJ45AntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(81)=(Role=Class'DH_FJ45AntiTank',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(82)=(Role=Class'DH_FJ45AntiTank',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleGivenItems(80)=(Role=Class'DH_FJ45AntiTank',Item="DH_Weapons.DH_PanzerschreckWeapon")

    // DH_FJ45Assault: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_FJ45Assault',Setting=ROLE_Limit,Value=2)
    RoleItems(90)=(Role=Class'DH_FJ45Assault',Slot=SLOT_Primary,Index=1,Item=Class'DH_FG42Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_FJ45FireteamLeader: Corporal
    RoleSettings(100)=(Role=Class'DH_FJ45FireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_FJ45FireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(101)=(Role=Class'DH_FJ45FireteamLeader',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_FJ45Gunner: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_FJ45Gunner',Setting=ROLE_Limit,Value=3)

    // DH_FJ45Marksman: Marksman
    RoleItems(120)=(Role=Class'DH_FJ45Marksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_FJ45Radioman: Radio Operator
    RoleItems(130)=(Role=Class'DH_FJ45Radioman',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_FJ45Rifleman: Rifleman
    RoleSettings(140)=(Role=Class'DH_FJ45Rifleman',Setting=ROLE_Limit,Value=6)

    // DH_FJ45SquadLeader: Sergeant
    RoleSettings(150)=(Role=Class'DH_FJ45SquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(150)=(Role=Class'DH_FJ45SquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_FG42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(150)=(Role=Class'DH_FJ45SquadLeader',Item="DH_Equipment.DHBinocularsItemGerman")
}
