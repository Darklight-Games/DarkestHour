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

    // DH_USCorporalAutumn: Corporal
    RoleItems(0)=(Role=Class'DH_USCorporalAutumn',Slot=SLOT_Primary,Index=0,Item=None)

    // DH_USEngineerAutumn: Combat Engineer
    RoleItems(10)=(Role=Class'DH_USEngineerAutumn',Slot=SLOT_Grenade,Index=1,Item=None)
    RolePawns(10)=(Role=Class'DH_USEngineerAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USRiflemanAutumn: Rifleman
    RolePawns(20)=(Role=Class'DH_USRiflemanAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USSergeantAutumn: Sergeant
    RolePawns(30)=(Role=Class'DH_USSergeantAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_USSquadMGAutumn: Light Machine-Gunner
    RolePawns(40)=(Role=Class'DH_USSquadMGAutumn',PawnClass=Class'DH_USWinterPawn',Weight=2.0)

    // DH_WSSAssault: Assault Trooper
    RoleSettings(50)=(Role=Class'DH_WSSAssault',Setting=ROLE_Limit,Value=2)

    // DH_WSSCombatEngineer: Combat Engineer
    RoleItems(60)=(Role=Class'DH_WSSCombatEngineer',Slot=SLOT_Grenade,Index=1,Item=None)

    // DH_WSSFireteamLeader: Corporal
    RoleItems(70)=(Role=Class'DH_WSSFireteamLeader',Slot=SLOT_Grenade,Index=1,Item=Class'DH_NebelGranate39Weapon')

    // DH_WSSGunner: Machine-Gunner
    RoleItems(80)=(Role=Class'DH_WSSGunner',Slot=SLOT_Primary,Index=0,Item=None)
}
