//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Kriegstadt_Push_USA.
//==============================================================================

class DHMapData_Kriegstadt_Push_USA extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (confirmed confidence): Confirmed by lead leveler: Berlin, around the Moltke Bridge.
    Year=1945
    Month=4
    AxisUnitName="11.SS Division & XVIII Panzergrenadier Div."
    AlliesUnitName="29th Infantry Division, supported by the 4th AD"
    AxisUnitDescription="Defend Kriegstadt"
    AlliesUnitDescription="Assault Kriegstadt"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=15
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=35.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=57
    SetupPhaseDuration=75
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=UnlockPz4,VehicleClass=Class'DH_PanzerIVJTank',RespawnTime=90.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(3)=(Tag=UnlockStug,VehicleClass=Class'DH_Stug3GDestroyer_Late',MaxSpawns=1,MaxActive=1)
    VehiclePools(4)=(Tag=UnlockPanther,VehicleClass=Class'DH_PantherGTank_CamoThree',MaxSpawns=1,MaxActive=1)
    VehiclePools(5)=(Tag=UnlockHT,VehicleClass=Class'DH_M3A1HalftrackTransport',MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
}
