//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Hill_400_Push.
//==============================================================================

class DHMapData_Hill_400_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Level description: 30 November 1944.
    Year=1944
    Month=11

    // --- Briefing ---
    AxisUnitName="GrenRgt 1044, 2nd Bn GrenRgt 980"
    AlliesUnitName="2nd Ranger Batallion; D and F Companies"
    AxisUnitDescription="Enemy movement has been detected in Bergstein with the intent of circling and capturing this hill.  Defend this vital artillery observation position at all costs.  Retreat is not an option."
    AlliesUnitDescription="30 November 1944||To: 2nd Ranger Battalion||From: CO/28th Infantry Regiment||“The batallion is to move to Bergstein with the mission of securing the town and taking the hill to the east.”"

    // --- Round ---
    RoundDuration=45
    AxisReinforcementInterval=21
    AlliesReinforcementInterval=10

    // --- Environment ---
    TempFahrenheit=40
    Season=SEASON_Autumn

    // --- Setup phase ---
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Allies vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1) // Respawn 2:00.

    // --- Roles ---
    // DH_USAntiTankAutumn: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTankAutumn',Setting=ROLE_Limit,Value=2)

    // DH_USCorporalAutumn: Corporal
    RoleItems(10)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(12)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_M1T17CarbineWeapon',Attachment=Class'DH_M1T17CarbineAmmoPouch')

    // DH_USEngineerAutumn: Combat Engineer
    RoleItems(20)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Attachment=Class'DH_ThompsonAmmoPouch')
    RoleGivenItems(20)=(Role=Class'DH_USEngineerAutumn',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USRadioOperatorAutumn: Radio Operator
    RoleItems(30)=(Role=Class'DH_USRadioOperatorAutumn',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USSniperAutumn: Sniper
    RoleItems(40)=(Role=Class'DH_USSniperAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')
    RoleGivenItems(40)=(Role=Class'DH_USSniperAutumn',Item="DH_Equipment.DHBinocularsItemAllied")

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RoleItems(50)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(51)=(Role=Class'DH_USSquadMGAutumn',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTank_Greatcoat: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WHAntiTank_Greatcoat',Setting=ROLE_Limit,Value=2)
    RoleSettings(71)=(Role=Class'DH_WHAntiTank_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleGivenItems(70)=(Role=Class'DH_WHAntiTank_Greatcoat',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_WHAssault_Greatcoat: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssault_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(80)=(Role=Class'DH_WHAssault_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')

    // DH_WHFireteamLeader_Greatcoat: Corporal
    RoleSettings(90)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(90)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunner_Greatcoat: Machine-Gunner
    RoleSettings(100)=(Role=Class'DH_WHGunner_Greatcoat',Setting=ROLE_Limit,Value=3)

    // DH_WHMortarman_Autumn: Mortar Operator
    RoleSettings(110)=(Role=Class'DH_WHMortarman_Autumn',Setting=ROLE_HandType,HandType=HAND_Gloved)

    // DH_WHSquadLeader_Greatcoat: Sergeant
    RoleSettings(120)=(Role=Class'DH_WHSquadLeader_Greatcoat',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(120)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(121)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=1,Item=None)
}
