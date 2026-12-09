//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Remagen_Clash.
//==============================================================================

class DHMapData_Remagen_Clash extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Remagen bridge.
    Year=1945
    Month=3
    AxisUnitName="Kampfgruppe Bratge"
    AlliesUnitName="27th Armored Infantry Battalion, 9th Armored Division"
    AxisUnitDescription=""
    AlliesUnitDescription=""
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=20
    DangerZoneBalance=1
    TempFahrenheit=0
    SetupPhaseDuration=70
    bResetRoundTimer=true
    PhaseEndReinforcements=(AxisReinforcements=10,AlliesReinforcements=10)
    MaxTeamVehicles(0)=0
    MaxTeamVehicles(1)=0
    RoleSettings(0)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(1)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(2)=(Role=Class'DH_WSSCombatEngineer',Slot=SLOT_Grenade,Index=1,Item=None)
    RoleItems(3)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')
    RoleItems(4)=(Role=Class'DH_WSSGunner',Slot=SLOT_Primary,Index=0,Item=None)
}
