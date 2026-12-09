//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pointe_Du_Hoc_Push.
//==============================================================================

class DHMapData_Pointe_Du_Hoc_Push extends DHMapData;

defaultproperties
{
    // Date (high confidence): Pointe du Hoc; description dates 6 June.
    Year=1944
    Month=6
    AxisUnitName="1260. Heeres-Küstenregiment "
    AlliesUnitName="2nd Ranger Battalion"
    AxisUnitDescription="716. Infanterie-Division was formed May 1941 as part of the 15. Welle (wave). It was transferred to France in June 1941 where it served on occupation, security, coastal defense and air raid protection duties. Facing the brunt of the Allied invasion of Normandy on the 6 June 1944, the division was largely destroyed before Caen while defending Gold, Juno, Sword and Omaha beaches.The division suffered extensive losses in Normandy. Until 11 July, the division recorded 6 261 casualties."
    AlliesUnitDescription="The 2nd Ranger Battalion was first constituted on 11 March 1943, and activated on 1 April 1943 at Camp Forrest, Tennessee. In command would be Major James Earl Rudder. Along with the 5th Rangers Battalion, the 2nd Rangers participated in the D-Day assault on 6 june 1944, as well as the campaigns in Northern France, the Rhineland, Central Europe and Ardennes-Alsace. The 2nd Rangers Battalion earned a Presidential Unit Citation and French Croix de Guerre with Silver-Gilt Star for the assault of Pointe Du Hoc and on Omaha Beach. Out of 225+ Ranger's from Dog, Easy and Fox companies that attacked Pointe Du Hoc, 90 men were left standing and able to fight after the intense two day battle."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=45
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0
    TempFahrenheit=50
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=5,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=sdkz,VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',MaxSpawns=1,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_LimitOver44,Value=2)
    RoleSettings(1)=(Role=Class'DH_USEngineer2ndR',Setting=ROLE_Limit,Value=4)
    RoleSettings(2)=(Role=Class'DH_USEngineer2ndR',Setting=ROLE_LimitOver44,Value=4)
    RoleSettings(3)=(Role=Class'DH_USPlatoonMG2ndR',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_LimitOver44,Value=4)
    RoleSettings(6)=(Role=Class'DH_WHArtilleryOfficer',Setting=ROLE_Limit,Value=1)
    RoleSettings(7)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit,Value=3)
    RoleSettings(8)=(Role=Class'DH_WSSGunner',Setting=ROLE_LimitOver44,Value=3)
    RoleSettings(9)=(Role=Class'DH_WSSRifleman',Setting=ROLE_Limit,Value=8)
    RoleItems(0)=(Role=Class'DH_USEngineer2ndR',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(1)=(Role=Class'DH_USEngineer2ndR',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon',Amount=9)
    RoleItems(2)=(Role=Class'DH_USRadioOperator2ndR',Slot=SLOT_Primary,Index=2,Item=None,Amount=9)
    RoleItems(3)=(Role=Class'DH_USRadioOperator2ndR',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')
    RoleItems(4)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Primary,Index=2,Item=None,Amount=9)
    RoleItems(5)=(Role=Class'DH_USSquadMG2ndR',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')
    RoleItems(6)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(7)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(8)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=6,Attachment=Class'ROG43AmmoPouch')
    RoleItems(9)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(10)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Secondary,Index=0,Item=None,Amount=1)
    RoleItems(11)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Secondary,Index=1,Item=None,Amount=1)
    RoleGivenItems(0)=(Role=Class'DH_USEngineer2ndR',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(1)=(Role=Class'DH_USEngineer2ndR',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")
}
