//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Foy_Push.
//==============================================================================

class DHMapData_Foy_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): 506th PIR takes Foy.
    Year=1945
    Month=1

    // --- Briefing ---
    AxisUnitName="Pionier-Abteilung 26 from 26th Volksgrenadier Engineer Battalion and 244th Assault Gun Brigade"
    AlliesUnitName="Item Company, 3rd Battalion, 506th PIR, 101st Airborne"
    AxisUnitDescription="From: HQ Volksgrenadier Division 26||To: Pionier-Abteilung 26||You are tasked with the defense of Foy.||Be on your guard for attack by paratrooper infantry. Elements of American 101st Div. are confirmed in your area.||To support your defense, Sturmgeschutze III will be provided to you from the Division Reserve.||Use the ruined town as your fortifications. This Division expects the utmost from your unit; I know we will receive it."
    AlliesUnitDescription="From: HQ 506th Parachute Infantry Regiment||To: Item Company, 3nd Battalion||Commence offensive operations in FOY.||2nd BN, will attack the town of FOY from the West of the town.||3rd BN will assault from the South.||Recommend your men move aggressively using the ruins as cover. Vital you keep good communications and do not get seperated in the town.Work as a team, clear the houses and watch your flanks."

    // --- Round ---
    RoundDuration=35
    NumObjectiveWin=14
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.55

    // --- Environment ---
    TempFahrenheit=28

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(Tag=StugIIIG,VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',RespawnTime=60.0,MaxSpawns=2,MaxActive=1) // Respawn 1:00.
    VehiclePools(1)=(Tag=Sdkfz105,VehicleClass=Class'DH_Sdkfz105TransportArmored_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.

    // --- Roles ---
    // DH_USAntiTankWinter: Anti-Tank Soldier
    RoleItems(0)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USAntiTankWinter',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USEngineerWinter: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USEngineerWinter',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USMortarmanWinter: Mortar Operator
    RoleItems(20)=(Role=Class'DH_USMortarmanWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USRadioOperatorWinter: Radio Operator
    RoleItems(30)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1A1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(31)=(Role=Class'DH_USRadioOperatorWinter',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_WHFireteamLeader_Snow: Corporal
    RoleItems(40)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(41)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(42)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHMarksman_Snow: Marksman
    RoleSettings(50)=(Role=Class'DH_WHMarksman_Snow',Setting=ROLE_Limit,Value=1)
    RoleItems(50)=(Role=Class'DH_WHMarksman_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSquadLeader_Snow: Sergeant
    RoleItems(60)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
}
