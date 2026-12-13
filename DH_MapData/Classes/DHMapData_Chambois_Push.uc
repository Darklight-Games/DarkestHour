//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Chambois_Push.
//==============================================================================

class DHMapData_Chambois_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): 90th Division at Chambois: Falaise Gap.
    Year=1944
    Month=8

    // --- Briefing ---
    AxisUnitName="Various Units of 5. Armee and 7. Armee"
    AlliesUnitName="359th Infantry Regiment, 90th Infantry Division"

    // --- Round ---
    RoundDuration=40
    NumObjectiveWin=10
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Allies vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00.

    // --- Roles ---
    // DH_FJAntiTank: Tank Hunter
    RoleItems(0)=(Role=Class'DH_FJAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_FJAntiTank',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(2)=(Role=Class'DH_FJAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_FJAssault: Assault Trooper
    RoleItems(10)=(Role=Class'DH_FJAssault',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_FJGunner: Machine-Gunner
    RoleItems(20)=(Role=Class'DH_FJGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_FJMarksman: Marksman
    RoleSettings(30)=(Role=Class'DH_FJMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(30)=(Role=Class'DH_FJMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_FJSquadLeader: Sergeant
    RoleSettings(40)=(Role=Class'DH_FJSquadLeader',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(41)=(Role=Class'DH_FJSquadLeader',Setting=ROLE_LimitOver44,Value=1)

    // DH_USPlatoonMG3rd: Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USPlatoonMG3rd',Setting=ROLE_Limit,Value=2)

    // DH_USSquadMG3rd: Light Machine-Gunner
    RoleSettings(60)=(Role=Class'DH_USSquadMG3rd',Setting=ROLE_Limit,Value=3)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
}
