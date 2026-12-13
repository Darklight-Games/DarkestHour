//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Darkest_Wonderland.
//==============================================================================

class DHMapData_Haunted_Darkest_Wonderland extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Advance'

    // --- Briefing ---
    AxisUnitName="Subterranean spirits"
    AlliesUnitName="Undefined Aliens"
    AxisUnitDescription="Whose eyes are those eyes?"
    AlliesUnitDescription="...In their annoying UFOs!"

    // --- Round ---
    RoundDuration=15
    NumObjectiveWin=32
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=48
    Season=SEASON_Spring

    // --- Setup phase ---
    SetupPhaseDuration=20
    SpawningEnabledTime=10
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=35,AlliesReinforcements=32)

    // --- Vehicles ---
    MaxTeamVehicles(0)=9 // Axis.
    MaxTeamVehicles(1)=9 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_KubelwagenCar_WH',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=5)
    VehiclePools(1)=(VehicleClass=Class'DH_WirbelwindTank',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=3)
    VehiclePools(2)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=4)

    // Allies vehicles
    VehiclePools(3)=(VehicleClass=Class'DH_M16Halftrack',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=9)
    VehiclePools(4)=(VehicleClass=Class'DH_WillysJeep_AirborneRoof',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=55,MaxActive=5)

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")

    // DH_USCorporalAutumn: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleSettings(20)=(Role=Class'DH_USEngineerAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(21)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USRadioOperatorAutumn: Radio Operator
    RoleSettings(30)=(Role=Class'DH_USRadioOperatorAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(40)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_ThompsonWeapon')
    RoleItems(41)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USSquadMGAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=4)

    // DH_ZAntiTank: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_ZAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(70)=(Role=Class'DH_ZAntiTank',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(70)=(Role=Class'DH_ZAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")
    RoleGivenItems(71)=(Role=Class'DH_ZAntiTank',Item="DH_Weapons.DH_GLWeapon")

    // DH_ZAssault: Assault Trooper
    RoleItems(80)=(Role=Class'DH_ZAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_ZBerserker: Berserker
    RoleSettings(90)=(Role=Class'DH_ZBerserker',Setting=ROLE_Limit,Value=3)
    RoleItems(90)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=1,Item=Class'DHTrenchMaceItem_Grenade')
    RoleItems(91)=(Role=Class'DH_ZBerserker',Slot=SLOT_Primary,Index=2,Item=Class'DHTrenchMaceItem_Bone')

    // DH_ZTanker: Tank Crewman
    RoleSettings(100)=(Role=Class'DH_ZTanker',Setting=ROLE_Limit,Value=2)
}
