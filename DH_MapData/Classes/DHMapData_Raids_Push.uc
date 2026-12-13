//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Raids_Push.
//==============================================================================

class DHMapData_Raids_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Level description: June 25th 1944 (fictional scenario).
    Year=1944
    Month=6
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="1/948 Regiment 275 Grenadier Division"
    AlliesUnitName="9th Battalion, Parachute Regiment/ Royal Scots Greys"
    AxisUnitDescription="From: HQ 275th Infanterie Division||To: 1. Abteilung, 984 Grenadiere Regiment||British Paratroopers have executed landings all around your position at Raids. Be prepared for them to link up with medium armored forces reported moving into your sector.||Raids is a critical element of our supply lines needed to opppose the invasion landings. You must destroy the enemy forces and retain control of Raids.||A detachment of assault guns is moving now to your support. Hold your positions!"
    AlliesUnitDescription="From: HQ 3rd Parachute Brigade||To: 9th Battalion, Parachute Regiment||Advance on Raids with utmost speed and take control of the village.||You will link up on the West side with tanks of Royal Scots Greys.||Aerial reconaissance reports German self-propelled guns in the immediate area. Larger German units are moving toward Raids from the East so speed is of the essence.||Use your armoured support well, it is likely the key to victory."

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=8
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=2 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Stug3GDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=2) // Respawn 2:00.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIIINTank_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=2) // Respawn 2:00.

    // Allies vehicles
    VehiclePools(2)=(Tag=CromwellTank,VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=4,MaxActive=2) // Respawn 2:00.
    VehiclePools(3)=(VehicleClass=Class'DH_AchillesTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=2) // Respawn 2:00.
    VehiclePools(4)=(VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=6,MaxActive=2) // Respawn 30 seconds.

    // --- Roles ---
    // DH_BritishSergeantOx_Bucks: Corporal
    RoleItems(0)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1928_50rndWeapon')

    // DH_BritishTanker7th: Tank Crewman
    RoleSettings(10)=(Role=Class'DH_BritishTanker7th',Setting=ROLE_Limit,Value=4)

    // DH_WHMarksman: Marksman
    RoleSettings(20)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(20)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(30)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
}
