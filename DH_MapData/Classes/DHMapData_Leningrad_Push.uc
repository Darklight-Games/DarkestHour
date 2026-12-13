//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Leningrad_Push.
//==============================================================================

class DHMapData_Leningrad_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Small
    // Date (high confidence): Level description: Operation Nordlicht, Nevsky Prospect, January 1942 (fictional).
    Year=1942
    Month=1
    AlliedNation=NATION_USSR

    // --- Briefing ---
    AxisUnitName="170th Infantry Division, Eleventh Army"
    AlliesUnitName="The people of Leningrad"
    AxisUnitDescription="For months your unit has been entrenched in vicious street fighting within the city of Leningrad. It seems that for every building captured another is overrun. Hitler has ordered the city to be taken, so that is what must be done. ||Objectives:||All 4 objecives must be taken along the Nevsky Prospect. Infantry and tanks will have to work in close unison to claw their way through the frozen barricades against stiff resistance. The enemy has nowhere to turn, this is why he fights so savagely. He will not surrender!"
    AlliesUnitDescription="Despite the shelling, starvation, disease, evacuations, and the unbearable cold you are still here. This is your city, your beloved Leningrad, all but a burning shell of her former glory. There is nowhere to run now, the Hitlerite invaders and the Finns have Leningrad in their grasp. Only one hope remains for Leningrad; Her people!||Objectives:||There are 4 objectives to be held. Each objective is located along the Nevsky Prospect, in the heart of Leningrad. They must be held at all cost!"

    // --- Round ---
    RoundDuration=34
    NumObjectiveWin=5
    AxisReinforcementInterval=6
    AlliesReinforcementInterval=16
    BaseMunitionPercentages(0)=80.0 // Axis.

    // --- Environment ---
    TempFahrenheit=-13
    Season=SEASON_Winter
    Weather=WEATHER_Snowy

    // --- Vehicles ---
    MaxTeamVehicles(0)=2 // Axis.
    MaxTeamVehicles(1)=1 // Allies.

    // Axis vehicles
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIILTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=14,MaxActive=2) // Respawn 30 seconds.
    VehiclePools(1)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1) // Respawn 1:00.

    // Allies vehicles
    VehiclePools(2)=(Tag=Kv1s,VehicleClass=Class'DH_KV1sTank_Snow',RespawnTime=30.0,MaxSpawns=2,MaxActive=1) // Respawn 30 seconds.
    VehiclePools(3)=(Tag=KV1,VehicleClass=Class'DH_KV1ETank_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1) // Respawn 2:00.
    VehiclePools(4)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=2,MaxActive=1) // Respawn 50 seconds.

    // --- Roles ---
    // DH_RKKA_SnowAntiTank: Anti-Tank Soldier
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_RKKA_SnowAssaultLate: Assault Trooper
    RoleSettings(10)=(Role=Class'DH_RKKA_SnowAssaultLate',Setting=ROLE_Limit,Value=4)
    RoleItems(10)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(11)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROPPSh41AmmoPouch')

    // DH_RKKA_SnowEngineerLate: Combat Engineer
    RoleItems(20)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(21)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(22)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Grenade,Index=1,Item=Class'DH_F1GrenadeWeapon')

    // DH_RKKA_SnowFireteamLeader: Fireteam Leader
    RoleItems(30)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon')
    RoleItems(31)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'SVT40AmmoPouch')
    RoleItems(32)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(33)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_RKKA_SnowSniper: Sniper
    RoleSettings(40)=(Role=Class'DH_RKKA_SnowSniper',Setting=ROLE_Limit,Value=2)
    RoleItems(40)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_SnowSquadLeaderLate: Squad Leader
    RoleItems(50)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(51)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Attachment=Class'ROMN9130AmmoPouch')

    // DH_RKKA_TankCrewmanLate: Tank Crewman
    RoleSettings(60)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleItems(60)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPS43AmmoPouch')

    // DH_WHAntiTank_Snow: Tank Hunter
    RoleSettings(70)=(Role=Class'DH_WHAntiTank_Snow',Setting=ROLE_Limit,Value=2)
    RoleItems(70)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(71)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(72)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Grenade,Index=1,Item=Class'DH_GLWeapon')
    RoleGivenItems(70)=(Role=Class'DH_WHAntiTank_Snow',Item="")

    // DH_WHAssault_Snow: Assault Trooper
    RoleSettings(80)=(Role=Class'DH_WHAssault_Snow',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(80)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon')

    // DH_WHCombatEngineer_Snow: Combat Engineer
    RoleItems(90)=(Role=Class'DH_WHCombatEngineer_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(91)=(Role=Class'DH_WHCombatEngineer_Snow',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_WHFireteamLeader_Snow: Corporal
    RoleItems(100)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(101)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT38Weapon',Attachment=Class'SVT40AmmoPouch')

    // DH_WHGunner_Snow: Machine-Gunner
    RoleItems(110)=(Role=Class'DH_WHGunner_Snow',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WHSniper_Snow: Sniper
    RoleItems(120)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_WHSquadLeader_Snow: Sergeant
    RoleItems(130)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41Weapon')
    RoleItems(131)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')

    // DH_WHTanker: Tank Crewman
    RoleItems(140)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
}
