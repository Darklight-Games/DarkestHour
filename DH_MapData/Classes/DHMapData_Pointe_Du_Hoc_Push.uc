//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pointe_Du_Hoc_Push.
//==============================================================================

class DHMapData_Pointe_Du_Hoc_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    // Date (high confidence): Pointe du Hoc; description dates 6 June.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="1260. Heeres-Küstenregiment "
    AlliesUnitName="2nd Ranger Battalion"
    AxisUnitDescription="716. Infanterie-Division was formed May 1941 as part of the 15. Welle (wave). It was transferred to France in June 1941 where it served on occupation, security, coastal defense and air raid protection duties. Facing the brunt of the Allied invasion of Normandy on the 6 June 1944, the division was largely destroyed before Caen while defending Gold, Juno, Sword and Omaha beaches.The division suffered extensive losses in Normandy. Until 11 July, the division recorded 6 261 casualties."
    AlliesUnitDescription="The 2nd Ranger Battalion was first constituted on 11 March 1943, and activated on 1 April 1943 at Camp Forrest, Tennessee. In command would be Major James Earl Rudder. Along with the 5th Rangers Battalion, the 2nd Rangers participated in the D-Day assault on 6 june 1944, as well as the campaigns in Northern France, the Rhineland, Central Europe and Ardennes-Alsace. The 2nd Rangers Battalion earned a Presidential Unit Citation and French Croix de Guerre with Silver-Gilt Star for the assault of Pointe Du Hoc and on Omaha Beach. Out of 225+ Ranger's from Dog, Easy and Fox companies that attacked Pointe Du Hoc, 90 men were left standing and able to fight after the intense two day battle."

    // --- Round ---
    RoundDuration=45
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0 // Axis.

    // --- Environment ---
    TempFahrenheit=50

    // --- Setup phase ---
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)

    // --- Vehicles ---
    // Axis vehicles
    VehiclePools(0)=(Tag=sdkz,VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',MaxSpawns=1,MaxActive=1)

    // Allies vehicles
    VehiclePools(1)=(VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=5,bIgnoreMaxTeamVehicles=true) // Respawn 30 seconds, unlimited spawns.

    // --- Roles ---
    // DH_USCorporal2ndR: Corporal
    RoleSettings(0)=(Role=Class'DH_USCorporal2ndR',Setting=ROLE_LimitOver44,Value=2)

    // DH_USEngineer2ndR: Combat Engineer
    RoleSettings(10)=(Role=Class'DH_USEngineer2ndR',Setting=ROLE_Limit,Value=4)
    RoleSettings(11)=(Role=Class'DH_USEngineer2ndR',Setting=ROLE_LimitOver44,Value=4)
    RoleItems(10)=(Role=Class'DH_USEngineer2ndR',Slot=SLOT_Primary,Index=0,Item=Class'DH_M1GarandWeapon',Attachment=Class'DH_M1GarandAmmoPouch')
    RoleItems(11)=(Role=Class'DH_USEngineer2ndR',Slot=SLOT_Primary,Index=2,Item=Class'DH_Winchester1897Weapon')
    RoleGivenItems(10)=(Role=Class'DH_USEngineer2ndR',Item="DH_Equipment.DHWireCuttersItem")
    RoleGivenItems(11)=(Role=Class'DH_USEngineer2ndR',Item="DH_Weapons.DH_SatchelCharge10lb10sWeapon")

    // DH_USPlatoonMG2ndR: Machine-Gunner
    RoleSettings(20)=(Role=Class'DH_USPlatoonMG2ndR',Setting=ROLE_Limit,Value=2)

    // DH_USRadioOperator2ndR: Radio Operator
    RoleItems(30)=(Role=Class'DH_USRadioOperator2ndR',Slot=SLOT_Grenade,Index=1,Item=Class'DH_USSmokeGrenadeWeapon')

    // DH_USSergeant2ndR: Sergeant
    RoleItems(40)=(Role=Class'DH_USSergeant2ndR',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_USSquadMG2ndR: Light Machine-Gunner
    RoleSettings(50)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_Limit,Value=3)
    RoleSettings(51)=(Role=Class'DH_USSquadMG2ndR',Setting=ROLE_LimitOver44,Value=4)
    RoleItems(50)=(Role=Class'DH_USSquadMG2ndR',Slot=SLOT_Primary,Index=1,Item=Class'DH_BARNoBipodWeapon',Attachment=Class'DH_M1CarbineAmmoPouch')

    // DH_WHArtilleryOfficer: Artillery Officer
    RoleSettings(60)=(Role=Class'DH_WHArtilleryOfficer',Setting=ROLE_Limit,Value=1)

    // DH_WSSAssault: Assault Trooper
    RoleItems(70)=(Role=Class'DH_WSSAssault',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_WSSFireteamLeader: Corporal
    RoleItems(80)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(81)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Primary,Index=2,Item=None)

    // DH_WSSGunner: Machine-Gunner
    RoleSettings(90)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit,Value=3)
    RoleSettings(91)=(Role=Class'DH_WSSGunner',Setting=ROLE_LimitOver44,Value=3)

    // DH_WSSRifleman: Rifleman
    RoleSettings(100)=(Role=Class'DH_WSSRifleman',Setting=ROLE_Limit,Value=8)
}
