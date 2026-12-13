//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Krasnyi_Oktyabr_Defence.
//==============================================================================

class DHMapData_Krasnyi_Oktyabr_Defence extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Defence'
    // Date (high confidence): RO Hist and Tac Guide: Krasnyi Oktyabr', Stalingrad, 29 September 1942.
    Year=1942
    Month=9
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="54th Infantry Regiment of 100th Jäger Division"
    AlliesUnitName="308 (Siberian) Rifle Division of 62nd Army"
    AxisUnitDescription="The troops of 100th Jäger are relatively fresh to the fighting in Stalingrad and are keen to take on the Soviet defenders.||Objectives:||You have 4 Objectives to take, starting with the parallel Objectives of the Central Yard and the Petrol Yard, outside the main factory buildings. There are a number of possible routes to the Objectives and the Soviets are forced to split their defences, unless all the Germans follow one route! With these two Objectives taken, the fighting moves indoors, with the Objectives of the Garage and the Construction Hall. Both of these can be retaken by the Soviets, so be careful!"
    AlliesUnitDescription="This is a division raised in Siberia. These are tough men, keen to prove their worth. Many of these men have prior military experience, making them formidable opposition to the German attackers.||Objectives:||The Germans have to start by attacking the areas outside the factory. They have a number of approach routes, so your forces will have to be split to cover as many as possible. But remember to communicate! If the two outside Objectives cannot be held, then the Garage and the Construction Hall must both be defended, although both can be retaken if lost!"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=3
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    AlliesToAxisRatio=0.48
    bHardTeamRatio=true

    // --- Environment ---
    Weather=WEATHER_Rainy

    // --- Setup phase ---
    SetupPhaseDuration=80
    SpawningEnabledTime=20
    PhaseEndReinforcements=(AxisReinforcements=12,AlliesReinforcements=12)

    // --- Roles ---
    // DH_RKKA_StandardSquadLeaderEarly: Squad Leader
    RoleItems(0)=(Role=Class'DH_RKKA_StandardSquadLeaderEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHAssault: Assault Trooper
    RoleItems(10)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WHFireteamLeader: Corporal
    RoleItems(20)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G41Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(21)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_Kar98Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHGunner_Greatcoat: Machine-Gunner
    RoleItems(30)=(Role=Class'DH_WHGunner_Greatcoat',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(31)=(Role=Class'DH_WHGunner_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_ZB30Weapon')

    // DH_WHMarksman_Greatcoat: Marksman
    RoleSettings(40)=(Role=Class'DH_WHMarksman_Greatcoat',Setting=ROLE_Limit,Value=1)

    // DH_WHSquadLeader: Sergeant
    RoleItems(50)=(Role=Class'DH_WHSquadLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
}
