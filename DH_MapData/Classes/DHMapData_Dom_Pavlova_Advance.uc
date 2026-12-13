//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Dom-Pavlova_Advance.
//==============================================================================

class DHMapData_Dom_Pavlova_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Level description: Stalingrad, early November 1942.
    Year=1942
    Month=11
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="518th Infantry Regiment of 295th Division (“Lower-Saxon-Division”) of LI Army Corps of 6th Army Group B of Army Group South       "
    AlliesUnitName="42nd Guards Rifle Regiment of 13th Guards Rifle Division of 62nd Army "
    AxisUnitDescription="The 295th Infantry Division was formed February 10, 1940. The majority of the men in the division are from Lower Saxony. The division has fought in combat operations in France and Ukraine, helping to capture Paris, Kiev, and Dnepropetrovsk.||The German troops in this regiment are thus experienced and battle-hardened men; but in order to continue the campaign to take Stalingrad, separate reinforcement companies of Hilfswilligens (Hiwis), i.e., disaffected non-Russian ethnic minorities such as Don Cossacks and Ukrainians, as well as Russian deserters, POWs, even criminals and adventurers, led by German NCOs, have been signed into service as conscripts to make up the heavy casualties sustained during the struggle for the strategic hill Mamayev Kurgan and defending against several massive Soviet counter-attacks at that position.||Your Objective is to take a four-storied apartment complex on Solnechnaya street in central Stalingrad.||This apartment complex has been a thorn in the side of the 6th Army for weeks. It is a strategically important building, however, because it has a commanding view over central Stalingrad and the large open space of 9th January Square, which allows the Soviets to see our troop movements, and it serves as a fortified base in the Red Army’s defense of the western Volga bank landing-points.||The river bank of the Volga is only 300 yards east of the apartment complex; eliminate the defenders of the apartment, and the 6th Army will have achieved an important strategic objective in its drive to take the ferryboat landing-points and cut off the Soviet Army’s reinforcements and supplies from the eastern bank.||If this is done, the remaining pockets of Soviet resistance inside the city will be isolated and destroyed. Stalingrad will be at last ours!! The apartment complex must be taken, no matter the cost!!"
    AlliesUnitDescription="The 13th Guards Rifles Division, formerly known as the 87th Rifles, has fought in major combat operations predating Hitler’s invasion of the Soviet Union, including the Soviet invasion of Poland in 1939 and the Winter War in Finland. When Hitler launched Operation Barbarossa on June 22, 1941, the 87th Rifles were immediately sent to the front on the same day and counter-attacked; the 87th Rifles then helped defend Kiev, the capital of Ukraine, in late August.||The men of the 42nd Guards Rifle Regiment are evenly split between highly experienced elite soldiers and conscripts who have only recently joined the regiment to make up for 50% casualties sustained during the recent Soviet offensive at Kharkov in May, 1942. ||Many men of the 13th Guards Division are either Siberians or “Siberianized” Russians; one Soviet war correspondent described the Siberians as “a sturdy folk, dour, inured to cold and hardship . . . men who can be depended on.”||Their beloved young commander, Major-General Aleksandr Rodimtsev (age 36), a veteran of the Spanish Civil War and Hero of the Soviet Union, has taught them the tactics of urban military warfare he learned while fighting in Spain. All the men are extremely enthusiastic, ready to fight, and willing to sacrifice themselves for the freedom of this city.||The siege of Pavlov’s House has lasted for weeks; the small garrison of a few dozen men has beaten back every German attack. Men and supplies are funneled into the House by means of a series of communications trenches located behind the apartment building.  The House provides a commanding view of the Stalingrad city centre and over the large open space of 9th January Square; German troop movements can be reported and attacked with machine-guns and rifle fire from this vantage point. Sergeant Yakov Pavlov, your platoon’s Squad Leader, has joked that the situation reminds him of the Alamo from history class.||The Germans have now captured just over 90% of Stalingrad and are just 300 yards from the western river bank of the Volga. If you lose the House, the Germans will most likely break through the remaining defensive line in central Stalingrad, seize the ferryboat landing-points, and cut off the reinforcements and supplies of the remaining Soviet forces defending the city. If that happens, the city will fall and the people will lose their freedom.||“Each single one of us must apply himself to the task of defending our beloved town, our homes and our families. Let us barricade every street; transform every district, every house into an impregnable fortress.” Defend the House!! (Stalingrad Regional Committee Proclamation)"

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=8
    AxisReinforcementInterval=3
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.49

    // --- Environment ---
    TempFahrenheit=20

    // --- Setup phase ---
    SetupPhaseDuration=50
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=22,AlliesReinforcements=24)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=0 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_Stug3GDestroyer',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=3,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 2:00.

    // --- Roles ---
    // DH_RKKA_GreatcoatAntiTankEarly: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAntiTankEarly',Setting=ROLE_Limit,Value=3)

    // DH_RKKA_GreatcoatFireteamLeaderEarly: Fireteam Leader
    RoleItems(10)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_GreatcoatFireteamLeaderEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_RKKA_GreenTelogreikaAssaultEarly: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultEarly',Setting=ROLE_Limit,Value=5)
    RoleItems(20)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultEarly',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultEarly',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RolePawns(20)=(Role=Class'DH_RKKA_GreenTelogreikaAssaultEarly',PawnClass=Class'DH_SovietTanTeloEarlyPawn',Weight=1.0)

    // DH_RKKA_GreenTelogreikaSniperEarly: Sniper
    RoleSettings(30)=(Role=Class'DH_RKKA_GreenTelogreikaSniperEarly',Setting=ROLE_Limit,Value=2)
    RolePawns(30)=(Role=Class'DH_RKKA_GreenTelogreikaSniperEarly',PawnClass=Class'DH_SovietTanTeloEarlyPawn',Weight=1.0)

    // DH_RKKA_GreenTelogreikaSquadLeaderEarly: Squad Leader
    RoleItems(40)=(Role=Class'DH_RKKA_GreenTelogreikaSquadLeaderEarly',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHFireteamLeader_Greatcoat: Corporal
    RoleItems(50)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon')
    RoleItems(51)=(Role=Class'DH_WHFireteamLeader_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WHGunner_Greatcoat: Machine-Gunner
    RoleSettings(60)=(Role=Class'DH_WHGunner_Greatcoat',Setting=ROLE_Limit,Value=4)
    RoleItems(60)=(Role=Class'DH_WHGunner_Greatcoat',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(61)=(Role=Class'DH_WHGunner_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_ZB30Weapon')

    // DH_WHSniper_Greatcoat: Sniper
    RoleItems(70)=(Role=Class'DH_WHSniper_Greatcoat',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
    RoleItems(71)=(Role=Class'DH_WHSniper_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_Kar98ScopedZF41Weapon')

    // DH_WHSquadLeader_Greatcoat: Sergeant
    RoleItems(80)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(81)=(Role=Class'DH_WHSquadLeader_Greatcoat',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon')

    // DH_WHTanker: Tank Crewman
    RoleItems(90)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
