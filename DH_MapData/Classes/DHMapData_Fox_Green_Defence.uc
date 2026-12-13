//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Fox_Green_Defence.
//==============================================================================

class DHMapData_Fox_Green_Defence extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Defence'
    // Date (high confidence): Description dates 6 June 1944.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="Grenadier-Regiment 726, 716. Infanterie-Division"
    AlliesUnitName="16th Infantry Regiment, 1st Infantry Division"
    AxisUnitDescription="Static defense unit manning the Atlantic Wall along the Normandy Coast."
    AlliesUnitDescription="US 1st Infantry Division hits the beach at Omaha early on June 6th, 1944"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=6
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=120

    // --- Setup phase ---
    SetupPhaseDuration=90
    TeamAddSpawningEnabledTime(1)=50 // Allies.
    PhaseEndReinforcements=(AxisReinforcements=10,AlliesReinforcements=17)

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=4 // Allies.

    // Allies vehicles
    VehiclePools(0)=(Tag=HigginsBoat,VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.

    // --- Roles ---
    // DH_USAntiTank1st: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank1st',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTank1st',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USCorporal1st: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporal1st',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporal1st',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USEngineer1st: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineer1st',Setting=ROLE_Limit,Value=3)

    // DH_USRadioOperator1st: Radio Operator
    RoleSettings(30)=(Role=Class'DH_USRadioOperator1st',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_USRadioOperator1st',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSergeant1st: Sergeant
    RoleItems(40)=(Role=Class'DH_USSergeant1st',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSquadMG1st: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USSquadMG1st',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_Assault)
    RoleItems(50)=(Role=Class'DH_USSquadMG1st',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_WHFireteamLeader: Corporal
    RoleItems(60)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHMarksman: Marksman
    RoleSettings(70)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(70)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHSniper: Sniper
    RoleItems(80)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROKar98AmmoPouch')
}
