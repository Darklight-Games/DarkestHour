//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-San_Celeste_Defence.
//==============================================================================

class DHMapData_San_Celeste_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Defence'
    AxisNation=NATION_Italy
    // Date (high confidence): Sicily landings.
    Year=1943
    Month=7
    AxisUnitName="4ª Divisione di fanteria “Livorno”"
    AlliesUnitName="1st Infantry Division “The Big Red One”"
    AxisUnitDescription="The Italian 4th Infantry Division “Livorno” was positioned near Niscemi and supported by the Italian Mobile Group “E” at Ponte Olivo with obsolete R35 and Fiat tanks to respond when invasion points became known"
    AlliesUnitDescription="Daylight facilitated reorganization and permitted observed artillery fire on the Italian lines and artillery positions. After the 33d Field Artillery Battalion pounded the rocky eminence with telling effect, and the cruiser Boise lobbed in 255 rounds, the 2d Battalion, 26th Infantry, surged forward, gained the crest and the tower, and rounded up the remnants of a Livorno Division rifle battalion. While the 1st Battalion, 26th Infantry, swung left and took Monte della Guardia, the 2nd Battalion of the 18th Infantry dashed forward to take Ponte Olivo airfield."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.51
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=100.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=85
    SetupPhaseDuration=120
    SpawningEnabledTime=110
    PhaseEndReinforcements=(AxisReinforcements=17,AlliesReinforcements=16)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
    VehiclePools(0)=(VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(VehicleClass=Class'DH_DUKWTransport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_LivornoGunner',Setting=ROLE_Limit,Value=4)
    RoleItems(0)=(Role=Class'DH_BlackshirtAssault',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_LivornoCorporal',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_LivornoSergeant',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(3)=(Role=Class'DH_USCorporal1stIDSicilyBeach',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(4)=(Role=Class'DH_USCorporal1stIDSicilyBeach',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(5)=(Role=Class'DH_USEngineer1stIDSicilyBeach',Slot=SLOT_Primary,Index=0,Item=Class'DH_Winchester1897Weapon')
    RoleItems(6)=(Role=Class'DH_USRadioOperator1stIDSicilyBeach',Slot=SLOT_Primary,Index=2,Item=Class'DH_SpringfieldA1Weapon')
    RoleItems(7)=(Role=Class'DH_USSergeant1stIDSicilyBeach',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(8)=(Role=Class'DH_USSquadMG1stIDSicilyBeach',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(9)=(Role=Class'DH_USSquadMG1stIDSicilyBeach',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
}
