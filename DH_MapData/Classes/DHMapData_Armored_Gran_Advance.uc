//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Gran_Advance.
//==============================================================================

class DHMapData_Armored_Gran_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (medium confidence): Confirmed by lead leveler as the Gran bridgehead in Hungary; February 1945 (Operation Südwind) is assumed. Its units are wrong and need a map rework.
    Year=1945
    Month=2

    // --- Briefing ---
    AxisUnitName="Kampfgruppe Tanz. Elements of the SS Panzer Brigade Nibelungen."
    AlliesUnitName="Task Force Noble.  Elements of Combat Command B, 16th Armored Division"
    AxisUnitDescription="Our Kampfgruppe has been pushed back from our positions in Germany. With the Russians at our rear, we must hold for long enough to allow as many troops to flee west. You have limited reserves of heavy armour available, use it well"
    AlliesUnitDescription="The end of the war is near. As the germans retreat into Czechoslovakia, our task is to puruse them east towards the Russians. Expect desperate defence from the Germans."

    // --- Round ---
    RoundDuration=60
    NumObjectiveWin=8
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.525
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=45.0 // Axis.
    BaseMunitionPercentages(1)=75.0 // Allies.
    DangerZoneNeutral=44

    // --- Environment ---
    TempFahrenheit=54

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=2,MaxActive=1)

    // --- Setup phase ---
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    bScaleUpPhaseEndReinforcements=false
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_JagdpantherTank_ArdennesOne',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=6,MaxActive=1) // Respawn 5:00.
    VehiclePools(1)=(VehicleClass=Class'DH_JagdtigerTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1) // Respawn 5:00.
    VehiclePools(2)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(3)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(4)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10) // Unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(6)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(7)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(8)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10) // Unlimited spawns.
    VehiclePools(9)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(10)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.

    // Allies vehicles
    VehiclePools(11)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255) // Unlimited spawns, unlimited active.
    VehiclePools(12)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3) // Unlimited spawns.
    VehiclePools(13)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2) // Respawn 30 seconds, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1) // Unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(16)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(17)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true) // Unlimited spawns.
    VehiclePools(18)=(VehicleClass=Class'DH_HellcatTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.
    VehiclePools(19)=(VehicleClass=Class'DH_ShermanTank_M4A3E8',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2) // Unlimited spawns.

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")

    // DH_USCorporalAutumn: Corporal
    RoleSettings(10)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=None)
    RolePawns(10)=(Role=Class'DH_USCorporalAutumn',PawnClass=Class'DH_USTrenchcoatPawn',Weight=1.0)

    // DH_USEngineerAutumn: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USRadioOperatorAutumn: Radio Operator
    RoleSettings(30)=(Role=Class'DH_USRadioOperatorAutumn',Setting=ROLE_Limit,Value=2)

    // DH_USSergeantAutumn: Sergeant
    RoleSettings(40)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleItems(40)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(41)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')

    // DH_USSniperAutumn: Sniper
    RoleSettings(50)=(Role=Class'DH_USSniperAutumn',Setting=ROLE_Limit,Value=2)
    RoleItems(50)=(Role=Class'DH_USSniperAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleItems(60)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_BARWeapon')
    RoleItems(61)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(70)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=20)
    RoleItems(70)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_GreaseGunWeapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(71)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_VSAntiTank: Tank Hunter
    RoleSettings(80)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_G98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(81)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleGivenItems(80)=(Role=Class'DH_VSAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_VSAssault: Assault Trooper
    RoleSettings(90)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=1)
    RoleItems(90)=(Role=Class'DH_VSAssault',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_VSGunner: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)

    // DH_VSRifleman: Rifleman
    RoleItems(110)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHAntiTank: Tank Hunter
    RoleItems(120)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHAssault: Assault Trooper
    RoleSettings(130)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(130)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHCombatEngineer: Combat Engineer
    RoleSettings(140)=(Role=Class'DH_WHCombatEngineer',Setting=ROLE_Limit,Value=1)
    RoleGivenItems(140)=(Role=Class'DH_WHCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_WHFireteamLeaderC: Corporal
    RoleSettings(150)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(150)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunner: Machine-Gunner
    RoleItems(160)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')

    // DH_WHMarksman: Marksman
    RoleItems(170)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(171)=(Role=Class'DH_WHMarksman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WHRifleman: Rifleman
    RoleSettings(180)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=5)

    // DH_WHSniper: Sniper
    RoleItems(190)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHSquadLeaderC: Sergeant
    RoleSettings(200)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)
    RoleItems(200)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(201)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleSettings(210)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=18)
    RoleItems(210)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
