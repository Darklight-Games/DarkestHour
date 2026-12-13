//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Bois_Jacques_Push.
//==============================================================================

class DHMapData_Bois_Jacques_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Level description: December 1944, Bastogne.
    Year=1944
    Month=12

    // --- Briefing ---
    AxisUnitName="2nd Panzer Division"
    AlliesUnitName="101st, 506th Parachute Infantry Regiment, Easy Company"
    AxisUnitDescription="|From: HQ LVIII Armee-Korps||To:  Kdr. 2. Panzer-Division||Bastogne must be taken.|Otherwise it will remain an abscess on our lines of communication. We must clear out the whole of Bastogne and then march on.|You will assign a Regiment to break through the American positions in the Bois Jacques.|Be watchful in this difficult terrain; it is Heaven for the tank-killer team.|Protect your tanks as they advance, we have none to spare."
    AlliesUnitDescription="|From:HQ 101st US Airborne Division||To: CO 506th Parachute Infrantry Regt.||Your orders are to hold on to your positions in BOIS JACQUES.|Patton is heading our way and when he gets here we will start taking ground back!|Foy will be first on your list. But, we can't take Foy from Brussels.|Hang on to what you've got. I've got no tanks for you. You'll have to hold it with what you've got: Bazookas and TNT."

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=4
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10

    // --- Environment ---
    TempFahrenheit=16
    Season=SEASON_Winter

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PantherGTank_ArdennesTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.
    VehiclePools(1)=(VehicleClass=Class'DH_StuH42Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.

    // --- Roles ---
    // DH_Ardennes_WSSTanker: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_Ardennes_WSSTanker',Setting=ROLE_Limit,Value=2)

    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleItems(10)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USCorporalWinter: Corporal
    RoleSettings(20)=(Role=Class'DH_USCorporalWinter',Setting=ROLE_Limit,Value=1)

    // DH_USMortarmanWinter: Mortar Operator
    RoleItems(30)=(Role=Class'DH_USMortarmanWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USRiflemanWinter: Rifleman
    RoleItems(40)=(Role=Class'DH_USRiflemanWinter',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1A1CarbineWeapon')

    // DH_USSergeantWinter: Sergeant
    RoleSettings(50)=(Role=Class'DH_USSergeantWinter',Setting=ROLE_Limit,Value=1)

    // DH_WHFireteamLeader_Snow: Corporal
    RoleItems(60)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98Weapon')
    RoleItems(61)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon')

    // DH_WHMarksman_Greatcoat_Winter: Marksman
    RoleSettings(70)=(Role=Class'DH_WHMarksman_Greatcoat_Winter',Setting=ROLE_Limit,Value=1)

    // DH_WHSquadLeader_Snow: Sergeant
    RoleSettings(80)=(Role=Class'DH_WHSquadLeader_Snow',Setting=ROLE_Limit,Value=1)
    RoleItems(80)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
}
