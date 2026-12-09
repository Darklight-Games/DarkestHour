//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Konigsplatz_Push.
//==============================================================================

class DHMapData_Konigsplatz_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): RO Hist and Tac Guide: Königsplatz, Berlin, 30 April 1945.
    Year=1945
    Month=4
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Kampfgruppe 'Babick'"
    AlliesUnitName="756 Rifle Regiment of 150 Rifle Division"
    AxisUnitDescription="The last Axis troops, under SS-Obersturmführer Babick. The backbone of this little force was made up of Waffen SS volunteers from 2 of the SS armoured divisions that had retreated into the city. They were supported by a mix of Naval Infantry and clerks, holed up inside the Reichstag itself. ||Objectives:||Hold onto at least one of the Objectives to win. There a total of 5 landmarks to be held across the Königsplatz, including the final approach to the Reichstag. You have one Tiger in support, as well as Panzerfausts available."
    AlliesUnitDescription="A battalion of Komsomol members, under Captain Neustroyev. These men were volunteers, Communist party stalwarts, all vying for the opportunity to be in at the finish as the Hitlerite invaders were finally crushed.||Objectives||Take the sequence of 5 Objectives, starting with the Moltke Monument, then work your way across the Königsplatz to take the approach to the Reichstag itself. You have plentiful artillery to keep the Germans at bay, plus tank support from T-34s and heavy IS-2s. Be careful to protect your tanks from enemy infantry."

    // --- Round ---
    RoundDuration=20
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    BaseMunitionPercentages(0)=50.0 // Axis.

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=170.0,MaxSpawns=2,MaxActive=1) // Respawn 2:50.
    VehiclePools(1)=(Tag=PIV,VehicleClass=Class'DH_PanzerIVJTank',RespawnTime=180.0,MaxSpawns=1,MaxActive=1) // Respawn 3:00.
    VehiclePools(2)=(Tag=KT,VehicleClass=Class'DH_Tiger2BTank_Ardennes',RespawnTime=60.0,MaxSpawns=1,MaxActive=1) // Respawn 1:00.
    VehiclePools(3)=(Tag=Tiger,VehicleClass=Class'DH_TigerTank_Ardennes',bIsInitiallyActive=true,RespawnTime=55.0,MaxSpawns=1,MaxActive=1) // Respawn 55 seconds.
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_Berlin',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // Allies vehicles
    VehiclePools(5)=(VehicleClass=Class'DH_IS2Tank_Berlin',bIsInitiallyActive=true,RespawnTime=152.0,MaxSpawns=4,MaxActive=1) // Respawn 2:32.
    VehiclePools(6)=(VehicleClass=Class'DH_T3485Tank_Berlin',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=12,MaxActive=2) // Respawn 2:00.
    VehiclePools(7)=(VehicleClass=Class'DH_SU76Destroyer_Berlin',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=4,MaxActive=1) // Respawn 1:20.

    // --- Roles ---
    // DH_RKKA_GreatcoatAssaultLate: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_STG44Weapon')

    // DH_RKKA_GreatcoatEngineerLate: Combat Engineer
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPS43Weapon')

    // DH_RKKA_GreatcoatFireteamLeaderLate: Fireteam Leader
    RoleItems(20)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(21)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')

    // DH_RKKA_GreatcoatGunnerLate: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',Setting=ROLE_Limit,Value=3)
    RolePawns(30)=(Role=Class'DH_RKKA_GreatcoatGunnerLate',PawnClass=Class'DH_SovietGreatcoatGreyBagLatePawn',Weight=1.0)

    // DH_RKKA_GreatcoatRiflemanLate: Rifleman
    RoleItems(40)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon')
    RolePawns(40)=(Role=Class'DH_RKKA_GreatcoatRiflemanLate',PawnClass=Class'DH_SovietGreatcoatGreyLatePawn',Weight=1.0)

    // DH_RKKA_GreatcoatSniperLate: Sniper
    RoleSettings(50)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_RKKA_GreatcoatSniperLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')

    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=5)
    RolePawns(60)=(Role=Class'DH_RKKA_StandardAssaultLate',PawnClass=Class'DH_SovietTunicNocoatLatePawn',Weight=1.0)

    // DH_RKKA_StandardSquadLeaderLate: Squad Leader
    RoleItems(70)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleItems(80)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPS43Weapon')
    RoleItems(81)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon')

    // DH_VSAntiTank: Tank Hunter
    RoleSettings(90)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=2)

    // DH_VSAssault: Assault Trooper
    RoleSettings(100)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=1)

    // DH_WSSGreatcoatCombatEngineer: Combat Engineer
    RoleGivenItems(110)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Item="DH_Weapons.DH_SatchelChargeSmallWeapon")

    // DH_WSSGreatcoatFireteamLeader: Corporal
    RoleItems(120)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')

    // DH_WSSGreatcoatGunner: Machine-Gunner
    RoleSettings(130)=(Role=Class'DH_WSSGreatcoatGunner',Setting=ROLE_Limit,Value=3)

    // DH_WSSGreatcoatRifleman: Rifleman
    RoleSettings(140)=(Role=Class'DH_WSSGreatcoatRifleman',Setting=ROLE_Limit,Value=4)

    // DH_WSSTanker: Tank Crewman
    RoleSettings(150)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(150)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
}
