//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Bridge_Assault_Stalemate.
//==============================================================================

class DHMapData_Bridge_Assault_Stalemate extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_ExtraSmall
    GameTypeClass=Class'DHGameType_Stalemate'

    // --- Briefing ---
    AxisUnitName="12th Waffen SS Division"
    AlliesUnitName="Royal British Commandos and 3rd US Infantry Division"
    AxisUnitDescription="Having being caught off guard and routed from this normaly sleepy town the Germans have regrouped and are now launching a counter attack.  They must clear out the Allied defenders before securing the bridge preventing any further Allied advances."
    AlliesUnitDescription="The British have captured a vital bridge in a small German town.  Tasked with holding the bridge untill amoured support can reach them.  The unit must prevent an axis counter attack from recapturing the bridge. A nearby American Squad has been reassigned to assist."

    // --- Round ---
    RoundDuration=15
    NumObjectiveWin=7
    AxisReinforcementInterval=2
    AlliesReinforcementInterval=2
    bIsDangerZoneInitiallyEnabled=false

    // --- Environment ---
    TempFahrenheit=68

    // --- Roles ---
    // DH_USSquadMG2ndR: Light Machine-Gunner
    RoleItems(0)=(Role=Class'DH_USSquadMG2ndR',Slot=SLOT_Grenade,Index=0,Item=Class'DH_M1GrenadeWeapon')

    // DH_WSSGunner: Machine-Gunner
    RoleSettings(10)=(Role=Class'DH_WSSGunner',Setting=ROLE_Limit,Value=1)
    RoleItems(10)=(Role=Class'DH_WSSGunner',Slot=SLOT_Primary,Index=0,Item=None)
    RoleItems(11)=(Role=Class'DH_WSSGunner',Slot=SLOT_Secondary,Index=2,Item=Class'DH_C96Weapon',Attachment=Class'DH_C96AmmoPouch')

    // DH_WSSSniper: Sniper
    RoleItems(20)=(Role=Class'DH_WSSSniper',Slot=SLOT_Primary,Index=1,Item=None)
}
