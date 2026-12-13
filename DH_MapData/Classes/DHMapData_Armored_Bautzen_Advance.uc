//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Bautzen_Advance.
//==============================================================================

class DHMapData_Armored_Bautzen_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Battle of Bautzen; Polish 2nd Army vs 4th Panzer Army.
    Year=1945
    Month=4
    AlliedNation=NATION_Poland

    // --- Briefing ---
    AxisUnitName="4th Panzer Army, comprising of Hermann Göring Panzer Division, 17th Infantry Division and the remenants of 545th Volksgrenadier Division"
    AlliesUnitName="Polish 2nd Army, comprising of 1st Polish Armoured Corps and the 5th, 7th, 8th, 9th and 10th Infantry Divisions"
    AxisUnitDescription=""
    AlliesUnitDescription=""

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=5
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=6
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(0)=40.0 // Axis.

    // --- Environment ---
    TempFahrenheit=55

    // --- Setup phase ---
    SetupPhaseDuration=100
    PhaseEndReinforcements=(AxisReinforcements=50,AlliesReinforcements=54)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PantherGTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVJTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVHTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=6) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_HetzerDestroyer_CamoOne_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_StuH42Destroyer',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_Tiger2BTank',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=6,MaxActive=2) // Respawn 3:00.
    VehiclePools(9)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoTwo',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(12)=(VehicleClass=Class'DH_SdKfz251_22Transport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_Sdkfz2341ArmoredCar_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(15)=(VehicleClass=Class'DH_IS2Tank_Late_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_SU76Destroyer_Polish',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_ISU152Destroyer_Late_Green',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_BA64ArmoredCar_Polish',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_T3485Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10) // Unlimited spawns.
    VehiclePools(20)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(21)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(22)=(VehicleClass=Class'DH_ZiS5vTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(23)=(VehicleClass=Class'DH_T60Tank',bIsInitiallyActive=true,MaxSpawns=3,MaxActive=1)
    VehiclePools(24)=(VehicleClass=Class'DH_T3476Tank_CamoA',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.
    VehiclePools(25)=(VehicleClass=Class'DH_UniversalCarrierTransport_Polish',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // --- Roles ---
    // DH_FJ45FireteamLeader: Corporal
    RoleSettings(0)=(Role=Class'DH_FJ45FireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(0)=(Role=Class'DH_FJ45FireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_FJ45FireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_FG42Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_FJ45Sniper: Sniper
    RoleSettings(10)=(Role=Class'DH_FJ45Sniper',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_FJ45Sniper',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(11)=(Role=Class'DH_FJ45Sniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')

    // DH_FJ45SquadLeader: Sergeant
    RoleItems(20)=(Role=Class'DH_FJ45SquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_FG42Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_LWGunner: Machine-Gunner
    RoleItems(30)=(Role=Class'DH_LWGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')
    RoleItems(31)=(Role=Class'DH_LWGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon')

    // DH_LWP_StandardAntiTankLate: Anti-Tank Soldier
    RoleSettings(40)=(Role=Class'DH_LWP_StandardAntiTankLate',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_LWP_StandardAntiTankLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleGivenItems(40)=(Role=Class'DH_LWP_StandardAntiTankLate',Item="")

    // DH_LWP_StandardAssaultLate: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_LWP_StandardAssaultLate',Setting=ROLE_Limit,Value=4)
    RoleItems(50)=(Role=Class'DH_LWP_StandardAssaultLate',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_LWP_StandardEngineerLate: Combat Engineer
    RoleItems(60)=(Role=Class'DH_LWP_StandardEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(61)=(Role=Class'DH_LWP_StandardEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M38Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(62)=(Role=Class'DH_LWP_StandardEngineerLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'SVT40AmmoPouch')

    // DH_LWP_StandardGunnerLate: Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_LWP_StandardGunnerLate',Setting=ROLE_Limit,Value=2)

    // DH_LWP_StandardRadioOperatorLate: Radio Operator
    RoleSettings(80)=(Role=Class'DH_LWP_StandardRadioOperatorLate',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_LWP_StandardRadioOperatorLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_LWP_StandardSniperLate: Sniper
    RoleItems(90)=(Role=Class'DH_LWP_StandardSniperLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_LWP_TankCrewman: Tank Crewman
    RoleSettings(100)=(Role=Class'DH_LWP_TankCrewman',Setting=ROLE_Limit,Value=24)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(110)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(110)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHAssault: Assault Trooper
    RoleItems(120)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHRadioman: Radio Operator
    RoleSettings(130)=(Role=Class'DH_WHRadioman',Setting=ROLE_Limit,Value=2)

    // DH_WHTanker: Tank Crewman
    RoleSettings(140)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=20)
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
