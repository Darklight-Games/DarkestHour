//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hurtgenwald_Push.
//==============================================================================

class DHMapData_Hurtgenwald_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (medium confidence): 28th Division in the Hürtgen Forest.
    Year=1944
    Month=11

    // --- Briefing ---
    AxisUnitName="12 Volksgrenadier Division, Infanterie Regiment 27"
    AlliesUnitName="28th Infantry Division, 5th Armored Division"
    AxisUnitDescription="A major American offensive is attempting to encircle us.  Our defensive line at Raffelsbrand will cause a major setback to their movement in the Huertgen forest.  The Americans must be prevented from advancing at all costs."
    AlliesUnitDescription="German defensive strongpoints litter the forest surrounding the Raffelsbrand crossing.  German pillbox lines house heavy anti-tank guns.  Our objective is to clear and capture these pillboxes to secure the crossing to Vossenack."

    // --- Round ---
    RoundDuration=40
    NumObjectiveWin=10
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15

    // --- Environment ---
    TempFahrenheit=0
    Season=SEASON_Autumn

    // --- Vehicles ---
    MaxTeamVehicles(1)=1 // Allies.

    // Allies vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A3105_Howitzer',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1) // Respawn 2:00.
    VehiclePools(1)=(Tag=ShermanJumbo,VehicleClass=Class'DH_ShermanTank_M4A3E2_Jumbo',RespawnTime=120.0,MaxSpawns=6,MaxActive=1) // Respawn 2:00.

    // --- Roles ---
    // DH_USTanker743rd: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTankC: Tank Hunter
    RoleItems(10)=(Role=Class'DH_WHAntiTankC',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHFireteamLeaderC: Corporal
    RoleItems(20)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon')
    RoleItems(21)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHSquadLeaderC: Sergeant
    RoleItems(30)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
}
