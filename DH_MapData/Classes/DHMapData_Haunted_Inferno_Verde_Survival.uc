//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Haunted_Inferno_Verde_Survival.
//==============================================================================

class DHMapData_Haunted_Inferno_Verde_Survival extends DHMapData;

defaultproperties
{
    AxisUnitName="Nazi Zombies"
    AlliesUnitName="SAS and Marine Raiders"
    AxisUnitDescription="Spooky Ghosts, Ghouls and Ghastly Nazi Zombies."
    AlliesUnitDescription="July 1945, following recent events, the Allies trackdown the source of evil that has been used by the Third Reich to South America. Your team has crash landed in the Amazon, losing most of its equipment in the process, and discovered an abandoned German research facility in a nearby manor house. Investigate it for clues and prepare to defend yourself against the unknown, for who knows what may lurk in the jungle."
    AxisReinforcementInterval=5
    AlliesReinforcementInterval=1
    RoundDuration=15
    AlliesToAxisRatio=0.55
    BaseMunitionPercentages(0)=20.0
    BaseMunitionPercentages(1)=50.0
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=85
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
