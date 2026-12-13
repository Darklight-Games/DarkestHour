//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Wacht_am_Rhein_Advance.
//==============================================================================

class DHMapData_Armored_Wacht_am_Rhein_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (high confidence): LSSAH vs 7th Armored: Ardennes.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="1st SS Panzer Division Leibstandarte"
    AlliesUnitName="7th US Armored Division"
    AxisUnitDescription="From: HQ 6.Panzer-Armee||To: 1st SS Panzer Division Leibstandarte||Form Kampfgruppe of sufficient strength to seize control of the entire Bois de Bellevaux area.||Attack through US defenses and cut their supply route to the north. This will isolate US forces in the area and large supplies of petrol will fall into our hands.||Intelligence indicates powerful tank and anti-tank forces of Regimental size currently hold unfortified positions throughout the area. Expect heavy enemy artillery support (15,5cm fire reported).||Elements of a Heavy Tank Battalion will be released to you. Take advantage of the open terrain and move forward with all possible speed.||Time is short."
    AlliesUnitDescription="From: HQ XVIII Airborne Corps||To: CG 7th US Armored Division||FLASH...Major elements of the 6th Panzer Army are forming south of your positions at Bois de Bellevaux.||Expect attack soonest. NO AIR SUPPORT available at this time.||Defend our major supply artery to the north of your position. You must hold or several divisions will be cut off which are already low on supplies.||Corps Artillery units will give your fire missions top priority.||Good Luck!"

    // --- Round ---
    RoundDuration=60
    NumObjectiveWin=7
    AxisReinforcementInterval=4
    AlliesReinforcementInterval=6
    bHardTeamRatio=true
    DangerZoneNeutral=255

    // --- Environment ---
    TempFahrenheit=35
    Season=SEASON_Winter

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=5) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=5) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=255 // Axis.
    MaxTeamVehicles(1)=255 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PantherGTank_ArdennesTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Tiger2BTank_Ardennes',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=6,MaxActive=2) // Respawn 2:00.
    VehiclePools(2)=(VehicleClass=Class'DH_TigerTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=255,MaxActive=1) // Respawn 1:15, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=5) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=12) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(13)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2) // Respawn 1:00, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_WolverineTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_HellcatTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_ShermanTankB_M4A176W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255) // Unlimited spawns, unlimited active.
    VehiclePools(21)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=255,MaxActive=1) // Respawn 1:15, unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_ShermanTank_M4A3E8',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=20)
    RoleItems(0)=(Role=Class'DH_Ardennes_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_FJAssault: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_FJAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_FG42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_FJRifleman: Rifleman
    RoleSettings(20)=(Role=Class'DH_FJRifleman',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_FJRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(21)=(Role=Class'DH_FJRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(22)=(Role=Class'DH_FJRifleman',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(23)=(Role=Class'DH_FJRifleman',Slot=SLOT_Secondary,Index=1,Item=None)

    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(30)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(30)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")

    // DH_USCorporalAutumn: Corporal
    RoleItems(40)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(41)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleItems(50)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleGivenItems(50)=(Role=Class'DH_USEngineerAutumn',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(51)=(Role=Class'DH_USEngineerAutumn',Item="DH_Equipment.DHShovelItem_US")

    // DH_USRadioOperatorAutumn: Radio Operator
    RoleSettings(60)=(Role=Class'DH_USRadioOperatorAutumn',Setting=ROLE_Limit,Value=2)

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(70)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleItems(80)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(90)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=18)

    // DH_WSSAntiTank_Autumn: Tank Hunter
    RoleSettings(100)=(Role=Class'DH_WSSAntiTank_Autumn',Setting=ROLE_Limit,Value=2)
    RoleItems(100)=(Role=Class'DH_WSSAntiTank_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSCombatEngineer_Autumn: Combat Engineer
    RoleGivenItems(110)=(Role=Class'DH_WSSCombatEngineer_Autumn',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WSSFireteamLeader_Autumn: Corporal
    RoleItems(120)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(122)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')

    // DH_WSSRadioman: Radio Operator
    RoleSettings(130)=(Role=Class'DH_WSSRadioman',Setting=ROLE_Limit,Value=2)

    // DH_WSSSquadLeader_Autumn: Sergeant
    RoleSettings(140)=(Role=Class'DH_WSSSquadLeader_Autumn',Setting=ROLE_Limit,Value=3)
    RoleItems(140)=(Role=Class'DH_WSSSquadLeader_Autumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
}
