//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Maupertus_Push.
//==============================================================================

class DHMapData_Maupertus_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (confirmed confidence): Confirmed by lead leveler: fictional version of the Maupertus_Advance location, same date.
    Year=1944
    Month=6
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="3. Fallschirmjäger-Division"
    AlliesUnitName="6th Airborne Division, Ox and Bucks Regiment, 2nd Battalion"
    AxisUnitDescription="Achtung! Enemy infantry to the West, wake up now and repel them! Man the trenches and hold the village of Maupertus at all costs. "
    AlliesUnitDescription="Bloody Hell! We have been blown off course, I dont even think we are in the right sector... Never mind, I saw some Krauts in that village, overrun their perimeter defenses now and push them out! Keep moving and keep them on their back foot, Good luck men."

    // --- Round ---
    RoundDuration=31
    NumObjectiveWin=13
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=12

    // --- Vehicles ---
    // Allies vehicles
    VehiclePools(0)=(Tag=DH_StuartFactory_British,VehicleClass=Class'DH_StuartTank_British',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.

    // --- Roles ---
    // DH_BritishLanceCorporalOx_Bucks: Lance Corporal
    RoleSettings(0)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_BritishSergeantOx_Bucks: Corporal
    RoleSettings(10)=(Role=Class'DH_BritishSergeantOx_Bucks',Setting=ROLE_Limit,Value=3)

    // DH_FJFireteamLeader: Corporal
    RoleSettings(20)=(Role=Class'DH_FJFireteamLeader',Setting=ROLE_Limit,Value=3)

    // DH_FJGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_FJGunner',Setting=ROLE_Limit,Value=4)

    // DH_FJMarksman: Marksman
    RoleSettings(40)=(Role=Class'DH_FJMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(40)=(Role=Class'DH_FJMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_FJSquadLeader: Sergeant
    RoleSettings(50)=(Role=Class'DH_FJSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(51)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Primary,Index=2,Item=None)
}
