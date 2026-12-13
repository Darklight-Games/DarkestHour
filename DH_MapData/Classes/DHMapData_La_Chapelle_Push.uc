//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Chapelle_Push.
//==============================================================================

class DHMapData_La_Chapelle_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (medium confidence): Level description: weeks after D-Day, height of summer.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="Static Defense"
    AlliesUnitName="US 2nd Rangers"
    AxisUnitDescription="“American probes have been taking place in this sector since yesterday. Reconaissance reports enemy infantry forces enjoy tank support so, we can expect an energetic attack.|| However, La Chapelle lends itself to defense well. We have a platoon of anti-tank guns and some Panzer support. The rollbahn here must remain in our hands.Conduct the most determined defense. Strip the Ami's of their tank support and don't allow your squads to be outflanked. Hold each line of defense as long as possible but, if you must, fall back in good order”"
    AlliesUnitDescription="“Men, we have a real opportunity to advance the line in this area. La Chapelle is isolated from the main German forces. It is defended mainly by dismounted infantry and not a lot of them---considering the frontage they have to defend. Move the main thrust of your attack to take advantage of any weakness in the enemy line. Although the terrain is tight, you've still got room to manuever...use it.|| This started as a recon mission but, we may be able to take the town away from them this morning. We've got tanks in support. Try to keep the enemy AT men off their backs----we'll need the fire support they bring. The enemy has fortified the town so use your heads and your grenades. Let's get it done!”"

    // --- Round ---
    RoundDuration=30
    NumObjectiveWin=8
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=4,MaxActive=1) // Respawn 1:00.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIIINTank_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=4,MaxActive=1) // Respawn 1:00.
    VehiclePools(2)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(3)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(4)=(Tag=Sdkfz105,VehicleClass=Class'DH_Sdkfz105Transport_Camo',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 3:00.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(6)=(VehicleClass=Class'DH_WolverineTank_Early',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(7)=(VehicleClass=Class'DH_ShermanTank_Camo',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=10,MaxActive=2) // Respawn 1:00.
    VehiclePools(8)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(9)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:30, unlimited spawns.

    // --- Roles ---
    // DH_USrifleman2ndR: Rifleman
    RoleItems(0)=(Role=Class'DH_USrifleman2ndR',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(10)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleItems(10)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(20)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHFireteamLeader: Corporal
    RoleItems(30)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHMarksman: Marksman
    RoleSettings(40)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(40)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleSettings(50)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=1)
    RoleItems(60)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(61)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
