//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Caen_Advance.
//==============================================================================

class DHMapData_Caen_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: July 9, 1944, Caen.
    Year=1944
    Month=7
    AlliedNation=NATION_Canada

    // --- Briefing ---
    AxisUnitName="12th SS Hitlerjugend"
    AlliesUnitName="3rd Canadian Infantry"
    AxisUnitDescription="Anglo-American bombing has reduced the greater part of our defensive area to a mass of individual strongpoints against their infantry advance. They must be prevented at all cost from securing the bridgeheads at the canal by using all the firepower at our disposal.||If forward positions fail, withdrawal to a final defensive point near the abbatoirs is recommended to stave off their final advance."
    AlliesUnitDescription="Relentless bombing has crushed any organized German resistance in Caen, reducing the area into a warren of individual defensive positions.  The enemy is resilient and will harrass us at every turn so speed and thoroughness will be the key to keeping the momentum of this advance.||Our only chance to secure the bridgeheads at the river Orne is to push the Germans out of this sector and across the canal, where a concentration of resistance is expected near the abbatoirs in the Vaucelles district."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=12
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.55

    // --- Environment ---
    TempFahrenheit=75

    // --- Constructions ---
    TeamConstructionLoadoutClasses(1)=Class'DHConstructionLoadout_Britain' // Allies.
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DH_Pak43ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=3,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=110
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=23)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(1)=(Tag=sdkfz,VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',RespawnTime=500.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 8:20, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_GermanCarrierTransport',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // Allies vehicles
    VehiclePools(3)=(Tag=Cromwell,VehicleClass=Class'DH_CromwellTank',RespawnTime=150.0,MaxSpawns=255,MaxActive=2) // Respawn 2:30, unlimited spawns.
    VehiclePools(4)=(Tag=Sherman,VehicleClass=Class'DH_ShermanTank_British',RespawnTime=120.0,MaxSpawns=10,MaxActive=1) // Respawn 2:00.
    VehiclePools(5)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=380.0,MaxSpawns=2,MaxActive=1) // Respawn 6:20.
    VehiclePools(6)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 4:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 50 seconds, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz251Transport_Allies',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // --- Roles ---
    // DH_12thSSAntiTank: Tank Hunter
    RoleItems(0)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(1)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(2)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_12thSSAntiTank',Item="DH_Weapons.DH_PanzerschreckWeapon")

    // DH_12thSSAssault: Assault Trooper
    RoleItems(10)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_12thSSFireteamLeader: Corporal
    RoleSettings(20)=(Role=Class'DH_12thSSFireteamLeader',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(20)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleGivenItems(20)=(Role=Class'DH_12thSSFireteamLeader',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_12thSSMarksman: Marksman
    RoleItems(30)=(Role=Class'DH_12thSSMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'SVT40AmmoPouch')

    // DH_12thSSSniper: Sniper
    RoleItems(40)=(Role=Class'DH_12thSSSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_12thSSSquadLeader: Sergeant
    RoleGivenItems(50)=(Role=Class'DH_12thSSSquadLeader',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_CanadianAntiTankRoyalNewBrunswicks: Tank Hunter
    RoleSettings(60)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_CanadianLanceCorporalRoyalNewBrunswicks: Lance Corporal
    RoleItems(70)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_CanadianSergeantRoyalNewBrunswicks: Corporal
    RoleItems(80)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIICWeapon')

    // DH_CanadianSniperRoyalNewBrunswicks: Sniper
    RoleSettings(90)=(Role=Class'DH_CanadianSniperRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)

    // DH_CanadianSquadMGRoyalNewBrunswicks: Light Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_CanadianSquadMGRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_CanadianSquadMGRoyalNewBrunswicks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
}
