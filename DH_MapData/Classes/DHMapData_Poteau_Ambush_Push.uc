//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Poteau_Ambush_Push.
//==============================================================================

class DHMapData_Poteau_Ambush_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Kampfgruppe Hansen at Poteau.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="1.SS Leibstandarte “Kampfgruppe Hansen”"
    AlliesUnitName="14th Cavalry Group"
    AxisUnitDescription="With the help of the fog, Kampfgruppe Hansen of the 1.SS Leibstandarte. Acheived a perfect ambush on the US 14th Cavalry Group. Now, move on to the town of Poteau and finish them off."
    AlliesUnitDescription="Our Convoy has been ambushed on the road between Poteau and Recht. Fall back to Poteau and set up a defence quickly!"

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=9
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.
    VehiclePools(1)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.

    // --- Roles ---
    // DH_WSSAntiTank_Autumn: Tank Hunter
    RoleSettings(0)=(Role=Class'DH_WSSAntiTank_Autumn',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(0)=(Role=Class'DH_WSSAntiTank_Autumn',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WSSMarksman_Autumn: Marksman
    RoleSettings(10)=(Role=Class'DH_WSSMarksman_Autumn',Setting=ROLE_Limit,Value=1)
    RoleItems(10)=(Role=Class'DH_WSSMarksman_Autumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(20)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
}
