//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Nyiregyhaza_Push.
//==============================================================================

class DHMapData_Nyiregyhaza_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Pliyev's cavalry-mechanised group at Nyíregyháza.
    Year=1944
    Month=10
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Panzer Corps Feldherrnhalle"
    AlliesUnitName="Cavalry Mechanized Group Pliyev"
    AxisUnitDescription="Our HQ which was built in the park is not complete.|We should get out of the park and protect the street near church."
    AlliesUnitDescription="We enter the town from the west side, and we have to capture the space at the church.|Next we should go through the tram line to enter the park"

    // --- Round ---
    RoundDuration=19
    NumObjectiveWin=6
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=8
    AlliesToAxisRatio=0.6
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=70
    Season=SEASON_Autumn

    // --- Vehicles ---
    MaxTeamVehicles(0)=1 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Allies vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,MaxSpawns=3,MaxActive=1)

    // --- Roles ---
    // DH_RKKA_GreatcoatAssaultLate: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Setting=ROLE_Limit,Value=6)

    // DH_RKKA_GreatcoatEngineerLate: Combat Engineer
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_GreatcoatFireteamLeader: Fireteam Leader
    RoleItems(20)=(Role=Class'DH_RKKA_GreatcoatFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_RKKA_GreatcoatGunner: Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_RKKA_GreatcoatGunner',Setting=ROLE_Limit,Value=2)

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(40)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTank_Autumn: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WHAntiTank_Autumn',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(50)=(Role=Class'DH_WHAntiTank_Autumn',Item="DH_Weapons.DH_PanzerfaustWeapon")
    RoleGivenItems(51)=(Role=Class'DH_WHAntiTank_Autumn',Item="DH_Weapons.DH_glweapon")

    // DH_WHAssault_Autumn: Assault Trooper
    RoleSettings(60)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeader_Autumn: Corporal
    RoleItems(70)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunner_Autumn: Machine-Gunner
    RoleItems(80)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_TT33Weapon')

    // DH_WHSniper_Autumn: Sniper
    RoleItems(90)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_TT33Weapon')
}
