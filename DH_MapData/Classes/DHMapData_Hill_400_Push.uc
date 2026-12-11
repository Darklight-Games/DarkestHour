//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hill_400_Push.
//==============================================================================

class DHMapData_Hill_400_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): Level description: 30 November 1944.
    Year=1944
    Month=11
    AxisUnitName="GrenRgt 1044, 2nd Bn GrenRgt 980"
    AlliesUnitName="2nd Ranger Batallion; D and F Companies"
    AxisUnitDescription="Enemy movement has been detected in Bergstein with the intent of circling and capturing this hill.  Defend this vital artillery observation position at all costs.  Retreat is not an option."
    AlliesUnitDescription="30 November 1944||To: 2nd Ranger Battalion||From: CO/28th Infantry Regiment||“The batallion is to move to Bergstein with the mission of securing the town and taking the hill to the east.”"
    AxisReinforcementInterval=21
    AlliesReinforcementInterval=10
    RoundDuration=45
    TempFahrenheit=40
    Season=SEASON_Autumn
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1)
}
