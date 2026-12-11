//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Yaryshivka_Domination.
//==============================================================================

class DHMapData_Armored_Yaryshivka_Domination extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Domination'
    // Date (high confidence): Level description: Spring 1943, dying days of the Donets campaign (fictional clash).
    Year=1943
    Month=3
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Großdeutschland Panzergrenadier Division"
    AlliesUnitName="69th Soviet Army"
    AxisUnitDescription="Your objective is to continue the offensive in the direction of Belgorod and continue to push the Soviet 40th and 69th armies in front of you. We have been engaged with these armies since the start of March. The offensive will not last much longer as our troops are exhausted and the weather is turning for the worst, so make the best of the time and resources you have."
    AlliesUnitDescription="We have been engaged with the Germans since the the start of March and are falling back on Belgorod. Target their heavy Tiger tanks first, as if we can dent them here and the rains arrive as expected, their offensive will grind to a halt."

    // --- Round ---
    RoundDuration=60
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.55
    BaseMunitionPercentages(0)=80.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=85
    Season=SEASON_Spring

    // --- Vehicles ---
    MaxTeamVehicles(0)=15 // Axis.
    MaxTeamVehicles(1)=15 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGEarlyTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVF1Tank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_TigerTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1) // Respawn 2:00.
    VehiclePools(4)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIIILTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(7)=(VehicleClass=Class'DH_T3476_43Tank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=5) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_KV1sTank_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_BA64ArmoredCar',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_ISU152Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // --- Roles ---
    // DH_RKKA_GreenTelogreikaAntiTank: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_GreenTelogreikaAntiTank',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_GreenTelogreikaFireteamLeader: Fireteam Leader
    RoleSettings(10)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_GreenTelogreikaFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_GreenTelogreikaGunner: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_GreenTelogreikaGunner',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_GreenTelogreikaRadioOperatorEarly: Radio Operator
    RoleSettings(30)=(Role=Class'DH_RKKA_GreenTelogreikaRadioOperatorEarly',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_GreenTelogreikaRifleman: Rifleman
    RoleItems(40)=(Role=Class'DH_RKKA_GreenTelogreikaRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_GreenTelogreikaSniper: Sniper
    RoleSettings(50)=(Role=Class'DH_RKKA_GreenTelogreikaSniper',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_GreenTelogreikaSquadLeader: Squad Leader
    RoleSettings(60)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(61)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'SVT40AmmoPouch')

    // DH_RKKA_TankCrewman: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_RKKA_TankCrewman',Setting=ROLE_Limit,Value=15)
    RoleItems(70)=(Role=Class'DH_RKKA_TankCrewman',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(81)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(82)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_GLWeapon')
    RoleGivenItems(80)=(Role=Class'DH_WHAntiTank',Item="")

    // DH_WHAssault: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=4)

    // DH_WHFireteamLeader: Corporal
    RoleSettings(100)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)

    // DH_WHMarksman: Marksman
    RoleItems(120)=(Role=Class'DH_WHMarksman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ViSWeapon')

    // DH_WHRadioman: Radio Operator
    RoleSettings(130)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)

    // DH_WHSquadLeader: Sergeant
    RoleSettings(140)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)

    // DH_WHTanker: Tank Crewman
    RoleSettings(150)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=15)
    RoleItems(150)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
