//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Cheneux_Push.
//==============================================================================

class DHMapData_Cheneux_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): Description dates December 18 1944.
    Year=1944
    Month=12
    AxisUnitName="1.SS, Leibstandarte, KG Peiper, assisted by 1 company of Fallschirmjäger from FJr 6, regiment 3"
    AlliesUnitName="30th ID, 119th regiment, 3rd battalion, Major McCown."
    AxisUnitDescription="December 18, 1944. While the bulk of our KG is attacking La Gleize, a smaller detachment has been directed towards Cheneux, our mission is to take the bridge at all costs, and chase the Amerikaners out of the village. Failure is not an option!"
    AlliesUnitDescription="December 18, 1944. The German forces are attacking La Gleize this very moment, aircraft reconnaisance reported that a column of German soldiers and vehicles are heading our way. We must hold Cheneux and it's precious bridge at all costs!"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=5
    AlliesToAxisRatio=0.45
    TempFahrenheit=18
    Season=SEASON_Winter
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_StuH42Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=3,MaxActive=255)
    VehiclePools(1)=(VehicleClass=Class'DH_M7Priest_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=255)
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=3,MaxActive=255)
    VehiclePools(3)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=2,MaxActive=255)
}
