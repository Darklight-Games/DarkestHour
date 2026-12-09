//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_St_Lambert_Domination.
//==============================================================================

class DHMapData_Armored_St_Lambert_Domination extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Domination'
    AlliedNation=NATION_Canada
    // Date (high confidence): St Lambert: Falaise Gap.
    Year=1944
    Month=8
    AxisUnitName="Remains of 2. Fs.Jg.-Div, 10. SS-Pz.-Div „Frundsberg“, 12. SS-Pz.-Div „Hitlerjugend“"
    AlliesUnitName="2nd Canadian Corps, 4th Tank Division"
    AxisUnitDescription="Try to keep the escape route from the falaise pocket open."
    AlliesUnitDescription="Try to close the falaise pocket"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=65
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=75
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Canada',Limit=-1,MaxActive=8)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_17PounderGunConstruction',Limit=-1,MaxActive=3)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_6PounderGunConstruction',Limit=-1,MaxActive=6)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_Bofors40mmGunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=2)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(9)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3)
    Constructions(10)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1)
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    MaxTeamVehicles(0)=30
    MaxTeamVehicles(1)=30
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_SS',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(3)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=8)
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=8)
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=100.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3)
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(12)=(VehicleClass=Class'DH_WolverineTank_British',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=4)
    VehiclePools(13)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=12)
    VehiclePools(14)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(15)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(16)=(VehicleClass=Class'DH_PantherDTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(17)=(VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(18)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(19)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(20)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(21)=(VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(22)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(23)=(VehicleClass=Class'DH_WespeTankCamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=32,MaxActive=1)
    VehiclePools(24)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=32,MaxActive=1)
    VehiclePools(25)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(26)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(27)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(28)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_12thSSAssault',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_12thSSCombatEngineer',Setting=ROLE_Limit,Value=1)
    RoleSettings(2)=(Role=Class'DH_12thSSGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(3)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_CanadianRadioOperatorRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)
    RoleSettings(7)=(Role=Class'DH_CanadianTanker1stHussars',Setting=ROLE_Limit,Value=16)
    RoleSettings(8)=(Role=Class'DH_FJAssault',Setting=ROLE_Limit,Value=1)
    RoleSettings(9)=(Role=Class'DH_FJCombatEngineer',Setting=ROLE_Limit,Value=1)
    RoleSettings(10)=(Role=Class'DH_FJFireteamLeader',Setting=ROLE_Limit,Value=1)
    RoleSettings(11)=(Role=Class'DH_FJGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(12)=(Role=Class'DH_FJRadioman',Setting=ROLE_Limit,Value=2)
    RoleSettings(13)=(Role=Class'DH_FJSquadLeader',Setting=ROLE_Limit,Value=1)
    RoleSettings(14)=(Role=Class'DH_PzLehrTanker',Setting=ROLE_Limit,Value=16)
    RoleItems(0)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(1)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(2)=(Role=Class'DH_CanadianAssaultRoyalNewBrunswicks',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(3)=(Role=Class'DH_CanadianAssaultRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(4)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_FG42Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(5)=(Role=Class'DH_FJFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
}
