//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Nyiregyhaza_Push.
//==============================================================================

class DHMapData_Nyiregyhaza_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    AlliedNation=NATION_USSR
    // Date (high confidence): Pliyev's cavalry-mechanised group at Nyíregyháza.
    Year=1944
    Month=10
    AxisUnitName="Panzer Corps Feldherrnhalle"
    AlliesUnitName="Cavalry Mechanized Group Pliyev"
    AxisUnitDescription="Our HQ which was built in the park is not complete.|We should get out of the park and protect the street near church."
    AlliesUnitDescription="We enter the town from the west side, and we have to capture the space at the church.|Next we should go through the tram line to enter the park"
    AxisReinforcementInterval=12
    AlliesReinforcementInterval=8
    RoundDuration=19
    AlliesToAxisRatio=0.6
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=70
    Season=SEASON_Autumn
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_T3485Tank',bIsInitiallyActive=true,MaxSpawns=3,MaxActive=1)
    RoleSettings(0)=(Role=Class'DH_RKKA_GreatcoatAssaultLate',Setting=ROLE_Limit,Value=6)
    RoleSettings(1)=(Role=Class'DH_RKKA_GreatcoatGunner',Setting=ROLE_Limit,Value=2)
    RoleSettings(2)=(Role=Class'DH_RKKA_TankCrewmanLate',Setting=ROLE_Limit,Value=2)
    RoleSettings(3)=(Role=Class'DH_WHAntiTank_Autumn',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_WHAssault_Autumn',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_RKKA_GreatcoatEngineerLate',Slot=SLOT_Primary,Index=1,Item=Class'DH_M44Weapon',Attachment=Class'ROMN9130AmmoPouch')
    RoleItems(1)=(Role=Class'DH_RKKA_GreatcoatFireteamLeader',Slot=SLOT_Primary,Index=1,Item=Class'DH_PPSH41_StickWeapon',Attachment=Class'ROPPS43AmmoPouch')
    RoleItems(2)=(Role=Class'DH_WHAntiTank_Autumn',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(3)=(Role=Class'DH_WHAssault_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_STG44Weapon',Attachment=Class'ROSTG44AmmoPouch')
    RoleItems(4)=(Role=Class'DH_WHFireteamLeader_Autumn',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Attachment=Class'ROG43AmmoPouch')
    RoleItems(5)=(Role=Class'DH_WHGunner_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_TT33Weapon')
    RoleItems(6)=(Role=Class'DH_WHSniper_Autumn',Slot=SLOT_Secondary,Index=2,Item=Class'DH_TT33Weapon')
    RoleGivenItems(0)=(Role=Class'DH_WHAntiTank_Autumn',Item="DH_Weapons.DH_PanzerfaustWeapon")
    RoleGivenItems(1)=(Role=Class'DH_WHAntiTank_Autumn',Item="DH_Weapons.DH_glweapon")
}
