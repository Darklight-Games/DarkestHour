//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_KrivoiRog_Clash.
//==============================================================================

class DHMapData_Armored_KrivoiRog_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Domination'
    // Date (high confidence): Level description: Krivoi Rog, 26th October 1943.
    Year=1943
    Month=10
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="11th Panzer Division"
    AlliesUnitName="18 Tank Corps "
    AxisUnitDescription="“11 Panzer Division had already taken a battering over the previous months, before being grabbed from reserve and thrown in against the power of 5 Guards Tank Army. With a few Tigers in support, the remnants of the Division’s armour had to stem the tide. The few Tigers will be vital to your attack as they can out-range and out-shoot the oncoming Russians. ||Objectives:| |The task is simple – grab hold of the ground, prevent the Bolsheviks taking it back from you and move forward to clear the whole area!”"
    AlliesUnitDescription="“18 Tank Corps had fought the SS to a standstill at Kursk and was a truly battle-hardened unit. Equipped primarily with the old T-34/76, its light tanks long destroyed, it was now supported by the heavy KVs of 36 Guards Heavy Tank Regiment and some SU-76s.||Objectives:||Clear the area of German armour, taking the ground on both sides of the central ridge-line. Do not attempt to face any of the German heavy Tigers directly, but look to pin them down and flank them. Remember that their weakness is their lack of speed!”"

    // --- Round ---
    RoundDuration=60
    NumObjectiveWin=6
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=45
    Season=SEASON_Autumn

    // --- Setup phase ---
    SetupPhaseDuration=20
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIIINTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIIILTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_TigerTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVF1Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(11)=(VehicleClass=Class'DH_KV1ETank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_KV1sTank_Late',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_SU76Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_WillysJeep_SovietRoof',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // --- Roles ---
    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=25)

    // DH_RKKA_TanTelogreikaAntiTankEarly: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_RKKA_TanTelogreikaAntiTankEarly',Setting=ROLE_Limit,Value=4)

    // DH_RKKA_TanTelogreikaAssaultLate: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_RKKA_TanTelogreikaAssaultLate',Setting=ROLE_Limit,Value=6)

    // DH_RKKA_TanTelogreikaEngineerLate: Combat Engineer
    RoleSettings(30)=(Role=Class'DH_RKKA_TanTelogreikaEngineerLate',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_TanTelogreikaSniper: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_TanTelogreikaSniper',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(50)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHAssault: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=4)

    // DH_WHCombatEngineer: Combat Engineer
    RoleSettings(70)=(Role=Class'DH_WHCombatEngineer',Setting=ROLE_Limit,Value=3)

    // DH_WHFireteamLeader: Corporal
    RoleItems(80)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=20)
}
