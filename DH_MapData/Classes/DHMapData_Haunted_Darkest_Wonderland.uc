//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Darkest_Wonderland.
//==============================================================================

class DHMapData_Haunted_Darkest_Wonderland extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    AxisUnitName="Subterranean spirits"
    AlliesUnitName="Undefined Aliens"
    AxisUnitDescription="Whose eyes are those eyes?"
    AlliesUnitDescription="...In their annoying UFOs!"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=15
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=48
    Season=SEASON_Spring
    SetupPhaseDuration=20
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=35,AlliesReinforcements=32)
    MaxTeamVehicles(0)=9
    MaxTeamVehicles(1)=9
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=5)
    VehiclePools(1)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=9)
    VehiclePools(2)=(VehicleClass=Class'DH_WillysJeep_AirborneRoof',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=5)
    VehiclePools(3)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=3)
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=4)
}
