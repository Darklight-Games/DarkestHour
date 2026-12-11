//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pariserplatz_Defence.
//==============================================================================

class DHMapData_Pariserplatz_Defence extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    // Date (medium confidence): Kampfgruppe Mohnke in Berlin; description mentions May 1945.
    Year=1945
    Month=5
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Kampfgruppe Mohnke"
    AlliesUnitName="765th rifle regiment, 3rd Shock army"
    AxisUnitDescription="Berlin, 1st of May 1945. The end is near. Yesterday Kampfgruppe Babick was pushed from the Konigsplatz by the repeated Soviet attacks. Some of his men have joined our Kampfgruppe. Earlier today we have been forced to retreat from the Tiergarten, and have set up our defences around the Brandenburger Tor. Most of our heavy equipment is lost, we now only have 2 operational Panther G tanks, 1 Tiger tank, a few tank destroyers and several Spähwagens plus Pak guns. Our orders are to hold the north-eastern front. "
    AlliesUnitDescription="Yesterday we took the Reichstag from the facists, despite heavy losses we managed to break their lines and destroy the enemy battlegroup. Our orders now are to take the Brandenburger Tor, which is defended by the totally exhausted Mohnke battlegroup. Nevertheless, heavy resistance is expected."

    // --- Round ---
    RoundDuration=40
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=5
    BaseMunitionPercentages(0)=45.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=60
    Season=SEASON_Spring

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(1)=Class'DHConstruction_PlatoonHQ_USSR'
    RestrictedConstructions(2)=Class'DHConstruction_PlatoonHQ_Germany'
    RestrictedConstructions(3)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(4)=Class'DH_45mmM1937GunConstruction'
    RestrictedConstructions(5)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(6)=Class'DH_Granatwerfer34MortarConstruction'
    RestrictedConstructions(7)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(8)=Class'DH_BM36MortarConstruction'
    RestrictedConstructions(9)=Class'DHConstruction_VehiclePool'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=1) // Unlimited total.

    // Allies constructions
    Constructions(5)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=90
    SpawningEnabledTime=80
    bScaleUpPhaseEndReinforcements=false
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=1100,AlliesReinforcements=1000)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=TigerReinf,VehicleClass=Class'DH_TigerTank_Ardennes',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=1,MaxActive=1) // Respawn 3:20.
    VehiclePools(1)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=3,MaxActive=1) // Respawn 3:20.
    VehiclePools(2)=(Tag=PakWagon,VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00.
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(4)=(Tag=T3485Bonus,VehicleClass=Class'DH_T3485Tank_Berlin',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=6,MaxActive=2) // Respawn 2:00.
    VehiclePools(5)=(VehicleClass=Class'DH_IS2Tank_Berlin',bIsInitiallyActive=true,RespawnTime=200.0,MaxSpawns=2,MaxActive=1) // Respawn 3:20.
    VehiclePools(6)=(VehicleClass=Class'DH_GMCTruckSupport_LL',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.
    VehiclePools(7)=(Tag=SU76Unlock,VehicleClass=Class'DH_SU76Destroyer_Berlin',RespawnTime=90.0,MaxSpawns=3,MaxActive=1) // Respawn 1:30.
    VehiclePools(8)=(Tag=ISU,VehicleClass=Class'DH_ISU152Destroyer_Berlin',RespawnTime=400.0,MaxSpawns=1,MaxActive=1) // Respawn 6:40.

    // --- Roles ---
    // DH_RKKA_GreatcoatEngineerLate: Combat Engineer
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PTRDWeapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_GreatcoatFireteamLeaderLate: Fireteam Leader
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(12)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(13)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(14)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')

    // DH_RKKA_GreatcoatGunnerLate: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_DP27LateWeapon')
    RoleItems(21)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_DT29Weapon')
    RoleItems(22)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_C96Weapon')
    RoleItems(23)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P08LugerWeapon')

    // DH_RKKA_GreatcoatRiflemanLate: Rifleman
    RoleItems(30)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_RKKA_GreatcoatSniperLate: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(41)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(42)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_GreatcoatSquadLeaderLate: Squad Leader
    RoleItems(50)=(Role=Class'DH_RKKA_GreatcoatSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=4)
    RoleItems(60)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')
    RoleItems(71)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon')
    RoleItems(72)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')

    // DH_VSAntiTank: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleGivenItems(80)=(Role=Class'DH_VSAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_VSRifleman: Rifleman
    RoleSettings(90)=(Role=Class'DH_VSRifleman',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(91)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_VG15Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(92)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT38Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSAntiTank: Tank Hunter
    RoleItems(100)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSAssault: Assault Trooper
    RoleSettings(110)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(110)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSGreatcoatFireteamLeader: Corporal
    RoleItems(120)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(122)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSGreatcoatSquadLeader: Sergeant
    RoleItems(130)=(Role=Class'DH_WSSGreatcoatSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSGunner: Machine-Gunner
    RoleSettings(140)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit,Value=3)
    RoleItems(140)=(Role=Class'DH_WSSGunner',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(141)=(Role=Class'DH_WSSGunner',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(142)=(Role=Class'DH_WSSGunner',Slot=SLOT_Secondary,Index=2,Item=None)

    // DH_WSSRifleman: Rifleman
    RoleSettings(150)=(Role=Class'DH_WSSRifleman',Setting=ROLE_Limit,Value=10)

    // DH_WSSTanker: Tank Crewman
    RoleSettings(160)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(160)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(161)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
