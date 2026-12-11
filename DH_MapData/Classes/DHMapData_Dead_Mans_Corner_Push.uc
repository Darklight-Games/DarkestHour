//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Dead_Man's_Corner_Push.
//==============================================================================

class DHMapData_Dead_Mans_Corner_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_ExtraSmall
    // Date (medium confidence): Dead Man's Corner near Carentan; no units named.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=15
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=8
    AlliesToAxisRatio=0.55

    // --- Environment ---
    TempFahrenheit=78

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Allies vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1) // Respawn 1:30.
}
