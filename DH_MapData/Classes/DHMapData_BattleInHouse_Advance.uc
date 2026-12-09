//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-BattleInHouse_Advance.
//==============================================================================

class DHMapData_BattleInHouse_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Advance'

    // --- Briefing ---
    AxisUnitName="German toy soldiers"
    AlliesUnitName="US toy soldiers"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=15

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=20,AlliesReinforcements=20)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIILTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_HetzerDestroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzTransport_NoTarp',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz105TransportArmored',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(9)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_JacksonTank_Early',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // --- Roles ---
    // DH_USAntiTank29th: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank29th',Setting=ROLE_Limit,Value=2)

    // DH_USEngineer29th: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineer29th',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USSniper29th: Sniper
    RoleSettings(20)=(Role=Class'DH_USSniper29th',Setting=ROLE_Limit,Value=2)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(30)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=6)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(40)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)

    // DH_WHArtilleryGunner: Artillery Gunner
    RoleSettings(50)=(Role=Class'DH_WHArtilleryGunner',Setting=ROLE_Limit,Value=6)

    // DH_WHAssault: Assault Trooper
    RoleItems(60)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
}
