//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Dzerzhinsky_Tractor_Factory_Advance.
//==============================================================================

class DHMapData_Dzerzhinsky_Tractor_Factory_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): 14th Panzer and 389th ID storm the tractor factory.
    Year=1942
    Month=10
    AxisUnitName="14th Panzer and 389th Infantry Divisions"
    AlliesUnitName="37th Guards Infantry Division and Factory Militia"
    AxisUnitDescription="German 6th Army, Army Group South: The great offensive to capture the industrial northern section of Stalingrad begins. Bloody hand to hand combat, dense artillery barrages, and diving bombers churn the earth, concrete, steel, and men into powder. The last great German offensive to reach the Volga and the end of the epic struggle begins as German combined arms forces push into the Tractor Factory district, with their first objective, the seizure and control of the ''Administration Building''."
    AlliesUnitDescription="RKKA 62nd Army, Stalingrad Front: Reinforced and mixed units of the Russian Army dig in and await one of the greatest assaults to this point of the war. With their backs to the Volga, thousands of green and seasoned veterans alike await the great hammer fall rolling toward them at the Tractor Factory. The desperate struggle for survival begins, anew, on this ground."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=15
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=70.0
    DangerZoneNeutral=160
    TempFahrenheit=54
    Season=SEASON_Autumn
    Constructions(0)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1937GunConstruction',Limit=-1,MaxActive=2)
    Constructions(1)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=2)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunConstruction',Limit=-1,MaxActive=1)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=3,MaxActive=2)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=3,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=1,MaxActive=1)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=1)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2)
    RestrictedConstructions(0)=Class'DHConstruction_VehiclePool'
    RestrictedConstructions(1)=Class'DH_PanzerfaustCrateConstruction'
    RestrictedConstructions(2)=Class'DH_Zis2GunConstruction'
    RestrictedConstructions(3)=Class'DH_Zis3GunLateConstruction'
    RestrictedConstructions(4)=Class'DH_M1927GunConstruction'
    RestrictedConstructions(5)=Class'DH_Flak88GunConstruction'
    RestrictedConstructions(6)=Class'DH_Flak38GunConstruction'
    SetupPhaseDuration=120
    SpawningEnabledTime=60
    PhaseEndReinforcements=(AxisReinforcements=28,AlliesReinforcements=33)
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(1)=(Tag=T34,VehicleClass=Class'DH_T3476_42Tank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzSupport_EarlyEast',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(Tag=KV,VehicleClass=Class'DH_KV1ETank',RespawnTime=300.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIVGEarlyTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_Sdkfz251Transport',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)

    // DH_RKKA_StandardAntiTankEarly: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_StandardAntiTankEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_StandardAntiTankEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_RKKA_StandardAntiTankEarly',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_RKKA_StandardAssaultEarly: Assault Trooper
    RoleItems(10)=(Role=Class'DH_RKKA_StandardAssaultEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_StandardAssaultEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_StandardEngineerEarly: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_RKKA_StandardEngineerEarly',Setting=ROLE_Limit,Value=1)
    RoleItems(20)=(Role=Class'DH_RKKA_StandardEngineerEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_StandardEngineerEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(20)=(Role=Class'DH_RKKA_StandardEngineerEarly',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(21)=(Role=Class'DH_RKKA_StandardEngineerEarly',Item="DH_Equipment.DHShovelItem_Russian")

    // DH_RKKA_StandardFireteamLeaderEarly: Fireteam Leader
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardFireteamLeaderEarly',Setting=ROLE_Limit,Value=3)
    RoleItems(30)=(Role=Class'DH_RKKA_StandardFireteamLeaderEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'SVT40AmmoPouch')

    // DH_RKKA_StandardGunnerEarly: Machine-Gunner
    RoleItems(40)=(Role=Class'DH_RKKA_StandardGunnerEarly',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(41)=(Role=Class'DH_RKKA_StandardGunnerEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_DT29Weapon')

    // DH_RKKA_StandardSquadLeaderEarly: Squad Leader
    RoleSettings(50)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Slot=SLOT_Primary,Index=0,Item=None,Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_TankCrewmanEarly: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_RKKA_TankCrewmanEarly',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_RKKA_TankCrewmanEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHAntiTank: Tank Hunter
    RoleItems(70)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(71)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_PTRDWeapon')
    RoleItems(72)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Grenade,Index=1,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(70)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHAssault: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=4)
    RoleItems(80)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHCombatEngineer: Combat Engineer
    RoleItems(90)=(Role=Class'DH_WHCombatEngineer',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(90)=(Role=Class'DH_WHCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
    RoleGivenItems(91)=(Role=Class'DH_WHCombatEngineer',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(92)=(Role=Class'DH_WHCombatEngineer',Item="DH_Weapons.DH_GLWeapon")

    // DH_WHFireteamLeader: Corporal
    RoleSettings(100)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(102)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WHGunner: Machine-Gunner
    RoleSettings(110)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_WHGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(111)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ViSWeapon')
    RoleItems(112)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P38Weapon')

    // DH_WHSniper: Sniper
    RoleItems(120)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_MN9130ScopedPEWeapon')
    RoleItems(121)=(Role=Class'DH_WHSniper',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')
    RoleGivenItems(120)=(Role=Class'DH_WHSniper',Item="DH_Equipment.DHBinocularsItemGerman")

    // DH_WHSPCrew: Assault Gun Crewman
    RoleSettings(130)=(Role=Class'DH_WHSPCrew',Setting=ROLE_Limit,Value=2)
    RoleItems(130)=(Role=Class'DH_WHSPCrew',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHSquadLeader: Sergeant
    RoleSettings(140)=(Role=Class'DH_WHSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(140)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(141)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(142)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Secondary,Index=2,Item=Class'DH_TT33Weapon')
}
