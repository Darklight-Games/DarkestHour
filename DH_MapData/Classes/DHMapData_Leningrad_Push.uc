//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Leningrad_Push.
//==============================================================================

class DHMapData_Leningrad_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Operation Nordlicht, Nevsky Prospect, January 1942 (fictional).
    Year=1942
    Month=1
    AxisUnitName="170th Infantry Division, Eleventh Army"
    AlliesUnitName="The people of Leningrad"
    AxisUnitDescription="For months your unit has been entrenched in vicious street fighting within the city of Leningrad. It seems that for every building captured another is overrun. Hitler has ordered the city to be taken, so that is what must be done. ||Objectives:||All 4 objecives must be taken along the Nevsky Prospect. Infantry and tanks will have to work in close unison to claw their way through the frozen barricades against stiff resistance. The enemy has nowhere to turn, this is why he fights so savagely. He will not surrender!"
    AlliesUnitDescription="Despite the shelling, starvation, disease, evacuations, and the unbearable cold you are still here. This is your city, your beloved Leningrad, all but a burning shell of her former glory. There is nowhere to run now, the Hitlerite invaders and the Finns have Leningrad in their grasp. Only one hope remains for Leningrad; Her people!||Objectives:||There are 4 objectives to be held. Each objective is located along the Nevsky Prospect, in the heart of Leningrad. They must be held at all cost!"
    AxisReinforcementInterval=6
    AlliesReinforcementInterval=16
    RoundDuration=34
    BaseMunitionPercentages(0)=80.0
    TempFahrenheit=-13
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIILTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=14,MaxActive=2)
    VehiclePools(1)=(Tag=Kv1s,VehicleClass=Class'DH_KV1sTank_Snow',RespawnTime=30.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(3)=(Tag=KV1,VehicleClass=Class'DH_KV1ETank_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=2,MaxActive=1)
}
