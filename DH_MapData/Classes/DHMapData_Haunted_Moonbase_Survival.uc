//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Moonbase_Survival.
//==============================================================================

class DHMapData_Haunted_Moonbase_Survival extends DHMapData;

defaultproperties
{
    // --- Briefing ---
    AxisUnitName="Army of the dead"
    AlliesUnitName="Surivors"
    AxisUnitDescription="Axis"
    AlliesUnitDescription="Allies"

    // --- Round ---
    RoundDuration=15
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=15
    AlliesToAxisRatio=0.55
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=0
    Season=SEASON_Winter

    // --- Setup phase ---
    SetupPhaseDuration=120
    SpawningEnabledTime=5
    TeamAddSpawningEnabledTime(0)=115 // Axis.
    bScaleUpPhaseEndReinforcements=false
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=0)

    // --- Roles ---
    // DH_BritishRiflemanRMCommando: Rifleman
    RoleItems(0)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Secondary,Index=0,Item=Class'DH_BHPWeapon')
    RoleItems(2)=(Role=Class'DH_BritishRiflemanRMCommando',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_BritishSergeantRMCommando: Corporal
    RoleSettings(10)=(Role=Class'DH_BritishSergeantRMCommando',Setting=ROLE_Limit,Value=4)
    RoleSettings(11)=(Role=Class'DH_BritishSergeantRMCommando',Setting=ROLE_HandType,HandType=HAND_Gloved)
    RoleItems(10)=(Role=Class'DH_BritishSergeantRMCommando',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(11)=(Role=Class'DH_BritishSergeantRMCommando',Slot=SLOT_Primary,Index=1,Item=None)
    RoleItems(12)=(Role=Class'DH_BritishSergeantRMCommando',Slot=SLOT_Primary,Index=2,Item=None)
    RoleItems(13)=(Role=Class'DH_BritishSergeantRMCommando',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_SovietMadManHalloween: Mad Man
    RoleSettings(20)=(Role=Class'DH_SovietMadManHalloween',Setting=ROLE_Limit,Value=1)

    // DH_USrifleman3rd: Rifleman
    RoleItems(30)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(31)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Secondary,Index=0,Item=Class'DH_ColtM1911Weapon')
    RoleItems(32)=(Role=Class'DH_USrifleman3rd',Slot=SLOT_Grenade,Index=0,Item=None)

    // DH_ZLeader: Zombie Leader
    RoleItems(40)=(Role=Class'DH_ZLeader',Slot=SLOT_Secondary,Index=0,Item=None)
}
