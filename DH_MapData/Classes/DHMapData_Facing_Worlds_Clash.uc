//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Facing_Worlds_Clash.
//==============================================================================

class DHMapData_Facing_Worlds_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Defence'
    AxisUnitName="Nazis from the Moon"
    AlliesUnitName="League of Nations 355th Special Space Brigade"
    AxisUnitDescription="Axis"
    AlliesUnitDescription=""
    AxisReinforcementInterval=1
    AlliesReinforcementInterval=1
    RoundDuration=0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=-50
    SetupPhaseDuration=0
    SpawningEnabledTime=0
    PhaseEndReinforcements=(AxisReinforcements=14,AlliesReinforcements=14)
    VehiclePools(0)=(VehicleClass=Class'DH_JagdtigerTank',bIsInitiallyActive=true,InitialSpawnTimer=1,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_Marder3MDestroyer_SnowSolidWhite',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
}
