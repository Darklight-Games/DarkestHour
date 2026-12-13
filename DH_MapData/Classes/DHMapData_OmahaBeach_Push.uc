//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-OmahaBeach_Push.
//==============================================================================

class DHMapData_OmahaBeach_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Omaha Beach; description dates 6 June.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="352nd infantry Division supported by 439th Ost-Battalion"
    AlliesUnitName="29th Infantry Division supported by nine companies of U.S. Army Rangers redirected from Pointe du Hoc"
    AxisUnitDescription="The 352nd was formed in November 1943 in France, commanded by Generalleutnant Dietrich Kraiss. The 352nd began its coastal duty by improving the beach obstacles, emplacing mined stakes and timber structures. Major Werner Pluskat was in the 352nd Artillery (Artillerie Abteilung) and fired his guns on Omaha Beach until he ran out of ammunition."
    AlliesUnitDescription="The 29th Division was reactivated on 3 February 1941,It Teamed with the U.S. 1st Infantry Division, the 116th Infantry Regiment of the 29th Division was in the first assault wave to hit the beaches at Normandy on D-Day, 6 June 1944."

    // --- Round ---
    RoundDuration=15
    NumObjectiveWin=10
    AxisReinforcementInterval=50
    AlliesReinforcementInterval=8
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=72

    // --- Vehicles ---
    // Allies vehicles
    VehiclePools(0)=(Tag=HigginsBoat,VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.

    // --- Roles ---
    // DH_OstTruppenRifleman: Osttruppe Rifleman
    RoleSettings(0)=(Role=Class'DH_OstTruppenRifleman',Setting=ROLE_Limit33to44,Value=255) // Unlimited.
    RoleSettings(1)=(Role=Class'DH_OstTruppenRifleman',Setting=ROLE_LimitOver44,Value=255) // Unlimited.
    RoleItems(0)=(Role=Class'DH_OstTruppenRifleman',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_USAntiTank29thBeach: Anti-Tank Soldier
    RoleItems(10)=(Role=Class'DH_USAntiTank29thBeach',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USCorporal2ndR: Corporal
    RoleSettings(20)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(21)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_LimitOver44,Value=1)

    // DH_USEngineer7th: Combat Engineer
    RoleSettings(30)=(Role=Class'DH_USEngineer7th',Setting=ROLE_Limit,Value=4)
    RoleItems(30)=(Role=Class'DH_USEngineer7th',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_USPlatoonMG29thBeach: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USPlatoonMG29thBeach',Setting=ROLE_Limit,Value=2)

    // DH_USRadioOperator29th: Radio Operator
    RoleSettings(50)=(Role=Class'DH_USRadioOperator29th',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(51)=(Role=Class'DH_USRadioOperator29th',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(50)=(Role=Class'DH_USRadioOperator29th',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USrifleman2ndR: Rifleman
    RoleSettings(60)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_Limit,Value=5)
    RoleSettings(61)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_Limit33to44,Value=5)
    RoleSettings(62)=(Role=Class'DH_USrifleman2ndR',Setting=ROLE_LimitOver44,Value=5)
    RoleItems(60)=(Role=Class'DH_USrifleman2ndR',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USSergeant29thBeach: Sergeant
    RoleItems(70)=(Role=Class'DH_USSergeant29thBeach',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSergeant2ndR: Sergeant
    RoleSettings(80)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit,Value=1)
    RoleSettings(81)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(82)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(80)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USSniper29thBeach: Sniper
    RoleSettings(90)=(Role=Class'DH_USSniper29thBeach',Setting=ROLE_Limit,Value=2)
    RoleSettings(91)=(Role=Class'DH_USSniper29thBeach',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(92)=(Role=Class'DH_USSniper29thBeach',Setting=ROLE_LimitOver44,Value=1)

    // DH_USSquadMG29thBeach: Light Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_USSquadMG29thBeach',Setting=ROLE_Limit,Value=3)

    // DH_WHAssaultC: Assault Trooper
    RoleSettings(110)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit,Value=2)
    RoleSettings(111)=(Role=Class'DH_WHAssaultC',Setting=ROLE_Limit33to44,Value=2)
    RoleSettings(112)=(Role=Class'DH_WHAssaultC',Setting=ROLE_LimitOver44,Value=2)

    // DH_WHFireteamLeader: Corporal
    RoleItems(120)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROG43AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(130)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)
    RoleItems(130)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')

    // DH_WHMortarman: Mortar Operator
    RoleSettings(140)=(Role=Class'DH_WHMortarman',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(141)=(Role=Class'DH_WHMortarman',Setting=ROLE_LimitOver44,Value=1)

    // DH_WHRifleman: Rifleman
    RoleSettings(150)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=6)
    RoleSettings(151)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit33to44,Value=6)
    RoleSettings(152)=(Role=Class'DH_WHRifleman',Setting=ROLE_LimitOver44,Value=6)

    // DH_WHSniper: Sniper
    RoleSettings(160)=(Role=Class'DH_WHSniper',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(161)=(Role=Class'DH_WHSniper',Setting=ROLE_LimitOver44,Value=1)
    RoleItems(160)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(161)=(Role=Class'DH_WHSniper',Slot=SLOT_Secondary,Index=2,Item=Class'DH_ViSWeapon')

    // DH_WHSquadLeader: Sergeant
    RoleGivenItems(170)=(Role=Class'DH_WHSquadLeader',Item="DH_Equipment.DHBinocularsItemGerman")
}
