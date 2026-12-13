//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-GunAssault_Push.
//==============================================================================

class DHMapData_GunAssault_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Level description: late August 1944 in the bocage.
    Year=1944
    Month=8

    // --- Briefing ---
    AxisUnitName="German Flak and infantry unit"
    AlliesUnitName="82nd Airborne Division"
    AxisUnitDescription="A German 88mm battery, in position for many months in the bocage country of France.  The battery crews are supported by a compnay of regular infantry troops.  As the Allied forces push deeper into France, positions such as this threaten their advance.  Defend your positions!"
    AlliesUnitDescription="Forward elements of 82nd Airborne are charged with locating and destroying a German 88mm battery.  Clear the road toward the objective; occupy the forward Command Post in a local farm house,"

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=7
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=7
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=74
    Weather=WEATHER_Rainy

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(Tag=PZ3,VehicleClass=Class'DH_PanzerIIINTank',MaxSpawns=1,MaxActive=1)

    // --- Roles ---
    // DH_LWSquadLeader: Sergeant
    RoleItems(0)=(Role=Class'DH_LWSquadLeader',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROMP40AmmoPouch')

    // DH_USCorporal82nd: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporal82nd',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USEngineer82nd: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineer82nd',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_USEngineer82nd',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon')

    // DH_USRadioOperator82nd: Radio Operator
    RoleItems(30)=(Role=Class'DH_USRadioOperator82nd',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USRifleman82nd: Rifleman
    RoleItems(40)=(Role=Class'DH_USRifleman82nd',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_WHAssaultC: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_WHAssaultC',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeaderC: Corporal
    RoleItems(60)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROMP40AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
