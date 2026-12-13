//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Gleize_Advance.
//==============================================================================

class DHMapData_La_Gleize_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Description dates 18 December 1944.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="Kamfgruppe “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="30th ID, 119th regiment, 3rd batallion, Major Mc Cown"
    AxisUnitDescription="December 18th, 1944.  After we succesfully took the nearby town of Stavelot this morning, we intended to cross the bridges at Trois ponts, but the Americans blew them up as we arrived.  Now we are forced to take La Gleize in order to continue our march toward the Meuse.  The enemy is reported to be low on equipment.  You're expected to take this village without delay.  Fürs Vaterland!  "
    AlliesUnitDescription="December 18th, 1944.  This afternoon our radio reported that the Germans took Stavelot and our forces were repulsed from Trois Ponts.  We expect them to head your way now.  We've setup a defence on the East side of the village.  Armor reinforcements are in route from Stoumont.  Be prepared to deal with enemy armor until then.  Hold the village at all costs!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.49

    // --- Environment ---
    TempFahrenheit=26
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_M116GunConstruction'

    // Allies constructions
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_AT57GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_M5GunConstruction',Limit=-1,MaxActive=1) // Unlimited total.
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=3,MaxActive=2)

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=27)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=PIV,VehicleClass=Class'DH_PanzerIVJTank_SnowOne',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=2) // Respawn 1:10, unlimited spawns.
    VehiclePools(1)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_SnowTwo',RespawnTime=160.0,MaxSpawns=5,MaxActive=1) // Respawn 2:40.
    VehiclePools(2)=(Tag=KT,VehicleClass=Class'DH_Tiger2BTank_ArdennesSnow332',RespawnTime=180.0,MaxSpawns=2,MaxActive=1) // Respawn 3:00.
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_WirbelwindTank_Snow',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 5:00.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport_SnowOne',bIsInitiallyActive=true,RespawnTime=210.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:30, unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_SdKfz2519DTransport_Snow',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=2,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:30.

    // Allies vehicles
    VehiclePools(7)=(Tag=Sherman75,VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=70.0,MaxSpawns=255,MaxActive=1) // Respawn 1:10, unlimited spawns.
    VehiclePools(8)=(Tag=Wolverine,VehicleClass=Class'DH_WolverineTank_Snow',RespawnTime=85.0,MaxSpawns=3,MaxActive=1) // Respawn 1:25.
    VehiclePools(9)=(Tag=Sherman76,VehicleClass=Class'DH_ShermanTank_M4A376W_Snow',RespawnTime=100.0,MaxSpawns=4,MaxActive=1) // Respawn 1:40.
    VehiclePools(10)=(Tag=Sherman105,VehicleClass=Class'DH_ShermanTank_M4A3105_Snow',RespawnTime=110.0,MaxSpawns=1,MaxActive=1) // Respawn 1:50.
    VehiclePools(11)=(Tag=M36Jackson,VehicleClass=Class'DH_JacksonTank_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.
    VehiclePools(12)=(VehicleClass=Class'DH_GMCTruckSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Snow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00.
    VehiclePools(14)=(VehicleClass=Class'DH_WillysJeep_Snow',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 10:00, unlimited spawns.

    // --- Roles ---
    // DH_USCorporalWinter: Corporal
    RoleItems(0)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USCorporalWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USSquadMGWinter: Light Machine-Gunner
    RoleSettings(10)=(Role=Class'DH_USSquadMGWinter',Setting=ROLE_Limit,Value=3)

    // DH_WSSAssault_Snow: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_WSSAssault_Snow',Setting=ROLE_Limit,Value=5)

    // DH_WSSCombatEngineer_Snow: Combat Engineer
    RoleSettings(30)=(Role=Class'DH_WSSCombatEngineer_Snow',Setting=ROLE_Limit,Value=4)

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleItems(40)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(41)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WSSGunner_Snow: Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_WSSGunner_Snow',Setting=ROLE_Limit,Value=3)

    // DH_WSSMarksman_Snow: Marksman
    RoleSettings(60)=(Role=Class'DH_WSSMarksman_Snow',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WSSMarksman_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSRadioman: Radio Operator
    RoleItems(70)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')
    RoleItems(71)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Secondary,Index=1,Item=Class'DH_ViSWeapon')
    RoleItems(72)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Grenade,Index=0,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(73)=(Role=Class'DH_WSSRadioman',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')

    // DH_WSSRifleman_Snow: Rifleman
    RoleItems(80)=(Role=Class'DH_WSSRifleman_Snow',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleItems(90)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleGivenItems(90)=(Role=Class'DH_WSSSquadLeader_Snow',Item="DH_Weapons.DH_PanzerfaustWeapon")
}
