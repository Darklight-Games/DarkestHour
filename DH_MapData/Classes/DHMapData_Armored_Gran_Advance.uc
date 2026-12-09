//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Gran_Advance.
//==============================================================================

class DHMapData_Armored_Gran_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (medium confidence): Confirmed by lead leveler as the Gran bridgehead in Hungary; February 1945 (Operation Südwind) is assumed. Its units are wrong and need a map rework.
    Year=1945
    Month=2
    AxisUnitName="Kampfgruppe Tanz. Elements of the SS Panzer Brigade Nibelungen."
    AlliesUnitName="Task Force Noble.  Elements of Combat Command B, 16th Armored Division"
    AxisUnitDescription="Our Kampfgruppe has been pushed back from our positions in Germany. With the Russians at our rear, we must hold for long enough to allow as many troops to flee west. You have limited reserves of heavy armour available, use it well"
    AlliesUnitDescription="The end of the war is near. As the germans retreat into Czechoslovakia, our task is to puruse them east towards the Russians. Expect desperate defence from the Germans."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=60
    AlliesToAxisRatio=0.525
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=45.0
    BaseMunitionPercentages(1)=75.0
    DangerZoneNeutral=44
    TempFahrenheit=54
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=2,MaxActive=1)
    SetupPhaseDuration=180
    SpawningEnabledTime=20
    bScaleUpPhaseEndReinforcements=false
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=255)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank_M4A376W',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(2)=(VehicleClass=Class'DH_JacksonTank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2)
    VehiclePools(3)=(VehicleClass=Class'DH_M7Priest',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_M3A1HalftrackTransport',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(5)=(VehicleClass=Class'DH_GMCTruckTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(6)=(VehicleClass=Class'DH_JagdpantherTank_ArdennesOne',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_JagdtigerTank',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_OpelBlitzTransport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(9)=(VehicleClass=Class'DH_PantherGTank_CamoOne',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3)
    VehiclePools(10)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(11)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    VehiclePools(12)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(13)=(VehicleClass=Class'DH_GMCTruckSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=3,bIgnoreMaxTeamVehicles=true)
    VehiclePools(14)=(VehicleClass=Class'DH_OpelBlitzSupport',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true)
    VehiclePools(15)=(VehicleClass=Class'DH_PanzerIVHTank_CamoThree',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=10)
    VehiclePools(16)=(VehicleClass=Class'DH_HellcatTank',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(17)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(18)=(VehicleClass=Class'DH_ShermanTank_M4A3E8',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=2)
    VehiclePools(19)=(VehicleClass=Class'DH_HetzerDestroyer_CamoThree_Bushes',bIsInitiallyActive=true,MaxSpawns=255,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(1)=(Role=Class'DH_USCorporalAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(2)=(Role=Class'DH_USRadioOperatorAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_USSergeantAutumn',Setting=ROLE_Limit,Value=3)
    RoleSettings(4)=(Role=Class'DH_USSniperAutumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(5)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=20)
    RoleSettings(6)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=2)
    RoleSettings(7)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=1)
    RoleSettings(8)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)
    RoleSettings(9)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleSettings(10)=(Role=Class'DH_WHCombatEngineer',Setting=ROLE_Limit,Value=1)
    RoleSettings(11)=(Role=Class'DH_WHFireteamLeaderC',Setting=ROLE_Limit,Value=3)
    RoleSettings(12)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=5)
    RoleSettings(13)=(Role=Class'DH_WHSquadLeaderC',Setting=ROLE_Limit,Value=3)
    RoleSettings(14)=(Role=Class'DH_WHTanker',Setting=ROLE_Limit,Value=18)
    RoleItems(0)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Amount=8,Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USAntiTankAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_M1GarandWeapon',Amount=8,Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(2)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(3)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(4)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')
    RoleItems(5)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1CarbineWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(6)=(Role=Class'DH_USSergeantAutumn',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P08LugerWeapon')
    RoleItems(7)=(Role=Class'DH_USSniperAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(8)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_BARWeapon')
    RoleItems(9)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon')
    RoleItems(10)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=None,Amount=2)
    RoleItems(11)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Primary,Index=0,Item=Class'DH_GreaseGunWeapon',Amount=6,Attachment=Class'DH_ThompsonAmmoPouch')
    RoleItems(12)=(Role=Class'DH_USTanker743rd',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon',Amount=2)
    RoleItems(13)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_G98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(14)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(15)=(Role=Class'DH_VSAssault',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(16)=(Role=Class'DH_VSRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(17)=(Role=Class'DH_WHAntiTank',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(18)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(19)=(Role=Class'DH_WHFireteamLeaderC',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(20)=(Role=Class'DH_WHGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')
    RoleItems(21)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(22)=(Role=Class'DH_WHMarksman',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(23)=(Role=Class'DH_WHSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(24)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(25)=(Role=Class'DH_WHSquadLeaderC',Slot=SLOT_Primary,Index=2,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(26)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_USAntiTankAutumn',Item="DH_weapons.DH_BazookaM9Weapon")
    RoleGivenItems(1)=(Role=Class'DH_VSAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")
    RoleGivenItems(2)=(Role=Class'DH_WHCombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
}
