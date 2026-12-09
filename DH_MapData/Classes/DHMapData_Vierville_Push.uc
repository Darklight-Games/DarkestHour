//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Vierville_Push.
//==============================================================================

class DHMapData_Vierville_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    // Date (high confidence): Description dates 6 June 1944.
    Year=1944
    Month=6
    AxisUnitName="6th Fallschirmjäger Artillery Regiment"
    AlliesUnitName="101st AB, 506th PIR"
    AxisUnitDescription="The 6th Fallschirmjäger Artillery Regiment was part of the German Luftwaffe.  Assigned with the task of defending the area from allied air attack.  On the morning of June 6th, 1944 they witnessed the Allied air armada and used their flak guns to do what they could.  As the screaming eagles landed their struggle really began."
    AlliesUnitDescription="The 506th Parachute Infantry Regiment took off for their first combat jump at 0100hrs, 6 June 1944. In the pre-dawn hours of D-Day, a combination of low clouds and enemy anti-aircraft fire caused the break-up of the troop carrier formations. The scattering of the air armada was such that only nine of the eighty-one planes scheduled to drop their men on the drop zone found their mark. Consequently, the sporadic jump patterns caused most of the troopers to land far afield of their designated DZ. Some troopers landed as far away as 20 miles from the designated area."
    AlliesReinforcementInterval=20
    RoundDuration=28
    AlliesToAxisRatio=0.515
    TempFahrenheit=72
    RoleSettings(0)=(Role=Class'DH_FJAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_FJFireteamLeader',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(2)=(Role=Class'DH_FJFireteamLeader',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(3)=(Role=Class'DH_FJMarksman',Setting=ROLE_Limit,Value=1)
    RoleSettings(4)=(Role=Class'DH_FJRifleman',Instance=1,Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_FJAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_FG42Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(1)=(Role=Class'DH_FJFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(2)=(Role=Class'DH_FJGunner',Slot=SLOT_Primary,Index=1,Item=None,Amount=6)
    RoleItems(3)=(Role=Class'DH_FJMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(4)=(Role=Class'DH_FJRifleman',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(5)=(Role=Class'DH_FJRifleman',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(6)=(Role=Class'DH_FJRifleman',Instance=1,Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=18,Attachment=Class'ROG43AmmoPouch')
    RoleItems(7)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Amount=6)
    RoleItems(8)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(9)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(10)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Grenade,Index=1,Item=None,Amount=1)
    RoleItems(11)=(Role=Class'DH_FJSquadLeader',Slot=SLOT_Grenade,Index=2,Item=None)
    RoleItems(12)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Amount=6,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(13)=(Role=Class'DH_USCorporal506101st',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon',Amount=1)
    RoleItems(14)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(15)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Grenade,Index=0,Item=Class'DH_USSmokeGrenadeWeapon',Amount=2)
    RoleItems(16)=(Role=Class'DH_USEngineer506101st',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(17)=(Role=Class'DH_USRifleman506101st',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(18)=(Role=Class'DH_USSergeant506101st',Slot=SLOT_Grenade,Index=0,Item=Class'DH_USSmokeGrenadeWeapon',Amount=1)
    RoleItems(19)=(Role=Class'DH_USSergeant506101st',Slot=SLOT_Grenade,Index=1,Item=None)
}
