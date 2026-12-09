//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rethem_Advance.
//==============================================================================

class DHMapData_Rethem_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): 53rd Welsh Division at Rethem.
    Year=1945
    Month=4
    AxisUnitName="2nd Kriegsmarine Division and SS"
    AlliesUnitName="53rd Welsh Division"
    AxisUnitDescription="Brtish units have been spotted advancing towards our sector. We've gathered all the forces in the area we can muster into an adhoc Kampfgruppe to defend the village. We will have some very limited armor available, so make the Panzers count."
    AlliesUnitDescription="We've been tasked with clearing a small German village today. Armor support is available. Exact enemy forces present are unknown, but expect a ragtag group of last ditch defenders."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    BaseMunitionPercentages(0)=40.0
    BaseMunitionPercentages(1)=80.0
    DangerZoneNeutral=192
    TempFahrenheit=62
    Season=SEASON_Spring
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_PanzerfaustCrateConstruction',Limit=3,MaxActive=3)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=2,MaxActive=1)
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_Pak38ATGunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak40ATGunConstruction'
    RestrictedConstructions(3)=Class'DH_Pak43ATGunConstruction'
    SetupPhaseDuration=90
    PhaseEndReinforcements=(AxisReinforcements=17,AlliesReinforcements=17)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_CromwellTank',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVJTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_SdKfz2519DTransport',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,MaxSpawns=1,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_BritishSquadMG',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_CanadianTanker1stHussars',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_WKAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Setting=ROLE_Limit,Value=1)
    RoleSettings(4)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_WKAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(1)=(Role=Class'DH_WKRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(2)=(Role=Class'DH_WKRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M9531Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(3)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9531Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(4)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(5)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(6)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(7)=(Role=Class'DH_WSSGreatcoatFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(8)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_BritishEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(1)=(Role=Class'DH_BritishEngineer',Item="DH_Equipment.DHShovelItem_US")
    RoleGivenItems(2)=(Role=Class'DH_WKAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")
    RoleGivenItems(3)=(Role=Class'DH_WSSGreatcoatCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
}
