//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Ginkel_Heath_Push.
//==============================================================================

class DHMapData_Ginkel_Heath_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): 4th Parachute Brigade drop at Ginkel Heath.
    Year=1944
    Month=9
    AlliedNation=NATION_Britain

    // --- Briefing ---
    AxisUnitName="4. SS PzGr. Ausb. & Ers. Btln"
    AlliesUnitName="4th Parachute Brigade"
    AxisUnitDescription="To: II SS Panzer Korps||From: HQ Army Group B-Arnhem||Immediately reinforce defenses in the area of EDE.||British and Polish Paratroopers continue to press us from this area.||Bottle them up, Bittrich, and get those damned Dutch SS off their asses and into the fight!"
    AlliesUnitDescription="To: 4th Parachute Brigade||From: OC 6th Parachute Division||You will commence the airborne attack on Dropzone Y in order to reinforce troops present and engage enemy forces in the area. You will capture and hold the German trench line south of the Dropzone and seize the emplacements closeby.||Visibility on the ground will be poor with smoke from burning heather. Expect good low concealment as DZ is covered with heather, gorse, and bush. Move as quickly as you can as there is concealment but almost no cover.||Intelligence reports second rate Wehrmacht in the area but, also reports various SS formations. Enemy response so far has been aggressive. Flak is heavy and you will jump low, from 500 feet.||The Dropzone is under fire. Good Luck to you...||Hackett."

    // --- Round ---
    RoundDuration=20
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10

    // --- Roles ---
    // DH_BritishAntiTankOx_Bucks: Tank Hunter
    RoleItems(0)=(Role=Class'DH_BritishAntiTankOx_Bucks',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(1)=(Role=Class'DH_BritishAntiTankOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(2)=(Role=Class'DH_BritishAntiTankOx_Bucks',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_BritishEngineerOx_Bucks: Combat Engineer
    RoleItems(10)=(Role=Class'DH_BritishEngineerOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_BritishLanceCorporalOx_Bucks: Lance Corporal
    RoleItems(20)=(Role=Class'DH_BritishLanceCorporalOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_BritishSergeantOx_Bucks: Corporal
    RoleItems(30)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=0,Item=Class'DH_StenMkIIWeapon')
    RoleItems(31)=(Role=Class'DH_BritishSergeantOx_Bucks',Slot=SLOT_Primary,Index=1,Item=None)

    // DH_BritishSniperOx_Bucks: Sniper
    RoleSettings(40)=(Role=Class'DH_BritishSniperOx_Bucks',Setting=ROLE_Limit,Value=2)

    // DH_BritishSquadMGOx_Bucks: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_BritishSquadMGOx_Bucks',Setting=ROLE_Limit,Value=3)
    RoleItems(50)=(Role=Class'DH_BritishSquadMGOx_Bucks',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')

    // DH_WSSFireteamLeader_Autumn: Corporal
    RoleItems(60)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(61)=(Role=Class'DH_WSSFireteamLeader_Autumn',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSSquadLeader: Sergeant
    RoleItems(70)=(Role=Class'DH_WSSSquadLeader',Slot=SLOT_Primary,Index=0,Item=None)
}
