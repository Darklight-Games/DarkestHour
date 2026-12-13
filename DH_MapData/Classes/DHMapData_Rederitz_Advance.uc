//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rederitz_Advance.
//==============================================================================

class DHMapData_Rederitz_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): Polish 6th Infantry Division in Pomerania.
    Year=1945
    Month=2
    AlliedNation=NATION_Poland

    // --- Briefing ---
    AxisUnitName="V./Fahnenjunker-Regiment 1, Märkisch-Friedland Division, tank destroyer company 'Emil' and Volkssturm supported by assault guns, cannons and mortars"
    AlliesUnitName="18th Regiment, 2nd Fusilier Company, Polish 6th Infantry Division, supported by 1st Varsovian Heavy Artillery Brigade"
    AxisUnitDescription="The village of Rederitz has been heavily fortified and turned into one of the few strongpoints of the main Pomeranian Wall line, and it is our job and our duty to hold it. We have to buy enough time for our armies to reorganise in the rear, which will allow us to perform devastating counter-attacks on the flank of the 1st Belorussian Front heading towards Berlin,"
    AlliesUnitDescription="As an effort to prevent German armies from reorganising in the Pomeranian region for the future counter-attacks, our unit has been tasked with securing the villlage of Rederitz. This heavily fortified town is the last German strongpoint standing in our way to breach the Pomeranian Wall. After weeks on the road, most of our mechanized vehicles have been immobilized due to lack of fuel, so the armored support is very scarce. "

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.53
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=40.0 // Axis.

    // --- Environment ---
    TempFahrenheit=14
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Pak36ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=5,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=4,MaxActive=1)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=4,MaxActive=1)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)

    // Allies constructions
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_Poland',Limit=-1,MaxActive=8) // Unlimited total.
    Constructions(8)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=6,MaxActive=3)
    Constructions(9)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=2,MaxActive=2)
    Constructions(10)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=5,MaxActive=5)

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=36,AlliesReinforcements=33)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=germlogi,VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(1)=(Tag=germtruck,VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20, unlimited spawns.
    VehiclePools(2)=(Tag=germht,VehicleClass=Class'DH_Sdkfz251Transport_SnowWhiteWash',bIsInitiallyActive=true,InitialSpawnTimer=180,RespawnTime=200.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:20.
    VehiclePools(3)=(Tag=UnlockStug,VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',RespawnTime=180.0,MaxSpawns=3,MaxActive=1) // Respawn 3:00.

    // Allies vehicles
    VehiclePools(4)=(Tag=pollogi1,VehicleClass=Class'DH_ZiS5vTruckSupport',RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(5)=(Tag=pollogi2,VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.
    VehiclePools(6)=(Tag=poltruck,VehicleClass=Class'DH_ZiS5vTruckTransport',RespawnTime=170.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:50, unlimited spawns.
    VehiclePools(7)=(Tag=polht,VehicleClass=Class'DH_UniversalCarrierTransport_PolishSnow',RespawnTime=240.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 4:00.
    VehiclePools(8)=(Tag=BA64,VehicleClass=Class'DH_BA64ArmoredCar_PolishSnow',RespawnTime=220.0,MaxSpawns=3,MaxActive=1) // Respawn 3:40.
    VehiclePools(9)=(VehicleClass=Class'DH_Sdkfz251Transport_PolishSnow',bIsInitiallyActive=true,InitialSpawnTimer=360,MaxSpawns=1,MaxActive=1)

    // --- Roles ---
    // DH_LWP_GreatcoatAntiTank_Winter: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_LWP_GreatcoatAntiTank_Winter',Setting=ROLE_StartsLocked,Value=1)
    RoleItems(0)=(Role=Class'DH_LWP_GreatcoatAntiTank_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_LWP_GreatcoatAntiTank_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(2)=(Role=Class'DH_LWP_GreatcoatAntiTank_Winter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(3)=(Role=Class'DH_LWP_GreatcoatAntiTank_Winter',Slot=SLOT_Grenade,Index=2,Item=Class'DH_RDG1SmokeGrenadeWeapon')
    RoleGivenItems(0)=(Role=Class'DH_LWP_GreatcoatAntiTank_Winter',Item="DH_Weapons.DH_panzerfaustweapon")

    // DH_LWP_GreatcoatAssault_Winter: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_LWP_GreatcoatAssault_Winter',Setting=ROLE_Limit,Value=6)
    RoleItems(10)=(Role=Class'DH_LWP_GreatcoatAssault_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_LWP_GreatcoatEngineer_Winter: Combat Engineer
    RoleItems(20)=(Role=Class'DH_LWP_GreatcoatEngineer_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(21)=(Role=Class'DH_LWP_GreatcoatEngineer_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(22)=(Role=Class'DH_LWP_GreatcoatEngineer_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_Nagant1895Weapon')
    RoleGivenItems(20)=(Role=Class'DH_LWP_GreatcoatEngineer_Winter',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(21)=(Role=Class'DH_LWP_GreatcoatEngineer_Winter',Item="DH_Equipment.DHShovelItem_Russian")
    RoleGivenItems(22)=(Role=Class'DH_LWP_GreatcoatEngineer_Winter',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_LWP_GreatcoatFireteamLeader_Winter: Corporal
    RoleItems(30)=(Role=Class'DH_LWP_GreatcoatFireteamLeader_Winter',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P38Weapon')

    // DH_LWP_GreatcoatGunner_Winter: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_LWP_GreatcoatGunner_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_LWP_GreatcoatGunner_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_DP27Weapon')

    // DH_LWP_GreatcoatRadioOperator_Winter: Radio Operator
    RoleItems(50)=(Role=Class'DH_LWP_GreatcoatRadioOperator_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_LWP_GreatcoatRifleman_Winter: Rifleman
    RoleSettings(60)=(Role=Class'DH_LWP_GreatcoatRifleman_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_LWP_GreatcoatRifleman_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_LWP_GreatcoatRifleman_Winter',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_LWP_GreatcoatRifleman_Winter (instance 1): Rifleman
    RoleItems(70)=(Role=Class'DH_LWP_GreatcoatRifleman_Winter',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_MN9130Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(71)=(Role=Class'DH_LWP_GreatcoatRifleman_Winter',Instance=1,Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_LWP_GreatcoatSniper_Winter: Sniper
    RoleSettings(80)=(Role=Class'DH_LWP_GreatcoatSniper_Winter',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_LWP_GreatcoatSniper_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')
    RoleItems(81)=(Role=Class'DH_LWP_GreatcoatSniper_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon')
    RoleGivenItems(80)=(Role=Class'DH_LWP_GreatcoatSniper_Winter',Item="DH_Equipment.DHBinocularsItemSoviet")

    // DH_LWP_GreatcoatSquadLeader_Winter: Sergeant
    RoleItems(90)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(91)=(Role=Class'DH_LWP_GreatcoatSquadLeader_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_AVT40Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_VSAssault_Winter: Assault Trooper
    RoleSettings(100)=(Role=Class'DH_VSAssault_Winter',Setting=ROLE_Limit,Value=2)

    // DH_VSGunner: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)
    RoleItems(110)=(Role=Class'DH_VSGunner',Slot=SLOT_Primary,Index=1,Item=Class'DH_DP27LateWeapon')

    // DH_VSRifleman_Winter: Rifleman
    RoleSettings(120)=(Role=Class'DH_VSRifleman_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(120)=(Role=Class'DH_VSRifleman_Winter',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(121)=(Role=Class'DH_VSRifleman_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(122)=(Role=Class'DH_VSRifleman_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_VSRifleman_Winter (instance 1): Rifleman
    RoleItems(130)=(Role=Class'DH_VSRifleman_Winter',Instance=1,Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROKar98AmmoPouch')

    // DH_WHAntiTank_Greatcoat_Winter: Tank Hunter
    RoleSettings(140)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Setting=ROLE_Limit,Value=2)
    RoleSettings(141)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Setting=ROLE_StartsLocked,Value=1)
    RoleItems(140)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(140)=(Role=Class'DH_WHAntiTank_Greatcoat_Winter',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHAssault_Snow: Assault Trooper
    RoleSettings(150)=(Role=Class'DH_WHAssault_Snow',Setting=ROLE_StartsLocked,Value=1)
    RoleItems(150)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHCombatEngineer_Greatcoat_Winter: Combat Engineer
    RoleSettings(160)=(Role=Class'DH_WHCombatEngineer_Greatcoat_Winter',Setting=ROLE_StartsLocked,Value=1)

    // DH_WHFireteamLeader_Snow: Corporal
    RoleSettings(170)=(Role=Class'DH_WHFireteamLeader_Snow',Setting=ROLE_Limit,Value=3)
    RoleSettings(171)=(Role=Class'DH_WHFireteamLeader_Snow',Setting=ROLE_StartsLocked,Value=1)
    RoleItems(170)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(171)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunner_SnowTwo: Machine-Gunner
    RoleSettings(180)=(Role=Class'DH_WHGunner_SnowTwo',Setting=ROLE_StartsLocked,Value=1)

    // DH_WHMarksman_Snow: Marksman
    RoleSettings(190)=(Role=Class'DH_WHMarksman_Snow',Setting=ROLE_Limit,Value=1)
    RoleSettings(191)=(Role=Class'DH_WHMarksman_Snow',Setting=ROLE_StartsLocked,Value=1)

    // DH_WHRadioman: Radio Operator
    RoleSettings(200)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(201)=(Role=Class'DH_WHRadioman',Setting=ROLE_StartsLocked,Value=1)

    // DH_WHRifleman_Greatcoat_Winter: Rifleman
    RoleSettings(210)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Setting=ROLE_Limit,Value=12)
    RoleSettings(211)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Setting=ROLE_StartsLocked,Value=1)
    RoleItems(210)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSPCrew: Assault Gun Crewman
    RoleSettings(220)=(Role=Class'DH_WHSPCrew',Setting=ROLE_Limit,Value=1)
    RoleSettings(221)=(Role=Class'DH_WHSPCrew',Setting=ROLE_StartsLocked,Value=1)
    RoleItems(220)=(Role=Class'DH_WHSPCrew',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleSettings(230)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_Limit,Value=3)
    RoleSettings(231)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_StartsLocked,Value=1)
    RoleItems(230)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(231)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSSniper_Snow: Sniper
    RoleSettings(240)=(Role=Class'DH_WSSSniper_Snow',Setting=ROLE_StartsLocked,Value=1)
    RoleItems(240)=(Role=Class'DH_WSSSniper_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
}
