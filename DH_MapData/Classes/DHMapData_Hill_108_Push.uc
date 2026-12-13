//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hill_108_Push.
//==============================================================================

class DHMapData_Hill_108_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Level description: 17th June 1944.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="352 Infanterie Division"
    AlliesUnitName="29th Infantry Division"
    AxisUnitDescription="From: 1. Kompanie, Fusilier Battalion||To: HQ 352nd Infantrie Division||Battalion strength units of US 29th Infantry Division continue to advance through our sector.||There are confirmed sightings of units moving in the direction of Position Gletscher. No enemy armor was observed. They are currently less than 1 Km distant.||Contact imminent."
    AlliesUnitDescription="From: HQ 2nd US Ranger Battalion||To: HQ 29th Infantry Division||“Roger, continue to lead the Divisions's advance on St. Lo. by taking Hill 108.||Best of luck to you.”"

    // --- Round ---
    RoundDuration=24
    NumObjectiveWin=9
    AxisReinforcementInterval=25
    AlliesReinforcementInterval=25

    // --- Environment ---
    TempFahrenheit=60

    // --- Vehicles ---
    MaxTeamVehicles(1)=1 // Allies.

    // Allies vehicles
    VehiclePools(0)=(Tag=stuart,VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.

    // --- Roles ---
    // DH_USEngineer29th: Combat Engineer
    RoleGivenItems(0)=(Role=Class'DH_USEngineer29th',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USSniper29th: Sniper
    RoleSettings(10)=(Role=Class'DH_USSniper29th',Setting=ROLE_Limit,Value=2)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(20)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTankC: Tank Hunter
    RoleSettings(30)=(Role=Class'DH_WHAntiTankC',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(30)=(Role=Class'DH_WHAntiTankC',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHMarksman: Marksman
    RoleSettings(40)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(40)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
}
