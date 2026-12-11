//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Stoumont_Push.
//==============================================================================

class DHMapData_Stoumont_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Kampfgruppe Peiper at Stoumont.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="1.SS, Leibstandarte, KG Peiper, assisted by 1 company from FJR 6"
    AlliesUnitName="30th ID, 119th Regiment, 3rd Battalion"
    AxisUnitDescription="From: Kampfgruppe Peiper||To: HQ 1st SS Panzer Divison Liebstandarte||“We have succeeded in taking La Gleize and Cheneux and now must take Stoumont. There are indications the Americans defending Stoumont are not well prepared.||We will use all possible speed and aggression to overwhelm their defense. Nothing will slow us down.”"
    AlliesUnitDescription="From: 3rd Bn., 119th Infantry Regt.||To: HQ 30th US Infantry Division||“Fleeing soldiers report that a large German unit spent the night in the forest between Stoumont and La Gleize.||It is only a matter of time before they launch an attack. We are not prepared for such and attack but must do our best until our armored reinforcements arrive”||Maj. McCowen"

    // --- Round ---
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Environment ---
    Season=SEASON_Winter

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=panther2,VehicleClass=Class'DH_PantherGTank_SnowTwo',RespawnTime=150.0,MaxSpawns=4,MaxActive=1) // Respawn 2:30.
    VehiclePools(1)=(Tag=PanzerIV,VehicleClass=Class'DH_PanzerIVHTank_SnowTwo',RespawnTime=60.0,MaxSpawns=16,MaxActive=2) // Respawn 1:00.
    VehiclePools(2)=(Tag=kingtiger,VehicleClass=Class'DH_Tiger2BTank_Ardennes',RespawnTime=30.0,MaxSpawns=1,MaxActive=1) // Respawn 30 seconds.

    // Allies vehicles
    VehiclePools(3)=(Tag=Jackson,VehicleClass=Class'DH_JacksonTank_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.
    VehiclePools(4)=(Tag=Sherman76,VehicleClass=Class'DH_ShermanTank_M4A376W_Snow',RespawnTime=60.0,MaxSpawns=16,MaxActive=2) // Respawn 1:00.
    VehiclePools(5)=(Tag=m16,VehicleClass=Class'DH_M16Halftrack_Snow',bIsInitiallyActive=true,RespawnTime=600.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 10:00.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(10)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WSSCombatEngineer_Snow: Combat Engineer
    RoleItems(20)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(21)=(Role=Class'DH_WSSCombatEngineer_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSFireteamLeader_Winter: Corporal
    RoleItems(30)=(Role=Class'DH_WSSFireteamLeader_Winter',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSSquadLeader_Snow: Sergeant
    RoleItems(40)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(41)=(Role=Class'DH_WSSSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleGivenItems(40)=(Role=Class'DH_WSSSquadLeader_Snow',Item="DH_Weapons.DH_PanzerFaustWeapon")
}
