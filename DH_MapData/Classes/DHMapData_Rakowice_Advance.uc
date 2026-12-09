//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rakowice_Advance.
//==============================================================================

class DHMapData_Rakowice_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Rakowice Airfield, Kraków, 25 January 1945.
    Year=1945
    Month=1
    AxisUnitName="Kampfgruppe 78. Sturm Division"
    AlliesUnitName="241st Rifle Division of the 38th Army"
    AxisUnitDescription="This is the remains of a heavily reinforced infantry division, that had found fame across the Eastern Front for the many times it had successfully assaulted heavy Soviet positions. Badly battered now, the Kampfgruppe that remains has to defend hard.||Objectives:||Hold on to as many of the Objectives as possible. The Soviets can be held at the outset, at the Forward Perimeter, for a significant time. But if that Objective falls, the rest must be held, especially the Control Tower."
    AlliesUnitDescription="This division had achieved fame in the liberation of Vinnitsa the previous year. This is a combat-hardened rifle unit, originally formed from one of the pre-war Soviet tank divisions.||Objectives:||The first Objective is to clear the German Forward Perimeter bunkers, to open the way onto the airfield proper. With that taken, there are two subsidiary Objectives to take: the Flak Gun Position and a second Bunker. These both need to be secured so that the final Objective at the Control Tower can be taken."
    AxisReinforcementInterval=13
    AlliesReinforcementInterval=11
    RoundDuration=0
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    BaseMunitionPercentages(1)=70.0
    DangerZoneNeutral=156
    TempFahrenheit=20
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=-1,MaxActive=1)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_Flakvierling38GunConstruction',Limit=1,MaxActive=1)
    Constructions(4)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=3,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(6)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=1)
    Constructions(7)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=-1,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_LeIG18GunConstruction'
    RestrictedConstructions(1)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(2)=Class'DH_Pak36ATGunConstruction'
    SetupPhaseDuration=180
    SpawningEnabledTime=45
    PhaseEndReinforcements=(AxisReinforcements=29,AlliesReinforcements=27)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIVJTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=150.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_T3485TankSnow',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz105Transport_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_OpelBlitzSupport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(VehicleClass=Class'DH_GMCTruckSupport_LL_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_UniversalCarrierTransport_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_T60Tank_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(7)=(VehicleClass=Class'DH_PantherGTank_SnowOne',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_SU76Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_BA64ArmoredCar_Snow',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(VehicleClass=Class'DH_GMCTruckTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(11)=(VehicleClass=Class'DH_OpelBlitzTransport_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAntiTank',Setting=ROLE_Limit,Value=3)
    RoleSettings(1)=(Role=Class'DH_RKKA_SnowAssaultLate',Setting=ROLE_Limit,Value=4)
    RoleSettings(2)=(Role=Class'DH_RKKA_SnowGunner',Instance=1,Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WHAntiTank_Snow',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_WHGunner_Snow',Setting=ROLE_Limit,Value=3)
    RoleSettings(6)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_M38Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(2)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_SatchelCharge10lb10sWeapon')
    RoleItems(4)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Secondary,Index=1,Item=Class'DH_Nagant1895Weapon')
    RoleItems(5)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_F1GrenadeWeapon')
    RoleItems(6)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(7)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(8)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPS43Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(9)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(10)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Primary,Index=0,Item=Class'DH_DT29Weapon')
    RoleItems(11)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(12)=(Role=Class'DH_RKKA_SnowGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895Weapon')
    RoleItems(13)=(Role=Class'DH_RKKA_SnowGunner',Instance=1,Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(14)=(Role=Class'DH_RKKA_SnowGunner',Instance=1,Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895Weapon')
    RoleItems(15)=(Role=Class'DH_RKKA_SnowRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(16)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon')
    RoleItems(17)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130ScopedPEWeapon')
    RoleItems(18)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(19)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Secondary,Index=2,Item=Class'DH_Nagant1895BramitWeapon')
    RoleItems(20)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_AVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(22)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(23)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_TT33Weapon')
    RoleItems(24)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(25)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(26)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(27)=(Role=Class'DH_WHAntiTank_Snow',Instance=1,Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(28)=(Role=Class'DH_WHAntiTank_Snow',Instance=1,Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(29)=(Role=Class'DH_WHAntiTank_Snow',Instance=1,Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98NoCoverWeapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(30)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(31)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(32)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB42Weapon')
    RoleItems(33)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(34)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'ROG43AmmoPouch')
    RoleItems(35)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(36)=(Role=Class'DH_WHRifleman_Greatcoat_Winter',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(37)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(38)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(39)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(40)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(41)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank_Snow',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(1)=(Role=Class'DH_WHCombatEngineer_SnowTwo',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(2)=(Role=Class'DH_WHFireteamLeader_Snow',Item="")
}
