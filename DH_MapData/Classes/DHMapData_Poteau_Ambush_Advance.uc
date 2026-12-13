//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Poteau_Ambush_Advance.
//==============================================================================

class DHMapData_Poteau_Ambush_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Kampfgruppe Hansen at Poteau.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="Kampfgruppe Hansen, 1. SS-Panzer-Division Leibstandarte SS Adolf Hitler"
    AlliesUnitName="Task Force Mayes, 14th Cavalry Group"
    AxisUnitDescription="In dense fog conditions, Kampfgruppe Hansen of the 1.SS.Pz.Dv. LSSAH has encountered and engaged a task force of the US 14th Cavalry Group along the Poteau-Recht road. Now the surviving US forces have retreated and set up a defensive position in the town itself. Continue the advance and destroy them!"
    AlliesUnitDescription="Our Convoy has been ambushed on the road between Poteau and Recht by SS Panzer Grenadiers and tank destroyers and most of our vehicles have been lost. Fall back to Poteau, regroup and establish a defensive perimeter!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=9
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.49
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=40
    Season=SEASON_Winter
    Weather=WEATHER_Rainy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M45QuadmountGunConstruction'
    RestrictedConstructions(1)=Class'DH_M116GunConstruction'
    RestrictedConstructions(2)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(3)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(4)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(5)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // Allies constructions
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=100
    TeamAddSpawningEnabledTime(1)=20 // Allies.
    PhaseEndReinforcements=(AxisReinforcements=19,AlliesReinforcements=22)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=4,MaxActive=1) // Respawn 5:00.
    VehiclePools(1)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=250.0,MaxSpawns=2,MaxActive=1) // Respawn 4:10.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 45 seconds, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=2,MaxActive=1) // Respawn 3:20.
    VehiclePools(4)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 45 seconds, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=125.0,MaxSpawns=2,MaxActive=1) // Respawn 2:05.
    VehiclePools(7)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=125.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:05.
    VehiclePools(8)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00.

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(10)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(20)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WSSAntiTank_Autumn: Tank Hunter
    RoleItems(30)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleGivenItems(30)=(Role=Class'DH_WSSAntiTank_Autumn',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WSSAssault_Autumn: Assault Trooper
    RoleSettings(40)=(Role=Class'DH_WSSAssault_Autumn',Setting=ROLE_Limit,Value=4)

    // DH_WSSFireteamLeader_Autumn: Corporal
    RoleItems(50)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(51)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')

    // DH_WSSGunner_Autumn: Machine-Gunner
    RoleSettings(60)=(Role=Class'DH_WSSGunner_Autumn',Setting=ROLE_Limit,Value=3)

    // DH_WSSSquadLeader_Autumn: Sergeant
    RoleItems(70)=(Role=Class'DH_WSSSquadLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSTanker: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
}
