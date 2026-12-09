//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Leningrad_Push.
//==============================================================================

class DHMapData_Leningrad_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (high confidence): Level description: Operation Nordlicht, Nevsky Prospect, January 1942 (fictional).
    Year=1942
    Month=1
    AxisUnitName="170th Infantry Division, Eleventh Army"
    AlliesUnitName="The people of Leningrad"
    AxisUnitDescription="For months your unit has been entrenched in vicious street fighting within the city of Leningrad. It seems that for every building captured another is overrun. Hitler has ordered the city to be taken, so that is what must be done. ||Objectives:||All 4 objecives must be taken along the Nevsky Prospect. Infantry and tanks will have to work in close unison to claw their way through the frozen barricades against stiff resistance. The enemy has nowhere to turn, this is why he fights so savagely. He will not surrender!"
    AlliesUnitDescription="Despite the shelling, starvation, disease, evacuations, and the unbearable cold you are still here. This is your city, your beloved Leningrad, all but a burning shell of her former glory. There is nowhere to run now, the Hitlerite invaders and the Finns have Leningrad in their grasp. Only one hope remains for Leningrad; Her people!||Objectives:||There are 4 objectives to be held. Each objective is located along the Nevsky Prospect, in the heart of Leningrad. They must be held at all cost!"
    AxisReinforcementInterval=6
    AlliesReinforcementInterval=16
    RoundDuration=34
    BaseMunitionPercentages(0)=80.0
    TempFahrenheit=-13
    Season=SEASON_Winter
    Weather=WEATHER_Snowy
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_PanzerIIILTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=14,MaxActive=2)
    VehiclePools(1)=(Tag=Kv1s,VehicleClass=Class'DH_KV1sTank_Snow',RespawnTime=30.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_PanzerIVF1Tank_Snow',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(3)=(Tag=KV1,VehicleClass=Class'DH_KV1ETank_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(4)=(VehicleClass=Class'DH_T3476TankSnow',bIsInitiallyActive=true,RespawnTime=50.0,MaxSpawns=2,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_RKKA_SnowAssaultLate',Setting=ROLE_Limit,Value=4)
    RoleSettings(1)=(Role=Class'DH_RKKA_SnowSniper',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_WHAntiTank_Snow',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WHAssault_Snow',Setting=ROLE_PrimaryWeaponType,WeaponType=WT_SMG)
    RoleItems(0)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Secondary,Index=0,Item=Class'DH_TT33Weapon')
    RoleItems(1)=(Role=Class'DH_RKKA_SnowAntiTank',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(2)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPD40Weapon',Amount=6,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(3)=(Role=Class'DH_RKKA_SnowAssaultLate',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(4)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPD40Weapon',Amount=15,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(5)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(6)=(Role=Class'DH_RKKA_SnowEngineerLate',Slot=SLOT_Grenade,Index=1,Item=Class'DH_F1GrenadeWeapon',Amount=2)
    RoleItems(7)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=0,Item=Class'DH_SVT40Weapon')
    RoleItems(8)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=1,Item=None,Attachment=Class'SVT40AmmoPouch')
    RoleItems(9)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None,Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(10)=(Role=Class'DH_RKKA_SnowFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(11)=(Role=Class'DH_RKKA_SnowSniper',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT40ScopedWeapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(12)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(13)=(Role=Class'DH_RKKA_SnowSquadLeaderLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_SVT38Weapon',Amount=15,Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(14)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=0,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(15)=(Role=Class'DH_RKKA_TankCrewmanLate',Slot=SLOT_Primary,Index=1,Item=None,Amount=6)
    RoleItems(16)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=0,Item=Class'DH_MP40Weapon',Attachment=Class'ROKar98AmmoPouch')
    RoleItems(17)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(18)=(Role=Class'DH_WHAntiTank_Snow',Slot=SLOT_Grenade,Index=1,Item=Class'DH_GLWeapon',Amount=3)
    RoleItems(19)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP38Weapon',Amount=3)
    RoleItems(20)=(Role=Class'DH_WHAssault_Snow',Slot=SLOT_Primary,Index=2,Item=None,Amount=3)
    RoleItems(21)=(Role=Class'DH_WHCombatEngineer_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPD40Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(22)=(Role=Class'DH_WHCombatEngineer_Snow',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(23)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_G41Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(24)=(Role=Class'DH_WHFireteamLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_SVT38Weapon',Attachment=Class'SVT40AmmoPouch')
    RoleItems(25)=(Role=Class'DH_WHGunner_Snow',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(26)=(Role=Class'DH_WHSniper_Snow',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(27)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP41Weapon')
    RoleItems(28)=(Role=Class'DH_WHSquadLeader_Snow',Slot=SLOT_Primary,Index=2,Item=Class'DH_PPSh41Weapon',Attachment=Class'ROPPSh41AmmoPouch')
    RoleItems(29)=(Role=Class'DH_WHTanker',Slot=SLOT_Primary,Index=1,Item=None)
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank_Snow',Item="")
}
