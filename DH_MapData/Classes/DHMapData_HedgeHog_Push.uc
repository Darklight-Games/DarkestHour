//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-HedgeHog_Push.
//==============================================================================

class DHMapData_HedgeHog_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): RO Hist and Tac Guide: Hedgehog, Ukraine, 28 June 1944.
    Year=1944
    Month=6
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Kampfgruppe 18"
    AlliesUnitName="8 Guards Mechanised Brigade"
    AxisUnitDescription="Another German Kampfgruppe, based on units from the 18th PanzerGrenadier Division, retreating in the face of massive Soviet assaults as Army Group Centre is destroyed around them.||Objectives:||You have 3 sets of buildings to defend and you must retain control of at least one of them until the end. If the Soviets should take one you will need to try and retake it or the Soviets will inevitably win. Remember that you have artillery support and can use it as a 'curtain' to hold the Soviet attacks back."
    AlliesUnitDescription="A Rifle Battalion of 8th Guards Mechanised Brigade, as the lead elements of 3rd Guards Mechanised Corps. The unit is pursuing the retreating Germans as rapidly as possible with the clear aim of preventing any from escaping the vast encirclements taking place.||Objectives:||You need to take all 3 of the sets of buildings. The Germans are spread thinly trying to hold them all and it becomes a question of coordinating your efforts to chew off one Objective after another, without losing any to German counterattacks."

    // --- Round ---
    RoundDuration=20
    NumObjectiveWin=3
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=15

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoThree',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(2)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1) // Respawn 1:00, unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_UniversalCarrierTransport',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.

    // --- Roles ---
    // DH_RKKA_StandardAntiTank: Anti-Tank Soldier
    RoleItems(0)=(Role=Class'DH_RKKA_StandardAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_StandardFireteamLeaderLate: Fireteam Leader
    RoleItems(10)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_StandardGunnerLate: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_RKKA_StandardGunnerLate',Setting=ROLE_Limit,Value=2)
    RoleItems(20)=(Role=Class'DH_RKKA_StandardGunnerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_StandardRiflemanLate: Rifleman
    RoleItems(30)=(Role=Class'DH_RKKA_StandardRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_StandardSniperLate: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_StandardSniperLate',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_StandardSniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)

    // DH_WHAssault: Assault Trooper
    RoleItems(60)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon')

    // DH_WHFireteamLeader: Corporal
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(80)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
