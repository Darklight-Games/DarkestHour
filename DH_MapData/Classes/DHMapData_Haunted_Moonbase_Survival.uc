//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Moonbase_Survival.
//==============================================================================

class DHMapData_Haunted_Moonbase_Survival extends DHMapData;

defaultproperties
{
    AxisUnitName="Army of the dead"
    AlliesUnitName="Surivors"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    RoundDuration=15
    AlliesToAxisRatio=0.55
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=0
    Season=SEASON_Winter
    SetupPhaseDuration=120
    SpawningEnabledTime=5
    TeamAddSpawningEnabledTime(0)=115
    bScaleUpPhaseEndReinforcements=false
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=0)
    RoleSettings(0)=(Role=Class'DH_BritishSergeantRMCommando',Setting=ROLE_Limit,Value=4)
    RoleSettings(1)=(Role=Class'DH_BritishSergeantRMCommando',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleSettings(2)=(Role=Class'DH_SovietMadManHalloween',Setting=ROLE_Limit,Value=1)
    RoleItems(0)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')
    RoleItems(2)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(3)=(Role=Class'DH_BritishSergeantRMCommando',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(4)=(Role=Class'DH_BritishSergeantRMCommando',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(5)=(Role=Class'DH_BritishSergeantRMCommando',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(6)=(Role=Class'DH_BritishSergeantRMCommando',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(7)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(8)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(9)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Grenade,Index=0,Item=None)
    RoleItems(10)=(Role=Class'DH_ZLeader',Slot=SLOT_Secondary,Index=0,Item=None)
}
