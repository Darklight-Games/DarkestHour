//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_St_Lambert_Domination.
//==============================================================================

class DHMapData_Armored_St_Lambert_Domination extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Domination'
    // Date (high confidence): St Lambert: Falaise Gap.
    Year=1944
    Month=8
    AlliedNation=NATION_Canada

    // --- Briefing ---
    AxisUnitName="Remains of 2. Fs.Jg.-Div, 10. SS-Pz.-Div „Frundsberg“, 12. SS-Pz.-Div „Hitlerjugend“"
    AlliesUnitName="2nd Canadian Corps, 4th Tank Division"
    AxisUnitDescription="Try to keep the escape route from the falaise pocket open."
    AlliesUnitDescription="Try to close the falaise pocket"

    // --- Round ---
    RoundDuration=65
    NumObjectiveWin=11
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=75

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.

    // Allies constructions
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Canada',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_17PounderGunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_6PounderGunConstruction',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_Bofors40mmGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.

    // --- Setup phase ---
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=30 // Axis.
    MaxTeamVehicles(1)=30 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_SS',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2) // Respawn 2:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=3) // Respawn 2:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=8) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=8) // Respawn 1:00, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_PantherDTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoTwo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_WespeTankCamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=32,MaxActive=1) // Respawn 2:00.
    VehiclePools(15)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1) // Respawn 1:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(19)=(VehicleClass=Class'DH_WillysJeep',bIsInitiallyActive=true,RespawnTime=20.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 20 seconds, unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=100.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:40, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_M3A1HalftrackTransport_British',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3) // Respawn 1:30, unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_ShermanFireflyTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=4) // Respawn 2:00, unlimited spawns.
    VehiclePools(24)=(VehicleClass=Class'DH_WolverineTank_British',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=4) // Respawn 1:00, unlimited spawns.
    VehiclePools(25)=(VehicleClass=Class'DH_ShermanTank_British',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=12) // Respawn 1:00, unlimited spawns.
    VehiclePools(26)=(VehicleClass=Class'DH_GreyhoundArmoredCar_British',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(27)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=2) // Respawn 45 seconds, unlimited spawns.
    VehiclePools(28)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=32,MaxActive=1) // Respawn 1:30.

    // --- Roles ---
    // DH_12thSSAssault: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_12thSSAssault',Setting=ROLE_Limit,Value=1)

    // DH_12thSSCombatEngineer: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_12thSSCombatEngineer',Setting=ROLE_Limit,Value=1)

    // DH_12thSSFireteamLeader: Corporal
    RoleItems(20)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(21)=(Role=Class'DH_12thSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_12thSSGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_12thSSGunner',Setting=ROLE_Limit,Value=1)

    // DH_CanadianAntiTankRoyalNewBrunswicks: Tank Hunter
    RoleSettings(40)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)

    // DH_CanadianAssaultRoyalNewBrunswicks: Assault Trooper
    RoleItems(50)=(Role=Class'DH_CanadianAssaultRoyalNewBrunswicks',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(51)=(Role=Class'DH_CanadianAssaultRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_CanadianLanceCorporalRoyalNewBrunswicks: Lance Corporal
    RoleSettings(60)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianRadioOperatorRoyalNewBrunswicks: Radio Operator
    RoleSettings(70)=(Role=Class'DH_CanadianRadioOperatorRoyalNewBrunswicks',Setting=ROLE_Limit,Value=2)

    // DH_CanadianSergeantRoyalNewBrunswicks: Corporal
    RoleSettings(80)=(Role=Class'DH_CanadianSergeantRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianTanker1stHussars: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_CanadianTanker1stHussars',Setting=ROLE_Limit,Value=16)

    // DH_FJAssault: Assault Trooper
    RoleSettings(100)=(Role=Class'DH_FJAssault',Setting=ROLE_Limit,Value=1)
    RoleItems(100)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_FG42Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_FJCombatEngineer: Combat Engineer
    RoleSettings(110)=(Role=Class'DH_FJCombatEngineer',Setting=ROLE_Limit,Value=1)

    // DH_FJFireteamLeader: Corporal
    RoleSettings(120)=(Role=Class'DH_FJFireteamLeader',Setting=ROLE_Limit,Value=1)
    RoleItems(120)=(Role=Class'DH_FJFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_FJGunner: Machine-Gunner
    RoleSettings(130)=(Role=Class'DH_FJGunner',Setting=ROLE_Limit,Value=1)

    // DH_FJRadioman: Radio Operator
    RoleSettings(140)=(Role=Class'DH_FJRadioman',Setting=ROLE_Limit,Value=2)

    // DH_FJSquadLeader: Sergeant
    RoleSettings(150)=(Role=Class'DH_FJSquadLeader',Setting=ROLE_Limit,Value=1)

    // DH_PzLehrTanker: Tank Crewman
    RoleSettings(160)=(Role=Class'DH_PzLehrTanker',Setting=ROLE_Limit,Value=16)
}
