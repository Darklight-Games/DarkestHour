//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Valko_Advance.
//==============================================================================

class DHMapData_Valko_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): III Panzer Corps vs 6th Guards Tank Army; description dates October 1944.
    Year=1944
    Month=10
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="III Panzer Corps"
    AlliesUnitName="6th Guards Tank Army"
    AxisUnitDescription="Fearing encirclement, commander of Army Group South Ukraine Generaloberst (Colonel General) Johannes Friessner requested Hitler's permission to withdraw. Hitler refused to authorize it but promised additional forces for Friessner's army group. Hitler ordered Friessner to start a new offensive with the goal of a destruction of two of Malinovsky's Armies, the 27th Army and the 6th Guards Tank Army. In addition, he was ordered to retake two vital passes in the Southern Carpathians."
    AlliesUnitDescription="October 1944: The great Soviet drive of the summer crested in Hungary where desparate German units, far closer to their supply depots, finally slowed the Soviet spearheads in eastern Hungary. In late October, near the town of Debrecen two German Korps sought to cut off and destroy a Soviet Mechanized group that had outrun its infantry support. "

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=12
    AlliesToAxisRatio=0.515
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=30
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Setup phase ---
    SetupPhaseDuration=140
    PhaseEndReinforcements=(AxisReinforcements=31,AlliesReinforcements=28)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=5 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_KubelwagenCar_Snow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:33, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:33, unlimited spawns.
    VehiclePools(4)=(Tag=jpiv,VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_Snow',RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00.
    VehiclePools(5)=(Tag=pziv,VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',RespawnTime=500.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 8:20, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_TigerTank_Snow',bIsInitiallyActive=true,RespawnTime=400.0,MaxSpawns=4,MaxActive=1) // Respawn 6:40.
    VehiclePools(7)=(Tag=sdkfz2342,VehicleClass=Class'DH_Sdkfz2342ArmoredCar_Snow',RespawnTime=220.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:40.
    VehiclePools(8)=(Tag=Jagdtiger,VehicleClass=Class'DH_JagdtigerTank_Snow',RespawnTime=400.0,MaxSpawns=1,MaxActive=1,OnDepleteActivatePool=tighgger2) // Respawn 6:40.
    VehiclePools(9)=(Tag=kingtiger,VehicleClass=Class'DH_Tiger2BTank_Snow502',RespawnTime=300.0,MaxSpawns=2,MaxActive=1) // Respawn 5:00.
    VehiclePools(10)=(Tag=jhjhj,VehicleClass=Class'DH_JagdpanzerIVL48Destroyer_Snow',RespawnTime=200.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20.
    VehiclePools(11)=(Tag=pzivjj,VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.
    VehiclePools(12)=(VehicleClass=Class'DH_HetzerDestroyer_Snow',bIsInitiallyActive=true,RespawnTime=222.0,MaxSpawns=4,MaxActive=1) // Respawn 3:42.
    VehiclePools(13)=(Tag=stg,VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',RespawnTime=333.0,MaxSpawns=10,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:33.
    VehiclePools(14)=(VehicleClass=Class'DH_Marder3MDestroyer_SnowPaintedCamo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=6,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.
    VehiclePools(15)=(Tag=stg,VehicleClass=Class'DH_SdKfz2519DTransport_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.
    VehiclePools(16)=(VehicleClass=Class'DH_WespeTankWinter',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(17)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=2) // Respawn 3:20, unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_UniversalCarrierTransport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1) // Respawn 3:00, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_ISU152Destroyer_Late_Snow',bIsInitiallyActive=true,RespawnTime=160.0,MaxSpawns=4,MaxActive=1) // Respawn 2:40.
    VehiclePools(22)=(VehicleClass=Class'DH_IS2Tank_Late_Snow',bIsInitiallyActive=true,RespawnTime=255.0,MaxSpawns=255,MaxActive=1) // Respawn 4:15, unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_T3476_43TankSnow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2) // Respawn 1:30, unlimited spawns.
    VehiclePools(24)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=166.0,MaxSpawns=18,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:46.
    VehiclePools(25)=(VehicleClass=Class'DH_GMCTruckTransport_LL_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.
    VehiclePools(26)=(VehicleClass=Class'DH_WillysJeep_SnowRoof',bIsInitiallyActive=true,RespawnTime=330.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:30, unlimited spawns.
    VehiclePools(27)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet_Snow',bIsInitiallyActive=true,InitialSpawnTimer=300,RespawnTime=330.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:30.

    // --- Roles ---
    // DH_RKKA_SnowAntiTankLate: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAntiTankLate',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(4)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')
    RoleItems(5)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Secondary,Index=2,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(6)=(Role=Class'DH_RKKA_SnowAntiTankLate',Slot=SLOT_Grenade,Index=2,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_SnowAntiTankLate',Item="")

    // DH_RKKA_SnowAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowAssaultLate',Setting=ROLE_Limit,Value=6)

    // DH_RKKA_SnowFireteamLeaderLate: Fireteam Leader
    RoleItems(20)=(Role=Class'DH_RKKA_SnowFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_SnowGunnerLate: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_SnowGunnerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_RKKA_SnowGunnerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_DT29Weapon')

    // DH_RKKA_SnowRiflemanLate: Rifleman
    RoleItems(40)=(Role=Class'DH_RKKA_SnowRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')

    // DH_RKKA_SnowSniperLate: Sniper
    RoleSettings(50)=(Role=Class'DH_RKKA_SnowSniperLate',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_RKKA_SnowSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_RKKA_SnowSquadLeaderLate: Squad Leader
    RoleItems(60)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=6)
    RoleItems(70)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_20rndWeapon')
    RoleItems(71)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_WHAntiTank_Snow: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_WHAntiTank_Snow',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_Vz24Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHAssault_Snow: Assault Trooper
    RoleItems(90)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(92)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MKB42HWeapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHCombatEngineer_Snow: Combat Engineer
    RoleItems(100)=(Role=Class'DH_WHCombatEngineer_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_WHFireteamLeader_SnowTwo: Corporal
    RoleItems(110)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunner_Snow: Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_WHGunner_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WHSniper_Snow: Sniper
    RoleItems(130)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(131)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(130)=(Role=Class'DH_WHSniper_Snow',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSquadLeader_Snow: Sergeant
    RoleItems(140)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP41Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(140)=(Role=Class'DH_WHSquadLeader_Snow',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHTanker: Tank Crewman
    RoleItems(150)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(151)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
}
