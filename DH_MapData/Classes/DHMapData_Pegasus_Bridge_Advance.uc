//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pegasus_Bridge_Advance.
//==============================================================================

class DHMapData_Pegasus_Bridge_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Pegasus Bridge: D-Day.
    Year=1944
    Month=6
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="736. Grenadierregiment, 716. Infanterie-Division"
    AlliesUnitName=" 'D' Company, 2nd (Airborne) Battalion, Oxfordshire and Buckinghamshire Light Infantry, 6th Airlanding Brigade, 6th Airborne Division"
    AxisUnitDescription="Our objective is to hold the Caen canal bridge at all costs. The invasion is imminenent and this bridge is one of the most critical points in Normandy! If the Allies are allowed to capture it, then they will have a clear path to breakout from the beaches. Furthermore, our forces being held in reserve inland will have no route for a counter attack."
    AlliesUnitDescription="Our objective is to capture the vital road bridge over the Caen canal intact. Taking the bridge will be  crucial to ensuring the breakout of our landing forces at Sword beach and preventing the Germans from sending any reinforcements. Once secured, do everything you can to stop any German counter attacks. Hold until relieved!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=7
    AxisReinforcementInterval=40
    AlliesReinforcementInterval=5
    AlliesToAxisRatio=0.53
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.
    DangerZoneNeutral=255
    DangerZoneBalance=55

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(1)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_Granatwerfer34MortarConstruction'
    RestrictedConstructions(5)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(6)=Class'DHConstruction_SupplyCache'
    RestrictedConstructions(7)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(8)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=90
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=23)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=UnlockLogi,VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',RespawnTime=120.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.
    VehiclePools(1)=(Tag=UnlockHalftrack,VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',MaxSpawns=1,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // --- Roles ---
    // DH_BritishAntiTankOx_Bucks: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_BritishEngineerOx_Bucks: Combat Engineer
    RoleItems(10)=(Role=Class'DH_BritishEngineerOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleGivenItems(10)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(11)=(Role=Class'DH_BritishEngineerOx_Bucks',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_BritishLanceCorporalOx_Bucks: Lance Corporal
    RoleSettings(20)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(21)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_BritishMortarmanOx_Bucks: Mortar Operator
    RoleSettings(30)=(Role=Class'DH_BritishMortarmanOx_Bucks',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_BritishMortarmanOx_Bucks',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(31)=(Role=Class'DH_BritishMortarmanOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_BritishRiflemanOx_Bucks: Rifleman
    RoleItems(40)=(Role=Class'DH_BritishRiflemanOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_BritishSergeantOx_Bucks: Corporal
    RoleSettings(50)=(Role=Class'DH_BritishSergeantOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkVWeapon')
    RoleItems(51)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_BritishSniperOx_Bucks: Sniper
    RoleSettings(60)=(Role=Class'DH_BritishSniperOx_Bucks',Setting=ROLE_Limit,Value=2)

    // DH_BritishSquadMGOx_Bucks: Light Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_BritishSquadMGOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_WHAssault: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=1)

    // DH_WHFireteamLeader: Corporal
    RoleSettings(90)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')
    RoleItems(91)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=1,Item=Class'DH_C96Weapon')
    RoleItems(92)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleItems(93)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleItems(100)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(101)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHSquadLeader: Sergeant
    RoleSettings(110)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon')
}
