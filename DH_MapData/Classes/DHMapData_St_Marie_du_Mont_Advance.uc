//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-St_Marie_du_Mont_Advance.
//==============================================================================

class DHMapData_St_Marie_du_Mont_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 506th PIR at Sainte-Marie-du-Mont: D-Day.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="II/Artillerie-Regiment 191, 91. Infanterie Division"
    AlliesUnitName="506th Parachute Infantry Regiment"
    AxisUnitDescription="Originally formed as an Air Landing Division (Luftlandivision) trained, and equipped to be transported by air (i.e. transportable artillery, few heavy support weapons) to take part in Operation Tanne Ost, an aborted airborne operation in Scandinavia. Despite its name, the 91st was a regular Heer unit and spent its entire existence as an infantry division."
    AlliesUnitDescription="The regiment was initially formed during World War II at Camp Toccoa, Georgia, in 1942 where it earned its nickname, “Currahees”, after the camp's Currahee Mountain. Paratroopers in training ran from Camp Toccoa up Currahee Mountain and back with the shout “three miles up, three miles down!”. The Cherokee word, which translates to “Stand Alone”, also became the unit's motto. Members of the unit wear the spade symbol on the helmet outer and the Screaming Eagle patch (indicating membership in the 101st Airborne Division) on the left sleeve. Its first commanding officer was Colonel Robert F. Sink, and the 506th was sometimes referred to as the “Five-Oh-Sink”."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=6
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=72

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_Watchtower'
    RestrictedConstructions(1)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_AT57GunConstruction'
    RestrictedConstructions(4)=Class'DH_M5GunConstruction'
    RestrictedConstructions(5)=Class'DH_LeIG18GunConstruction'

    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=105
    PhaseEndReinforcements=(AxisReinforcements=24,AlliesReinforcements=21)

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_OpelBlitzSupport_CamoOne',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 2:00, unlimited spawns.

    // Allies vehicles
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_DDay',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=10,MaxActive=1) // Respawn 1:30.

    // --- Roles ---
    // DH_USAntiTank506101st: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank506101st',Setting=ROLE_Limit,Value=2)

    // DH_USCorporal506101st: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USPlatoonMG506101st: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_USPlatoonMG506101st',Setting=ROLE_Limit,Value=2)

    // DH_USRadioOperator506101st: Radio Operator
    RoleItems(30)=(Role=Class'DH_USRadioOperator506101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USRifleman506101st: Rifleman
    RoleItems(40)=(Role=Class'DH_USRifleman506101st',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(50)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTank: Tank Hunter
    RoleItems(60)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(61)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHMarksman: Marksman
    RoleSettings(80)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(80)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleItems(90)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon')
}
