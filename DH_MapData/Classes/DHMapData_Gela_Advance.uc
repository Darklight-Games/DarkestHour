//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Gela_Advance.
//==============================================================================

class DHMapData_Gela_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AxisNation=NATION_Italy
    // Date (high confidence): Description dates 10 July 1943.
    Year=1943
    Month=7
    AxisUnitName="18ª Brigata Costiera, 429ª Battaglione Costiero and 4ª Divisione di fanteria “Livorno”"
    AlliesUnitName="1st Infantry Division “Big Red One”"
    AxisUnitDescription="The green but well equipped Livorno division, originally intended to see action in North Africa, was diverted to Sicily in preparation for an anticipated Allied invasion following the collapse of Italian and German forces in Tunisia. Together with the poorly equipped but determined 18ª Brigata Costiera and 429ª Battaglione Costiero, they are tasked with defending against any possible landings at Gela. As the attack began on July 10th, 1943, Livorno was thrust into action in an attempt to throw the Allies back into the sea."
    AlliesUnitDescription="With only a few months respite from combat following the hard fought Tunisian campaign, which resulted in the defeat of Axis forces in North Africa, The Big Red One is now tasked with spearheading the Allied invasion of Europe. The initial objectives are to seize a beachhead at the picturesque Sicilian town of Gela, secure a route inland and hold until reinforcements can be unloaded on the beach before proceeding deeper into the island."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=82
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Cannone4732GunConstruction',Limit=9,MaxActive=3)
    RestrictedConstructions(0)=Class'DH_M5GunConstruction'
    SetupPhaseDuration=200
    SpawningEnabledTime=110
    TeamAddSpawningEnabledTime(1)=75
    PhaseEndReinforcements=(AxisReinforcements=37,AlliesReinforcements=30)
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(Tag=R35_Unlock,VehicleClass=Class'DH_Semovente4732Destroyer',RespawnTime=120.0,MaxSpawns=255,MaxActive=1)
    VehiclePools(1)=(Tag=UnlockSherman,VehicleClass=Class'DH_ShermanTank_Sicily',RespawnTime=120.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(2)=(Tag=LandingCraft,VehicleClass=Class'DH_HigginsBoat',bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(3)=(Tag=LandingCraft,VehicleClass=Class'DH_DUKWTransport',MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(4)=(Tag=DUKWSupportUnlock,VehicleClass=Class'DH_DUKWSupport',RespawnTime=90.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_AutocarrettaOMSupportCamo',bIsInitiallyActive=true,RespawnTime=80.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(Tag=UnlockStuart,VehicleClass=Class'DH_StuartTank_Sicily',RespawnTime=90.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(7)=(Tag=R35_Unlock,VehicleClass=Class'DH_WillysJeep_Italy',RespawnTime=200.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(8)=(VehicleClass=Class'DH_Fiat626TruckSupport_Desert',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(Tag=R35_Unlock,VehicleClass=Class'DH_Fiat626TruckTransport_DesertCamo',RespawnTime=120.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(10)=(Tag=R35_Unlock,VehicleClass=Class'DH_Autoblinda41ArmoredCar',RespawnTime=120.0,MaxSpawns=2,MaxActive=1)

    // DH_ItalianTankCrewman: Tank Crewman
    RoleSettings(0)=(Role=Class'DH_ItalianTankCrewman',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_ItalianTankCrewman',Setting=ROLE_StartsLocked,Value=1)

    // DH_LivornoCorporal: Corporal
    RoleSettings(10)=(Role=Class'DH_LivornoCorporal',Setting=ROLE_Limit,Value=3)

    // DH_LivornoGunner: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_LivornoGunner',Setting=ROLE_Limit,Value=4)

    // DH_LivornoSergeant: Sergeant
    RoleSettings(30)=(Role=Class'DH_LivornoSergeant',Setting=ROLE_Limit,Value=3)

    // DH_USAntiTank1stIDSicilyBeach: Anti-Tank Soldier
    RoleItems(40)=(Role=Class'DH_USAntiTank1stIDSicilyBeach',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USCorporal1stIDSicilyBeach: Corporal
    RoleSettings(50)=(Role=Class'DH_USCorporal1stIDSicilyBeach',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_USCorporal1stIDSicilyBeach',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(51)=(Role=Class'DH_USCorporal1stIDSicilyBeach',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USEngineer1stIDSicilyBeach: Combat Engineer
    RoleItems(60)=(Role=Class'DH_USEngineer1stIDSicilyBeach',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_USRadioOperator1stIDSicilyBeach: Radio Operator
    RoleItems(70)=(Role=Class'DH_USRadioOperator1stIDSicilyBeach',Slot=SLOT_Primary,Index=2,Item=Class'DH_SpringfieldA1Weapon')

    // DH_USSergeant1stIDSicilyBeach: Sergeant
    RoleSettings(80)=(Role=Class'DH_USSergeant1stIDSicilyBeach',Setting=ROLE_Limit,Value=3)
    RoleItems(80)=(Role=Class'DH_USSergeant1stIDSicilyBeach',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_USSniper1stIDSicilyBeach: Sniper
    RoleGivenItems(90)=(Role=Class'DH_USSniper1stIDSicilyBeach',Item="DH_Equipment.DHBinocularsItemAllied")

    // DH_USSquadMG1stIDSicilyBeach: Light Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_USSquadMG1stIDSicilyBeach',Setting=ROLE_Limit,Value=3)
    RoleItems(100)=(Role=Class'DH_USSquadMG1stIDSicilyBeach',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(110)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=1)
    RoleSettings(111)=(Role=Class'DH_USTanker743rd',Setting=ROLE_StartsLocked,Value=1)
    RoleItems(110)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=None)
}
