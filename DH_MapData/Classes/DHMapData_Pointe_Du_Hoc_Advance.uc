//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pointe_Du_Hoc_Advance.
//==============================================================================

class DHMapData_Pointe_Du_Hoc_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Pointe du Hoc; description dates 6 June.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="1260. Heeres-Küstenregiment with elements of the 352nd Infantry Division "
    AlliesUnitName="2nd Ranger Battalion"
    AxisUnitDescription="716. Infanterie-Division was formed May 1941 as part of the 15. Welle (wave). It was transferred to France in June 1941 where it served on occupation, security, coastal defense and air raid protection duties. Facing the brunt of the Allied invasion of Normandy on the 6 June 1944, the division was largely destroyed before Caen while defending Gold, Juno, Sword and Omaha beaches.The division suffered extensive losses in Normandy. Until 11 July, the division recorded 6 261 casualties."
    AlliesUnitDescription="The 2nd Ranger Battalion was first constituted on 11 March 1943, and activated on 1 April 1943 at Camp Forrest, Tennessee. In command would be Major James Earl Rudder. Along with the 5th Rangers Battalion, the 2nd Rangers participated in the D-Day assault on 6 june 1944, as well as the campaigns in Northern France, the Rhineland, Central Europe and Ardennes-Alsace. The 2nd Rangers Battalion earned a Presidential Unit Citation and French Croix de Guerre with Silver-Gilt Star for the assault of Pointe Du Hoc and on Omaha Beach. Out of 225+ Ranger's from Dog, Easy and Fox companies that attacked Pointe Du Hoc, 90 men were left standing and able to fight after the intense two day battle."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=13
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(0)=100.0 // Axis.

    // --- Environment ---
    TempFahrenheit=55

    // --- Constructions ---
    RestrictedConstructions(0)=Class'DHConstruction_PlatoonHQ_USA'
    RestrictedConstructions(1)=Class'DHConstruction_PlatoonHQ_Germany'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(4)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(5)=Class'DH_Pak43ATGunConstruction'
    RestrictedConstructions(6)=Class'DH_Granatwerfer34MortarConstruction'
    RestrictedConstructions(7)=Class'DH_Flak38GunConstruction'
    RestrictedConstructions(8)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(9)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(10)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(11)=Class'DH_M116GunConstruction'
    RestrictedConstructions(12)=Class'DH_M1919A4GunConstruction'
    RestrictedConstructions(13)=Class'DH_M1MortarConstruction'
    RestrictedConstructions(14)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(15)=Class'DH_AT57GunConstruction'

    // --- Setup phase ---
    SetupPhaseDuration=150
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=24)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_WH',RespawnTime=30.0,MaxSpawns=1,MaxActive=1) // Respawn 30 seconds.

    // Allies vehicles
    VehiclePools(1)=(VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=5,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_DUKWTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=4,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds.

    // --- Roles ---
    // DH_USAntiTank2ndR: Anti-Tank Soldier
    RoleItems(0)=(Role=Class'DH_USAntiTank2ndR',Slot=SLOT_Primary,Index=2,Item=Class'DH_SpringfieldA1Weapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USCorporal2ndR: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_Limit,Value=3)
    RoleSettings(11)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporal2ndR',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USEngineer2ndR: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineer2ndR',Setting=ROLE_Limit,Value=4)
    RoleSettings(21)=(Role=Class'DH_USEngineer2ndR',Setting=ROLE_LimitOver44,Value=4)
    RoleItems(20)=(Role=Class'DH_USEngineer2ndR',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USEngineer2ndR',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon')
    RoleGivenItems(20)=(Role=Class'DH_USEngineer2ndR',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(21)=(Role=Class'DH_USEngineer2ndR',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USMortarman2ndR: Mortar Operator
    RoleItems(30)=(Role=Class'DH_USMortarman2ndR',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')

    // DH_USPlatoonMG2ndR: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_USPlatoonMG2ndR',Setting=ROLE_Limit,Value=2)

    // DH_USRadioOperator2ndR: Radio Operator
    RoleSettings(50)=(Role=Class'DH_USRadioOperator2ndR',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_USRadioOperator2ndR',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USSergeant2ndR: Sergeant
    RoleSettings(60)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit,Value=3)
    RoleSettings(61)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_LimitOver44,Value=3)
    RoleItems(60)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_USSniper2ndR: Sniper
    RoleSettings(70)=(Role=Class'DH_USSniper2ndR',Setting=ROLE_Limit,Value=2)

    // DH_USSquadMG2ndR: Light Machine-Gunner
    RoleSettings(80)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_Limit,Value=3)
    RoleSettings(81)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_LimitOver44,Value=4)
    RoleItems(80)=(Role=Class'DH_USSquadMG2ndR',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_WHArtilleryOfficer: Artillery Officer
    RoleSettings(90)=(Role=Class'DH_WHArtilleryOfficer',Setting=ROLE_Limit,Value=1)

    // DH_WHAssault_Greatcoat: Assault Trooper
    RoleSettings(100)=(Role=Class'DH_WHAssault_Greatcoat',Setting=ROLE_Limit,Value=2)

    // DH_WHFireteamLeader_Greatcoat: Corporal
    RoleItems(110)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(111)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(120)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=1)
    RoleItems(120)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(121)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHGunner (instance 1): Machine-Gunner
    RoleItems(130)=(Role=Class'DH_WHGunner',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_ZB30Weapon')
    RoleItems(131)=(Role=Class'DH_WHGunner',Instance=1,Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHMarksmanC: Marksman
    RoleSettings(140)=(Role=Class'DH_WHMarksmanC',Setting=ROLE_Limit,Value=1)
}
