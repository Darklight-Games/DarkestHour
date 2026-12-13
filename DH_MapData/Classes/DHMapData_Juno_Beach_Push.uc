//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Juno_Beach_Push.
//==============================================================================

class DHMapData_Juno_Beach_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Juno Beach: D-Day.
    Year=1944
    Month=6
    AlliedNation=NATION_Canada

    // --- Briefing ---
    AxisUnitName="716. Infanterie-Division"
    AlliesUnitName="Canadian Royal New Brunswick Regiment"
    AxisUnitDescription="From: HQ 716th Division||To: All Troops of the Atlantic Wall||The day has come! Large enemy forces are attempting to land on our fortified territories.|We will defend these beaches to the extreme limit! Man, Machine, and Fortification will become a single unit; a single weapon in the defense of the Reich.|Some consider this Division to be a second-line unit. Yet now, the front line of battle has come to us. We will fight this battle in such a way as to make all of the Fatherland proud of us. Comrades, This I Know!"
    AlliesUnitDescription="From: HQ 3rd Canadian Infantry Division||To: OC The Royal New Brunswick Regiment (RNBR)||Rough sea conditions are delaying the landing of your armoured support.You must press on and get off the beach as quickly as you can.|We will get your tanks ashore within minutes. Cooperate closely with them as the area is very heavily defended by the Germans.|Take the intitial objectives then prepare to move on Caen."

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=9
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    BaseMunitionPercentages(0)=100.0 // Axis.
    BaseMunitionPercentages(1)=100.0 // Allies.

    // --- Environment ---
    TempFahrenheit=75

    // --- Setup phase ---
    SpawningEnabledTime=60
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    MaxTeamVehicles(0)=0 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Allies vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_DDay',bIsInitiallyActive=true,RespawnTime=90.0,MaxSpawns=4,MaxActive=1) // Respawn 1:30.

    // --- Roles ---
    // DH_CanadianAntiTankRoyalNewBrunswicks: Tank Hunter
    RoleItems(0)=(Role=Class'DH_CanadianAntiTankRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_CanadianLanceCorporalRoyalNewBrunswicks: Lance Corporal
    RoleItems(10)=(Role=Class'DH_CanadianLanceCorporalRoyalNewBrunswicks',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_CanadianRadioOperatorRoyalNewBrunswicks: Radio Operator
    RoleItems(20)=(Role=Class'DH_CanadianRadioOperatorRoyalNewBrunswicks',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_CanadianSquadMGRoyalNewBrunswicks: Light Machine-Gunner
    RoleSettings(30)=(Role=Class'DH_CanadianSquadMGRoyalNewBrunswicks',Setting=ROLE_Limit,Value=3)

    // DH_CanadianTanker1stHussars: Tank Crewman
    RoleSettings(40)=(Role=Class'DH_CanadianTanker1stHussars',Setting=ROLE_Limit,Value=2)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(50)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)
    RoleGivenItems(50)=(Role=Class'DH_WHAntiTank',Item="DH_Weapons.DH_PanzerFaustWeapon")

    // DH_WHFireteamLeader: Corporal
    RoleItems(60)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHMarksman: Marksman
    RoleSettings(70)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(70)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROMN9130AmmoPouch')
}
