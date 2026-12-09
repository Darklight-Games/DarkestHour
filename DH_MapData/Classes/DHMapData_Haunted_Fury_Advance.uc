//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Fury_Advance.
//==============================================================================

class DHMapData_Haunted_Fury_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Advance'
    AxisUnitName="Kampfgruppe Theel consisting of 38th Waffen SS company and remnants of 106th Panzer Brigade"
    AlliesUnitName="Rear guard units of 89th Infantry Division reinforced by TF Patison and 4th Armored Division"
    AxisUnitDescription="We are closing in on a vital crossroads threatening the flank of an American Infantry Division. Strike hard and push deep into the enemy territory. Our tanks are on their way and will be available shortly. The war is not over yet!"
    AlliesUnitDescription="Quickly! Our scouts have spotted rapidly advancing formation of enemy soldiers closing in on our flank! Take defensive positions and push them back to the place they came from."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    Season=SEASON_Spring
    Weather=WEATHER_Rainy
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=31,AlliesReinforcements=30)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_GMCTruckSupport_Halloween',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Butcher',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_ShermanTank_M4A3E8_ZombieSlayer',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=60.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=60.0,MaxSpawns=12,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // DH_SovietMadManHalloween: Mad Man
    RoleSettings(0)=(Role=Class'DH_SovietMadManHalloween',Setting=ROLE_Limit,Value=1)

    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(10)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)

    // DH_ZAntiTank: Tank Hunter
    RoleSettings(30)=(Role=Class'DH_ZAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_ZAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(30)=(Role=Class'DH_ZAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(31)=(Role=Class'DH_ZAntiTank',Item="DH_Weapons.DH_GLWeapon")

    // DH_ZAssault: Assault Trooper
    RoleItems(40)=(Role=Class'DH_ZAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_ZBerserker: Berserker
    RoleSettings(50)=(Role=Class'DH_ZBerserker',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=1,Item=Class'DHTrenchMaceItem_Grenade')
    RoleItems(51)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=2,Item=Class'DHTrenchMaceItem_Bone')

    // DH_ZTanker: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_ZTanker',Setting=ROLE_Limit,Value=2)
}
