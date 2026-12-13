//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Cholm_Advance.
//==============================================================================

class DHMapData_Cholm_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Cholm pocket; description dates January 1942.
    Year=1942
    Month=1
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="218th Infantry Division"
    AlliesUnitName="391st Rifle Division"
    AxisUnitDescription="By 28 January 1942, the Soviets had closed the ring around Kholm and drove additional forces from the 218th Division under the divisional commander, Generalmajor Ukermann, back down the road to Loknya, where the remainder of the division was still arriving. Hitler designated Kholm as a 'Festung' (fortress), which meant the garrison of Kholm would have to hold out until relieved. The remainder of the 218th Infantry division, joined by a battle group from 8th Panzer Division became the main components of the relief force, known as Groupe Uckermann, which attempted to fight their way back towards Kholm. Meanwhile, the only means of supply, of reinforcements and of replacements for the Kholm garrison was by air transport. After the success of the relief effort, the 218 took over the defense of the German line at Kholm and remained there for the next 18 months."
    AlliesUnitDescription="As part of the Toropets–Kholm Offensive on January 23, 1942 the 33rd Rifle Division of 3rd Shock Army tenuously encircled the German forces defending the town of Kholm. Throughout January 24-26 the German Battlegroup Scherer barely held against constant Soviet attacks, but the two sides were at roughly the same strength so no decisive results could be obtained. On January 31 the 391st was released from the Reserve of the Supreme High Command and began moving towards the pocket, which it reached in the second week of February along with the 146th Tank Battalion (two T-34s and 11 T-60s), the 44th Artillery Regiment (76mm guns) and three BM-8 multiple rocket launchers. There were now about 23,000 Soviet troops besieging about 4,500 German troops. On February 1t the 82nd Regiment of the 33rd Division, backed by Lend-Lease Matilda II tanks, penetrated the main defensive line of the 386th Infantry Regiment, making a large dent in the Kholm perimeter and bringing Scherer's headquarters under direct fire. Attacks continued near the break-in point for five more days but the German regiment was finally able to seal off the breach. The additional artillery now allowed the Soviet forces to neutralize the airfield, forcing the German airlift to rely entirely on gliders and air drops. On the morning of February 21 the commander of 3rd Shock, Lt. Gen. M. A. Purkayev, began a new push with forces of the newly arrived 2nd Guards Rifle Corps, which attacked towards Dubrova, where a German artillery grouping had been firing in support of the pocket. Three days later the replenished 33rd and 391st Divisions attacked the southeast side of Kholm while the fresh 37th Rifle Brigade struck in the north, finally bringing the encirclement under simultaneous concentric attacks. Although Soviet tanks and infantry reached the GPU building, they could not capture it.["

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=5
    BaseMunitionPercentages(0)=40.0 // Axis.
    BaseMunitionPercentages(1)=50.0 // Allies.

    // --- Environment ---
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(3)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(4)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(5)=Class'DH_Flak88GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=2,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=6,MaxActive=3)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=5,MaxActive=3)

    // Allies constructions
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=2,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=25
    PhaseEndReinforcements=(AxisReinforcements=30,AlliesReinforcements=27)

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_Snow',bIsInitiallyActive=true,RespawnTime=333.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:33, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.

    // Allies vehicles
    VehiclePools(2)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=350.0,MaxSpawns=2,MaxActive=1) // Respawn 5:50.
    VehiclePools(3)=(Tag=mainveh,VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:20, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_BT7Tank_Snow',bIsInitiallyActive=true,RespawnTime=222.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:42.
    VehiclePools(5)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=12,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30.
    VehiclePools(6)=(VehicleClass=Class'DH_KV1ETank_Snow',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // --- Roles ---
    // DH_RKKA_GreatcoatAssaultEarly_Winter: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAssaultEarly_Winter',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatAssaultEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatAssaultEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleItems(10)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_RKKA_TanTelogreikaEngineerEarly_Winter: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon')
    RoleItems(22)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(23)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895Weapon')
    RoleGivenItems(20)=(Role=Class'DH_RKKA_TanTelogreikaEngineerEarly_Winter',Item="DH_Equipment.DHWireCuttersItem")

    // DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter: Squad Leader
    RoleItems(30)=(Role=Class'DH_RKKA_TanTelogreikaSquadLeaderEarly_Winter',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMN9130AmmoPouch')

    // DH_WHAntiTank_SnowTwo: Tank Hunter
    RoleSettings(40)=(Role=Class'DH_WHAntiTank_SnowTwo',Setting=ROLE_Limit,Value=4)
    RoleItems(40)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(41)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(42)=(Role=Class'DH_WHAntiTank_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleGivenItems(40)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(41)=(Role=Class'DH_WHAntiTank_SnowTwo',Item="dh_weapons.dh_glweapon")

    // DH_WHAssault_Greatcoat_Winter: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WHAssault_Greatcoat_Winter',Setting=ROLE_Limit,Value=1)

    // DH_WHFireteamLeader_SnowTwo: Corporal
    RoleItems(60)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(62)=(Role=Class'DH_WHFireteamLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHGunner_Greatcoat_Winter: Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(71)=(Role=Class'DH_WHGunner_Greatcoat_Winter',Slot=SLOT_Primary,Index=1,Item=Class'DH_ZB30Weapon')

    // DH_WHMarksman_SnowTwo: Marksman
    RoleSettings(80)=(Role=Class'DH_WHMarksman_SnowTwo',Setting=ROLE_Limit,Value=1)

    // DH_WHMortarman_SnowTwo: Mortar Operator
    RoleSettings(90)=(Role=Class'DH_WHMortarman_SnowTwo',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(90)=(Role=Class'DH_WHMortarman_SnowTwo',Slot=SLOT_Primary,Index=0,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHRadioman: Radio Operator
    RoleSettings(100)=(Role=Class'DH_WHRadioman',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(100)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon')

    // DH_WHSquadLeader_SnowTwo: Sergeant
    RoleSettings(110)=(Role=Class'DH_WHSquadLeader_SnowTwo',Setting=ROLE_Limit,Value=1)
    RoleItems(110)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon')
    RoleItems(111)=(Role=Class'DH_WHSquadLeader_SnowTwo',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon')
}
