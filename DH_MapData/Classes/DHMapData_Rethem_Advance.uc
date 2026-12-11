//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rethem_Advance.
//==============================================================================

class DHMapData_Rethem_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 53rd Welsh Division at Rethem.
    Year=1945
    Month=4
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="2nd Kriegsmarine Division and SS"
    AlliesUnitName="53rd Welsh Division"
    AxisUnitDescription="Brtish units have been spotted advancing towards our sector. We've gathered all the forces in the area we can muster into an adhoc Kampfgruppe to defend the village. We will have some very limited armor available, so make the Panzers count."
    AlliesUnitDescription="We've been tasked with clearing a small German village today. Armor support is available. Exact enemy forces present are unknown, but expect a ragtag group of last ditch defenders."

    // --- Round ---
    RoundDuration=0 // No time limit.
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    BaseMunitionPercentages(0)=40.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.
    DangerZoneNeutral=192

    // --- Environment ---
    TempFahrenheit=62
    Season=SEASON_Spring

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak43ATGunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_PanzerfaustCrateConstruction',Limit=3,MaxActive=3)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=90
    PhaseEndReinforcements=(AxisReinforcements=17,AlliesReinforcements=17)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVJTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=1,MaxActive=1) // Respawn 3:00.
    VehiclePools(1)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)

    // Allies vehicles
    VehiclePools(3)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=6,MaxActive=1) // Respawn 1:00.

    // --- Roles ---
    // DH_BritishEngineer: Combat Engineer
    RoleGivenItems(0)=(Role=Class'DH_BritishEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(1)=(Role=Class'DH_BritishEngineer',Item="DH_Equipment.DHShovelItem_US")

    // DH_BritishSquadMG: Light Machine-Gunner
    RoleSettings(10)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)

    // DH_CanadianTanker1stHussars: Tank Crewman
    RoleSettings(20)=(Role=Class'DH_CanadianTanker1stHussars',Setting=ROLE_Limit,Value=2)

    // DH_WKAntiTank: Tank Hunter
    RoleSettings(30)=(Role=Class'DH_WKAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_WKAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(30)=(Role=Class'DH_WKAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WKRifleman: Rifleman
    RoleItems(40)=(Role=Class'DH_WKRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(41)=(Role=Class'DH_WKRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M9531Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WSSGreatcoatCombatEngineer: Combat Engineer
    RoleSettings(50)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Setting=ROLE_Limit,Value=1)
    RoleItems(50)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9531Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(51)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(52)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleGivenItems(50)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WSSGreatcoatFireteamLeader: Corporal
    RoleItems(60)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSTanker: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
