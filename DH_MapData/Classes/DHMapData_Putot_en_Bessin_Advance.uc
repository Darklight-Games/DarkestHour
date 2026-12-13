//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Putot-en-Bessin_Advance.
//==============================================================================

class DHMapData_Putot_en_Bessin_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 12th SS vs Royal Winnipeg Rifles at Putot.
    Year=1944
    Month=6
    AlliedNation=NATION_Canada

    // --- Briefing ---
    AxisUnitName="12th SS"
    AlliesUnitName="Royal Winnipeg Rifles"
    AxisUnitDescription="My young Soldiers, the Führer and the Reich needs you. You need to break through Putot-En-Bessin and push back the invasion toward the sea! Cap the town and break into the defensive positions surrounding the village. Expect some resistance points from newly arrived Canadian forces and support from their HQ in the north, that we just spotted. Use the just arrived tanks to eliminate the enemy out of Putot!"
    AlliesUnitDescription=" Hold up! Hold the railway, village and fields! The relief of 24th Lancer Tanks is coming. Make them pay every inch! Hold the railway, the town and the fields around and if you can't hold the line, fall back to the mansion area but not more! Our HQ is just build up in the north of Putot. If you hold, relief will come later. If the line breaks, the enemy force will have breach our defensive perimeter and will menace the beaches."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.48

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_17PounderGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=3,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // Allies constructions
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M116GunConstruction',Limit=3,MaxActive=1)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Canada',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_6PounderGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=21,AlliesReinforcements=28)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIILTank_Camo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_KubelwagenCar_SS',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(4)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_BrenCarrierTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckTransport_LL',bIsInitiallyActive=true,RespawnTime=240.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 4:00, unlimited spawns.

    // --- Roles ---
    // DH_12thSSAntiTank: Tank Hunter
    RoleItems(0)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_12thSSAntiTank',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_12thSSAntiTank',Item="DH_Weapons.DH_PanzerschreckWeapon")

    // DH_12thSSAssault: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_12thSSAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_12thSSAssault',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(10)=(Role=Class'DH_12thSSAssault',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_12thSSFireteamLeader: Corporal
    RoleSettings(20)=(Role=Class'DH_12thSSFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_12thSSGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_12thSSGunner',Setting=ROLE_Limit,Value=3)

    // DH_12thSSMarksman: Marksman
    RoleSettings(40)=(Role=Class'DH_12thSSMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(40)=(Role=Class'DH_12thSSMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(40)=(Role=Class'DH_12thSSMarksman',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_12thSSRadioman: Radio Operator
    RoleItems(50)=(Role=Class'DH_12thSSRadioman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_NebelGranate39Weapon')

    // DH_12thSSSniper: Sniper
    RoleSettings(60)=(Role=Class'DH_12thSSSniper',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(60)=(Role=Class'DH_12thSSSniper',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_12thSSSquadLeader: Sergeant
    RoleSettings(70)=(Role=Class'DH_12thSSSquadLeader',Setting=ROLE_Limit,Value=3)

    // DH_CanadianAntiTankRoyalNewBrunswicks: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIIIWeapon')
    RoleItems(81)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_CanadianLanceCorporalRoyalNewBrunswicks: Lance Corporal
    RoleSettings(90)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Slot=SLOT_Primary,Index=1,Item=Class'DH_StenMkIIIWeapon')
    RoleItems(91)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=Class'DH_EnfieldNo4Weapon')

    // DH_CanadianSergeantRoyalNewBrunswicks: Corporal
    RoleSettings(100)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_50rndWeapon')

    // DH_CanadianSniperRoyalNewBrunswicks: Sniper
    RoleSettings(110)=(Role=Class'DH_CanadianSniperRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)

    // DH_CanadianSquadMGRoyalNewBrunswicks: Light Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_CanadianSquadMGRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_WSSTanker: Tank Crewman
    RoleSettings(130)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(130)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
