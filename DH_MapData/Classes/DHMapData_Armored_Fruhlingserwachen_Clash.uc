//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Fruhlingserwachen_Clash.
//==============================================================================

class DHMapData_Armored_Fruhlingserwachen_Clash extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Domination'
    // Date (high confidence): Operation Spring Awakening; description dates March 1945.
    Year=1945
    Month=3
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="HG.-Süd ; 6..Panzerarmee; s.SS Abt.501"
    AlliesUnitName="3rd Ukrainian Front; 6th Guards Tank Army"
    AxisUnitDescription="The 6th Panzer Army, under the command of SS-Oberstgruppenführer Josef 'Sepp' Dietrich, was supposed to lead the main strike against the 3rd Ukrainian Front, southeast of the Balaton-Velence Sea line, under the command of Marshal Fyodor Tolbuchin and, if necessary, push it back across the Danube. This army was reinforced by further divisions of Army Group South (44th and 356th Infantry Division, 23rd Panzer Division, 3rd and 4th Cavalry Division)."
    AlliesUnitDescription="The Soviet High Command (STAVKA) ordered the preparations for the offensive of the 2nd and 3rd Ukrainian Fronts against Bratislava (Pressburg) and Vienna on February 17, 1945. Three days later, information about the planned German attack was available and the 3rd Ukrainian Front was ordered to prepare for the defense. This completely eliminated the moment of surprise, as the Red Army was able to set up three lines of defense with several intermediate positions at the priority sections by March 3. In addition to the four war bridges, a cable car and an oil pipeline were run across the Danube in order to secure supplies during the defense and at the same time to provide the reserves for their own major offensive, which was planned for March 15."

    // --- Round ---
    RoundDuration=75
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=5
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=35
    Season=SEASON_Spring

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=3,MaxActive=3)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8) // Unlimited total.

    // Allies constructions
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=8) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=120
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Tiger2BTank_AmbushCamo212',bIsInitiallyActive=true,RespawnTime=1440.0,MaxSpawns=255,MaxActive=2) // Respawn 24:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=4) // Respawn 5:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_JagdpantherTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1) // Respawn 2:00, unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_T3485Tank_German',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1) // Respawn 5:00, unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_KubelwagenCarTwo_SS',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1) // Respawn 3:20, unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_WespeTankCamoOne',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // Allies vehicles
    VehiclePools(18)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_SU76Destroyer_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=8) // Unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Soviet',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=5) // Respawn 1:00, unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_IS2Tank_Late_Green',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=3) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_ISU152Destroyer_Late_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5) // Unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_T3485Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=20) // Unlimited spawns.
    VehiclePools(24)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(25)=(VehicleClass=Class'DH_GMCTruckTransport_LL',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(26)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(27)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(28)=(VehicleClass=Class'DH_WillysJeep_SovietRoof',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(29)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(30)=(VehicleClass=Class'DH_KV1sTank_Late',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // --- Roles ---
    // DH_RKKA_Leaf1944SniperLate: Sniper
    RoleSettings(0)=(Role=Class'DH_RKKA_Leaf1944SniperLate',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_StandardAntiTankLate: Anti-Tank Soldier
    RoleItems(10)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(12)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(13)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleGivenItems(10)=(Role=Class'DH_RKKA_StandardAntiTankLate',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=5)

    // DH_RKKA_StandardEngineerLate: Combat Engineer
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardEngineerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(31)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon')

    // DH_RKKA_StandardFireteamLeaderLate: Fireteam Leader
    RoleItems(40)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_StandardGunnerLate: Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_RKKA_StandardGunnerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_RKKA_StandardGunnerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=255) // Unlimited.

    // DH_WSSAntiTank: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WSSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_PanzerschreckWeapon')
    RoleItems(71)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_PanzerFaustWeapon')
    RoleItems(72)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(73)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Secondary,Index=1,Item=Class'DH_ColtM1914Weapon')
    RoleItems(74)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleGivenItems(70)=(Role=Class'DH_WSSAntiTank',Item="")

    // DH_WSSAssault: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=4)

    // DH_WSSFireteamLeader: Corporal
    RoleGivenItems(90)=(Role=Class'DH_WSSFireteamLeader',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WSSGunner: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit,Value=3)

    // DH_WSSRadioman: Radio Operator
    RoleSettings(110)=(Role=Class'DH_WSSRadioman',Setting=ROLE_Limit,Value=2)

    // DH_WSSSquadLeader: Sergeant
    RoleItems(120)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleGivenItems(120)=(Role=Class'DH_WSSSquadLeader',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WSSTanker: Tank Crewman
    RoleSettings(130)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=255) // Unlimited.
    RoleItems(130)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
}
