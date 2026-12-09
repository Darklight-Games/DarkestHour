//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Cambe_Advance.
//==============================================================================

class DHMapData_La_Cambe_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): 175th Infantry at La Cambe after D-Day.
    Year=1944
    Month=6
    AxisUnitName="Grenadier-Regiment 914, 352. Infanterie-Division and III/Artillerie-Regiment 1716, 716. Infanterie-Division"
    AlliesUnitName="175th Infantry Regiment, 29th Infantry Division supported by the 747th Tank Battalion"
    AxisUnitDescription="If we can block the RN 13 highway we deny the enemy the best lateral communications route north of the Aure river valley.  If you can defeat the enemy forces here then a counter-attack towards Isigny could cut the link between the two American landings."
    AlliesUnitDescription="Grab the Route National 13 and we'll have done our part to form the line of communications from the Utah beachhead through Isigny and east all the way to the British sector."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    AlliesToAxisRatio=0.51
    TempFahrenheit=76
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=3,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=3,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_Pak36ATGunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(3)=Class'DH_M116GunConstruction'
    RestrictedConstructions(4)=Class'DH_M5GunConstruction'
    SetupPhaseDuration=180
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=27,AlliesReinforcements=24)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_USCorporal29th',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_USSergeant29th',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_USSquadMG29th',Setting=ROLE_Limit,Value=3)
    RoleSettings(3)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)
    RoleSettings(7)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_USCorporal29th',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_USCorporal29th',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_USCorporal29th',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(3)=(Role=Class'DH_USRadioOperator29th',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(4)=(Role=Class'DH_USRifleman29th',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Amount=2,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(5)=(Role=Class'DH_USSergeant29th',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(6)=(Role=Class'DH_USSquadMG29th',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(7)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon')
    RoleItems(8)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROKar98AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(10)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_P38Weapon')
    RoleItems(11)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=1,Item=Class'DH_ColtM1914Weapon')
    RoleItems(12)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(13)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(14)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(15)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")
    RoleGivenItems(1)=(Role=Class'DH_WHCombatEngineer',Item="DH_Weapons.DH_glweapon")
    RoleGivenItems(2)=(Role=Class'DH_WHCombatEngineer',Item="DH_Equipment.DHWireCuttersItem")
}
