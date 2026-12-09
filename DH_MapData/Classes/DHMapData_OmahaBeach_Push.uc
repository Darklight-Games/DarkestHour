//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-OmahaBeach_Push.
//==============================================================================

class DHMapData_OmahaBeach_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): Omaha Beach; description dates 6 June.
    Year=1944
    Month=6
    AxisUnitName="352nd infantry Division supported by 439th Ost-Battalion"
    AlliesUnitName="29th Infantry Division supported by nine companies of U.S. Army Rangers redirected from Pointe du Hoc"
    AxisUnitDescription="The 352nd was formed in November 1943 in France, commanded by Generalleutnant Dietrich Kraiss. The 352nd began its coastal duty by improving the beach obstacles, emplacing mined stakes and timber structures. Major Werner Pluskat was in the 352nd Artillery (Artillerie Abteilung) and fired his guns on Omaha Beach until he ran out of ammunition."
    AlliesUnitDescription="The 29th Division was reactivated on 3 February 1941,It Teamed with the U.S. 1st Infantry Division, the 116th Infantry Regiment of the 29th Division was in the first assault wave to hit the beaches at Normandy on D-Day, 6 June 1944."
    AxisReinforcementInterval=50
    AlliesReinforcementInterval=8
    RoundDuration=15
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=72
    VehiclePools(0)=(Tag=HigginsBoat,VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
    RoleSettings(0)=(Role=Class'DH_OstTruppenRifleman',Setting=ROLE_Limit33to44,Value=255)
    RoleSettings(1)=(Role=Class'DH_OstTruppenRifleman',Setting=ROLE_LimitOver44,Value=255)
    RoleSettings(2)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(3)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(4)=(Role=Class'DH_USEngineer7th',Setting=ROLE_Limit,Value=4)
    RoleSettings(5)=(Role=Class'DH_USPlatoonMG29thBeach',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_USRadioOperator29th',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(7)=(Role=Class'DH_USRadioOperator29th',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(8)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_Limit,Value=5)
    RoleSettings(9)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_Limit33to44,Value=5)
    RoleSettings(10)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_LimitOver44,Value=5)
    RoleSettings(11)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit,Value=1)
    RoleSettings(12)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(13)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(14)=(Role=Class'DH_USSniper29thBeach',Setting=ROLE_Limit,Value=2)
    RoleSettings(15)=(Role=Class'DH_USSniper29thBeach',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(16)=(Role=Class'DH_USSniper29thBeach',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(17)=(Role=Class'DH_USSquadMG29thBeach',Setting=ROLE_Limit,Value=3)
    RoleSettings(18)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=2)
    RoleSettings(19)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(20)=(Role=Class'DH_WHAssaultC',Setting=ROLE_LimitOver44,Value=2)
    RoleSettings(21)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)
    RoleSettings(22)=(Role=Class'DH_WHMortarman',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(23)=(Role=Class'DH_WHMortarman',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(24)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=6)
    RoleSettings(25)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit33to44,Value=6)
    RoleSettings(26)=(Role=Class'DH_WHRifleman',Setting=ROLE_LimitOver44,Value=6)
    RoleSettings(27)=(Role=Class'DH_WHSniper',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(28)=(Role=Class'DH_WHSniper',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(0)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_USAntiTank29thBeach',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_USEngineer7th',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(3)=(Role=Class'DH_USRadioOperator29th',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(4)=(Role=Class'DH_USrifleman2ndR',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(5)=(Role=Class'DH_USSergeant29thBeach',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(6)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(7)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROG43AmmoPouch')
    RoleItems(8)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleItems(10)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(11)=(Role=Class'DH_WHSniper',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')
    RoleGivenItems(0)=(Role=Class'DH_WHSquadLeader',Item="DH_Equipment.DHBinocularsItemGerman")
}
