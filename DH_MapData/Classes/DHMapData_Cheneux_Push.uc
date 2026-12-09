//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Cheneux_Push.
//==============================================================================

class DHMapData_Cheneux_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Description dates December 18 1944.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="1.SS, Leibstandarte, KG Peiper, assisted by 1 company of Fallschirmjäger from FJr 6, regiment 3"
    AlliesUnitName="30th ID, 119th regiment, 3rd battalion, Major McCown."
    AxisUnitDescription="December 18, 1944. While the bulk of our KG is attacking La Gleize, a smaller detachment has been directed towards Cheneux, our mission is to take the bridge at all costs, and chase the Amerikaners out of the village. Failure is not an option!"
    AlliesUnitDescription="December 18, 1944. The German forces are attacking La Gleize this very moment, aircraft reconnaisance reported that a column of German soldiers and vehicles are heading our way. We must hold Cheneux and it's precious bridge at all costs!"

    // --- Round ---
    RoundDuration=5
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.45

    // --- Environment ---
    TempFahrenheit=18
    Season=SEASON_Winter

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_StuH42Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=3,MaxActive=255) // Respawn 45 seconds, unlimited active.
    VehiclePools(1)=(VehicleClass=Class'DH_Stug3GDestroyer_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=3,MaxActive=255) // Respawn 30 seconds, unlimited active.

    // Allies vehicles
    VehiclePools(2)=(VehicleClass=Class'DH_M7Priest_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=255) // Respawn 2:00, unlimited active.
    VehiclePools(3)=(VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=2,MaxActive=255) // Respawn 30 seconds, unlimited active.

    // --- Roles ---
    // DH_12thSSRadioman: Radio Operator
    RoleItems(0)=(Role=Class'DH_12thSSRadioman',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(10)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleItems(20)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USEngineerWinter: Combat Engineer
    RoleSettings(30)=(Role=Class'DH_USEngineerWinter',Setting=ROLE_Limit,Value=1)
    RoleItems(30)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(31)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Secondary,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleGivenItems(30)=(Role=Class'DH_USEngineerWinter',Item="")

    // DH_USPlatoonMGWinter: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USPlatoonMGWinter',Setting=ROLE_Limit,Value=2)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WSSAssault_Snow: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WSSAssault_Snow',Setting=ROLE_Limit,Value=5)

    // DH_WSSGreatcoatMarksman: Marksman
    RoleSettings(70)=(Role=Class'DH_WSSGreatcoatMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(70)=(Role=Class'DH_WSSGreatcoatMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleItems(80)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
}
