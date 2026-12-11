//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Celles_Clash.
//==============================================================================

class DHMapData_Armored_Celles_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Celles: 2nd Panzer vs US 2nd Armored at Christmas 1944.
    Year=1944
    Month=12
    AxisUnitName="2nd Panzer Division"
    AlliesUnitName="2nd Armored Division"
    AxisUnitDescription="Elements of 2nd Panzer Division"
    AlliesUnitDescription="Elements of the 2nd Armored Division"
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    RoundDuration=50
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    SpawningEnabledTime=10
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVGLateTank_SnowOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255,bIgnoreMaxTeamVehicles=true)
}
