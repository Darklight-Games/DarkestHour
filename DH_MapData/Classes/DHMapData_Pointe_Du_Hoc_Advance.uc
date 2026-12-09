//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pointe_Du_Hoc_Advance.
//==============================================================================

class DHMapData_Pointe_Du_Hoc_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Pointe du Hoc; description dates 6 June.
    Year=1944
    Month=6
    AxisUnitName="1260. Heeres-Küstenregiment with elements of the 352nd Infantry Division "
    AlliesUnitName="2nd Ranger Battalion"
    AxisUnitDescription="716. Infanterie-Division was formed May 1941 as part of the 15. Welle (wave). It was transferred to France in June 1941 where it served on occupation, security, coastal defense and air raid protection duties. Facing the brunt of the Allied invasion of Normandy on the 6 June 1944, the division was largely destroyed before Caen while defending Gold, Juno, Sword and Omaha beaches.The division suffered extensive losses in Normandy. Until 11 July, the division recorded 6 261 casualties."
    AlliesUnitDescription="The 2nd Ranger Battalion was first constituted on 11 March 1943, and activated on 1 April 1943 at Camp Forrest, Tennessee. In command would be Major James Earl Rudder. Along with the 5th Rangers Battalion, the 2nd Rangers participated in the D-Day assault on 6 june 1944, as well as the campaigns in Northern France, the Rhineland, Central Europe and Ardennes-Alsace. The 2nd Rangers Battalion earned a Presidential Unit Citation and French Croix de Guerre with Silver-Gilt Star for the assault of Pointe Du Hoc and on Omaha Beach. Out of 225+ Ranger's from Dog, Easy and Fox companies that attacked Pointe Du Hoc, 90 men were left standing and able to fight after the intense two day battle."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(0)=100.0
    TempFahrenheit=55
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
    SetupPhaseDuration=150
    PhaseEndReinforcements=(AxisReinforcements=26,AlliesReinforcements=24)
    VehiclePools(0)=(VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=5,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_KubelwagenCar_WH',RespawnTime=30.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_DUKWTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=4,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(2)=(Role=Class'DH_USEngineer2ndR',Setting=ROLE_Limit,Value=4)
    RoleSettings(3)=(Role=Class'DH_USEngineer2ndR',Setting=ROLE_LimitOver44,Value=4)
    RoleSettings(4)=(Role=Class'DH_USPlatoonMG2ndR',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_USRadioOperator2ndR',Setting=ROLE_Limit,Value=2)
    RoleSettings(6)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_Limit,Value=3)
    RoleSettings(7)=(Role=Class'DH_USSergeant2ndR',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(8)=(Role=Class'DH_USSniper2ndR',Setting=ROLE_Limit,Value=2)
    RoleSettings(9)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_Limit,Value=3)
    RoleSettings(10)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_LimitOver44,Value=4)
    RoleSettings(11)=(Role=Class'DH_WHArtilleryOfficer',Setting=ROLE_Limit,Value=1)
    RoleSettings(12)=(Role=Class'DH_WHAssault_Greatcoat',Setting=ROLE_Limit,Value=2)
    RoleSettings(13)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(14)=(Role=Class'DH_WHMarksmanC',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_USAntiTank2ndR',Slot=SLOT_Primary,Index=2,Item=Class'DH_SpringfieldA1Weapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USCorporal2ndR',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1928_30rndWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(2)=(Role=Class'DH_USEngineer2ndR',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(3)=(Role=Class'DH_USEngineer2ndR',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Amount=9)
    RoleItems(4)=(Role=Class'DH_USMortarman2ndR',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(5)=(Role=Class'DH_USRadioOperator2ndR',Slot=SLOT_Primary,Index=2,Item=None,Amount=9)
    RoleItems(6)=(Role=Class'DH_USRadioOperator2ndR',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(7)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Primary,Index=2,Item=None,Amount=9)
    RoleItems(8)=(Role=Class'DH_USSquadMG2ndR',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(9)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon')
    RoleItems(11)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_MG34Weapon')
    RoleItems(12)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(13)=(Role=Class'DH_WHGunner',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_ZB30Weapon')
    RoleItems(14)=(Role=Class'DH_WHGunner',Instance=1,Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_USEngineer2ndR',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(1)=(Role=Class'DH_USEngineer2ndR',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
}
