//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Endsieg_Advance.
//==============================================================================

class DHMapData_Endsieg_Advance extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (high confidence): Berlin; description dates April 1945.
    Year=1945
    Month=4
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="Mixed defenders, consisting of SS, Hitler Youth, Wehrmacht and Volksturm, with limited panzers"
    AlliesUnitName="756 Rifle Regiment of the 150th Rifle Division, 3rd Shock Army"
    AxisUnitDescription="Eines der letzten heftigen Gefechte entwickelte sich um das Reichstagsgebäude, das von Wilhelm Mohnke mit SS-Männern bis zum 30. April gehalten wurde. Dann war auch dieser Kampf entschieden, als um 14:25 Uhr zwei Rotarmisten erstmals die sowjetische Flagge aus einem Fenster des deutschen Reichstags hissten. Um 22 Uhr desselben Tages wehte die rote Fahne auf der Kuppel des Gebäudes. Der sowjetische Soldat Michail Petrowitsch Minin (1922–2008) hat als erster Rotarmist die sowjetische Fahne auf den Reichstag gehisst. Das berühmte Photo von Jewgeni Ananjewitsch Chaldej entstand erst wenige Tage später. Über den Ruinen der Stadt wurde am 2. Mai 1945 um 6.55 Uhr früh (Moskauer Zeit) auf dem Brandenburger Tor neben der sowjetischen auch die weiß-rote polnische Flagge gehisst. Am 1. Mai kämpfte die Rote Armee noch gegen zahlreiche deutsche Widerstandsnester, und in den Morgenstunden des 2. Mai kapitulierte General Helmuth Weidling im Divisionsgefechtsstand General Tschuikows in einem Gebäude am Schulenburgring 2 in Berlin-Tempelhof. Bis 15 Uhr waren schließlich alle Kampfhandlungen eingestellt und die meisten der überlebenden rund 130.000 deutschen Soldaten gerieten in Kriegsgefangenschaft."
    AlliesUnitDescription="The Battle of Berlin, designated the Berlin Strategic Offensive Operation by the Soviet Union, was the final major offensive of the European Theatre of World War II. Starting on 16 April 1945, the Red Army breached the German front as a result of the Vistula–Oder Offensive and advanced westward as much as 40 kilometres a day through East Prussia, Lower Silesia, East Pomerania, and Upper Silesia, temporarily halting on a line 60 kilometres east of Berlin along the Oder River. When the offensive resumed, two Soviet fronts (army groups) attacked Berlin from the east and south, while a third overran German forces positioned north of Berlin. The Battle in Berlin lasted from 20 April 1945 until the morning of 2 May. The first defensive preparations at the outskirts of Berlin were made on 20 March, when the newly appointed commander of Army Group Vistula, General Gotthard Heinrici, correctly anticipated that the main Soviet thrust would be made over the Oder River. Before the main battle in Berlin commenced, the Soviets managed to encircle the city as a result of their success in the battles of the Seelow Heights and Halbe. During 20 April 1945, the 1st Belorussian Front led by Marshal Georgy Zhukov started shelling Berlin's city centre, while Marshal Ivan Konev's 1st Ukrainian Front had pushed in the north through the last formations of Army Group Centre. The German defences were mainly led by Helmuth Weidling and consisted of several depleted, badly equipped, and disorganised Wehrmacht and Waffen-SS divisions, as well as many Volkssturm and Hitler Youth members. Within the next few days, the Soviets rapidly advanced through the city and reached the city centre where close combat raged. Before the battle was over, German Führer Adolf Hitler and a number of his followers committed suicide. The city's defenders finally surrendered on 2 May. However, fighting continued to the north-west, west and south-west of the city until the end of the war in Europe on 8 May as German units fought westward so that they could surrender to the Western Allies rather than to the Soviets."

    // --- Round ---
    RoundDuration=0 // No time limit.
    NumObjectiveWin=15
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=40.0 // Axis.
    BaseMunitionPercentages(1)=80.0 // Allies.

    // --- Environment ---
    TempFahrenheit=55

    // --- Constructions ---
    // Axis constructions
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=3,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=4,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=-1,MaxActive=4) // Unlimited total.
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(9)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2) // Unlimited total.
    Constructions(10)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8) // Unlimited total.

    // Allies constructions
    Constructions(11)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=10) // Unlimited total.
    Constructions(12)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=-1,MaxActive=6) // Unlimited total.
    Constructions(13)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=6,MaxActive=3)
    Constructions(14)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=4,MaxActive=2)
    Constructions(15)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=3) // Unlimited total.
    Constructions(16)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=6) // Unlimited total.

    // --- Setup phase ---
    SetupPhaseDuration=180
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=43,AlliesReinforcements=47)

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=3 // Allies.

    // Axis vehicles
    VehiclePools(0)=(Tag=Uglyaxisclownpanthera,VehicleClass=Class'DH_PantherGTank_CamoThree',RespawnTime=300.0,MaxSpawns=3,MaxActive=1,OnActivatedEvent=Pantheron) // Respawn 5:00.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVJTank_CamoTwo',bIsInitiallyActive=true,RespawnTime=480.0,MaxSpawns=255,MaxActive=2) // Respawn 8:00, unlimited spawns.
    VehiclePools(2)=(VehicleClass=Class'DH_Stug3GDestroyer_Late',bIsInitiallyActive=true,RespawnTime=480.0,MaxSpawns=255,MaxActive=1) // Respawn 8:00, unlimited spawns.
    VehiclePools(3)=(Tag=smolyellowboi,VehicleClass=Class'DH_JagdpanzerIVL70Destroyer_CamoOne',RespawnTime=200.0,MaxSpawns=1,MaxActive=1) // Respawn 3:20.
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz251Transport_CamoFour',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(5)=(VehicleClass=Class'DH_OpelBlitzSupport_Dunkelgelb',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 3:00, unlimited spawns.
    VehiclePools(6)=(Tag=tigris,VehicleClass=Class'DH_TigerTank_Ardennes',RespawnTime=15.0,MaxSpawns=1,MaxActive=1) // Respawn 15 seconds.
    VehiclePools(7)=(Tag=uwagaczolgi,VehicleClass=Class'DH_Tiger2BTank_Ardennes',MaxSpawns=1,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_HetzerDestroyer_Berlin',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=3,MaxActive=1) // Respawn 5:00.

    // Allies vehicles
    VehiclePools(9)=(VehicleClass=Class'DH_IS2Tank_Berlin',bIsInitiallyActive=true,RespawnTime=180.0,MaxSpawns=6,MaxActive=1) // Respawn 3:00.
    VehiclePools(10)=(VehicleClass=Class'DH_T3485Tank_Berlin',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=255,MaxActive=2) // Respawn 45 seconds, unlimited spawns.
    VehiclePools(11)=(VehicleClass=Class'DH_ISU152Destroyer_Berlin',bIsInitiallyActive=true,RespawnTime=300.0,MaxSpawns=5,MaxActive=1) // Respawn 5:00.
    VehiclePools(12)=(VehicleClass=Class'DH_ShermanTank_M4A276W_Berlin',bIsInitiallyActive=true,RespawnTime=75.0,MaxSpawns=4,MaxActive=1) // Respawn 1:15.
    VehiclePools(13)=(VehicleClass=Class'DH_SU76Destroyer_Berlin',bIsInitiallyActive=true,RespawnTime=40.0,MaxSpawns=255,MaxActive=1) // Respawn 40 seconds, unlimited spawns.
    VehiclePools(14)=(VehicleClass=Class'DH_M3A1HalftrackTransport_Soviet',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=60.0,MaxSpawns=255,MaxActive=1,bIgnoreMaxTeamVehicles=true) // Respawn 1:00, unlimited spawns.
    VehiclePools(15)=(VehicleClass=Class'DH_ZiS5vTruckSupport',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=2,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.

    // --- Roles ---
    // DH_FJ45Assault: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_FJ45Assault',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_FJ45Assault',Slot=SLOT_Primary,Index=0,Item=Class'DH_FG42Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(1)=(Role=Class'DH_FJ45Assault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MAB38Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(2)=(Role=Class'DH_FJ45Assault',Slot=SLOT_Secondary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_FJ45Assault',Item="")

    // DH_FJ45CombatEngineer: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_FJ45CombatEngineer',Setting=ROLE_Limit,Value=1)
    RoleGivenItems(10)=(Role=Class'DH_FJ45CombatEngineer',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_LWRifleman: Rifleman
    RoleSettings(20)=(Role=Class'DH_LWRifleman',Setting=ROLE_Limit,Value=3)
    RoleItems(20)=(Role=Class'DH_LWRifleman',Slot=SLOT_Primary,Index=0,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(21)=(Role=Class'DH_LWRifleman',Slot=SLOT_Primary,Index=1,Item=Class'DH_M9531Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(22)=(Role=Class'DH_LWRifleman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_RKKA_StandardAntiTankLate: Anti-Tank Soldier
    RoleSettings(30)=(Role=Class'DH_RKKA_StandardAntiTankLate',Setting=ROLE_Limit,Value=2)
    RoleItems(30)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PTRDWeapon')
    RoleItems(31)=(Role=Class'DH_RKKA_StandardAntiTankLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(30)=(Role=Class'DH_RKKA_StandardAntiTankLate',Item="")

    // DH_RKKA_StandardAssaultLate: Assault Trooper
    RoleSettings(40)=(Role=Class'DH_RKKA_StandardAssaultLate',Setting=ROLE_Limit,Value=5)
    RoleItems(40)=(Role=Class'DH_RKKA_StandardAssaultLate',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_RKKA_StandardEngineerLate: Combat Engineer
    RoleSettings(50)=(Role=Class'DH_RKKA_StandardEngineerLate',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_RKKA_StandardEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleGivenItems(50)=(Role=Class'DH_RKKA_StandardEngineerLate',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_RKKA_StandardFireteamLeaderLate: Fireteam Leader
    RoleSettings(60)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Setting=ROLE_Limit,Value=3)
    RoleItems(60)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(61)=(Role=Class'DH_RKKA_StandardFireteamLeaderLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT40Weapon',Attachment=Class'ROSVT40AmmoPouch')

    // DH_RKKA_StandardGunnerLate: Machine-Gunner
    RoleSettings(70)=(Role=Class'DH_RKKA_StandardGunnerLate',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_RKKA_StandardGunnerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_DT29Weapon')
    RoleItems(71)=(Role=Class'DH_RKKA_StandardGunnerLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_StandardRadioOperatorLate: Radio Operator
    RoleSettings(80)=(Role=Class'DH_RKKA_StandardRadioOperatorLate',Setting=ROLE_Limit,Value=2)
    RoleItems(80)=(Role=Class'DH_RKKA_StandardRadioOperatorLate',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(81)=(Role=Class'DH_RKKA_StandardRadioOperatorLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_StandardRiflemanLate: Rifleman
    RoleItems(90)=(Role=Class'DH_RKKA_StandardRiflemanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(91)=(Role=Class'DH_RKKA_StandardRiflemanLate',Slot=SLOT_Primary,Index=2,Item=Class'DH_MN9130Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_StandardSniperLate: Sniper
    RoleSettings(100)=(Role=Class'DH_RKKA_StandardSniperLate',Setting=ROLE_Limit,Value=2)
    RoleItems(100)=(Role=Class'DH_RKKA_StandardSniperLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Attachment=Class'ROSVT40AmmoPouch')
    RoleItems(101)=(Role=Class'DH_RKKA_StandardSniperLate',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_RKKA_StandardSquadLeaderLate: Squad Leader
    RoleSettings(110)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Setting=ROLE_Limit,Value=3)
    RoleItems(110)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40Weapon')
    RoleItems(111)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Slot=SLOT_Secondary,Index=1,Item=Class'DH_P38Weapon')
    RoleGivenItems(110)=(Role=Class'DH_RKKA_StandardSquadLeaderLate',Item="")

    // DH_VSAntiTank: Tank Hunter
    RoleSettings(120)=(Role=Class'DH_VSAntiTank',Setting=ROLE_Limit,Value=3)
    RoleItems(120)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_M9530Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(121)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Primary,Index=2,Item=Class'DH_G98Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(122)=(Role=Class'DH_VSAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleGivenItems(120)=(Role=Class'DH_VSAntiTank',Item="DH_Weapons.DH_PanzerfaustWeapon")

    // DH_VSAssault: Assault Trooper
    RoleSettings(130)=(Role=Class'DH_VSAssault',Setting=ROLE_Limit,Value=1)
    RoleItems(130)=(Role=Class'DH_VSAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP3008Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(131)=(Role=Class'DH_VSAssault',Slot=SLOT_Primary,Index=2,Item=Class'DH_GeratPWeapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_VSGunner: Machine-Gunner
    RoleSettings(140)=(Role=Class'DH_VSGunner',Setting=ROLE_Limit,Value=1)
    RoleItems(140)=(Role=Class'DH_VSGunner',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WHAssault: Assault Trooper
    RoleSettings(150)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(150)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(151)=(Role=Class'DH_WHAssault',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleGivenItems(150)=(Role=Class'DH_WHAssault',Item="")

    // DH_WHFireteamLeader: Corporal
    RoleSettings(160)=(Role=Class'DH_WHFireteamLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(160)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(161)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_VG15Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(162)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(163)=(Role=Class'DH_WHFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')

    // DH_WHRadioman: Radio Operator
    RoleItems(170)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(171)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(172)=(Role=Class'DH_WHRadioman',Slot=SLOT_Primary,Index=2,Item=Class'DH_Vz24Weapon',Attachment=Class'ROKar98AmmoPouch')

    // DH_WHRifleman: Rifleman
    RoleSettings(180)=(Role=Class'DH_WHRifleman',Setting=ROLE_Limit,Value=4)

    // DH_WSSAntiTank: Tank Hunter
    RoleItems(190)=(Role=Class'DH_WSSAntiTank',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSSniper: Sniper
    RoleItems(200)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43ScopedWeapon',Attachment=Class'ROG43AmmoPouch')

    // DH_WSSSquadLeader: Sergeant
    RoleSettings(210)=(Role=Class'DH_WSSSquadLeader',Setting=ROLE_Limit,Value=3)
    RoleItems(210)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(211)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=2,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(212)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Secondary,Index=2,Item=Class'DH_P38Weapon')

    // DH_WSSTanker: Tank Crewman
    RoleSettings(220)=(Role=Class'DH_WSSTanker',Setting=ROLE_Limit,Value=4)
    RoleItems(220)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')
    RoleItems(221)=(Role=Class'DH_WSSTanker',Slot=SLOT_Primary,Index=1,Item=Class'DH_M712Weapon',Attachment=Class'DH_C96AmmoPouch')
}
