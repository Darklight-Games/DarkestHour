//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Vierville_Push.
//==============================================================================

class DHMapData_Vierville_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Description dates 6 June 1944.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="6th Fallschirmjäger Artillery Regiment"
    AlliesUnitName="101st AB, 506th PIR"
    AxisUnitDescription="The 6th Fallschirmjäger Artillery Regiment was part of the German Luftwaffe.  Assigned with the task of defending the area from allied air attack.  On the morning of June 6th, 1944 they witnessed the Allied air armada and used their flak guns to do what they could.  As the screaming eagles landed their struggle really began."
    AlliesUnitDescription="The 506th Parachute Infantry Regiment took off for their first combat jump at 0100hrs, 6 June 1944. In the pre-dawn hours of D-Day, a combination of low clouds and enemy anti-aircraft fire caused the break-up of the troop carrier formations. The scattering of the air armada was such that only nine of the eighty-one planes scheduled to drop their men on the drop zone found their mark. Consequently, the sporadic jump patterns caused most of the troopers to land far afield of their designated DZ. Some troopers landed as far away as 20 miles from the designated area."

    // --- Round ---
    RoundDuration=28
    NumObjectiveWin=8
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.515

    // --- Environment ---
    TempFahrenheit=72

    // --- Roles ---
    // DH_FJAssault: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_FJAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_FG42Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_FJFireteamLeader: Corporal
    RoleSettings(10)=(Role=Class'DH_FJFireteamLeader',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(11)=(Role=Class'DH_FJFireteamLeader',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(10)=(Role=Class'DH_FJFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_FJGunner: Machine-Gunner
    RoleItems(20)=(Role=Class'DH_FJGunner',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_FJMarksman: Marksman
    RoleSettings(30)=(Role=Class'DH_FJMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(30)=(Role=Class'DH_FJMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedWeapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_FJRifleman: Rifleman
    RoleItems(40)=(Role=Class'DH_FJRifleman',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_FJRifleman (instance 1): Rifleman
    RoleSettings(50)=(Role=Class'DH_FJRifleman',Instance=1,Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_FJRifleman',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(51)=(Role=Class'DH_FJRifleman',Instance=1,Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_FJSquadLeader: Sergeant
    RoleItems(60)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon')
    RoleItems(61)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(62)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(63)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(64)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Grenade,Index=2,Item=None)

    // DH_USCorporal506101st: Corporal
    RoleItems(70)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USEngineer506101st: Combat Engineer
    RoleItems(80)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(81)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Grenade,Index=0,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(82)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_USRifleman506101st: Rifleman
    RoleItems(90)=(Role=Class'DH_USRifleman506101st',Slot=SLOT_Secondary,Index=0,Item=None)

    // DH_USSergeant506101st: Sergeant
    RoleItems(100)=(Role=Class'DH_USSergeant506101st',Slot=SLOT_Grenade,Index=1,Item=None)
}
