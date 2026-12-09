//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Gran_Advance.
//==============================================================================

class DHMapData_Armored_Gran_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (medium confidence): Confirmed by lead leveler as the Gran bridgehead in Hungary; February 1945 (Operation Südwind) is assumed. Its units are wrong and need a map rework.
    Year=1945
    Month=2
    AxisUnitName="Kampfgruppe Tanz. Elements of the SS Panzer Brigade Nibelungen."
    AlliesUnitName="Task Force Noble.  Elements of Combat Command B, 16th Armored Division"
    AxisUnitDescription="Our Kampfgruppe has been pushed back from our positions in Germany. With the Russians at our rear, we must hold for long enough to allow as many troops to flee west. You have limited reserves of heavy armour available, use it well"
    AlliesUnitDescription="The end of the war is near. As the germans retreat into Czechoslovakia, our task is to puruse them east towards the Russians. Expect desperate defence from the Germans."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=60
    AlliesToAxisRatio=0.525
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=45.0
    BaseMunitionPercentages(1)=75.0
    DangerZoneNeutral=44
    TempFahrenheit=54
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=2,MaxActive=1)
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    bScaleUpPhaseEndReinforcements=false
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(2)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(3)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_JagdpantherTank_ArdennesOne',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_JagdtigerTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(16)=(VehicleClass=Class'DH_HellcatTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(17)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(18)=(VehicleClass=Class'DH_ShermanTank_M4A3E8',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(19)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
}
