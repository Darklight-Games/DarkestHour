//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Bridge_Assault_Stalemate.
//==============================================================================

class DHMapData_Bridge_Assault_Stalemate extends DHMapData;

defaultproperties
{
    Size=SIZE_ExtraSmall
    GameTypeClass=Class'DHGameType_Stalemate'
    AxisUnitName="12th Waffen SS Division"
    AlliesUnitName="Royal British Commandos and 3rd US Infantry Division"
    AxisUnitDescription="Having being caught off guard and routed from this normaly sleepy town the Germans have regrouped and are now launching a counter attack.  They must clear out the Allied defenders before securing the bridge preventing any further Allied advances."
    AlliesUnitDescription="The British have captured a vital bridge in a small German town.  Tasked with holding the bridge untill amoured support can reach them.  The unit must prevent an axis counter attack from recapturing the bridge. A nearby American Squad has been reassigned to assist."
    AxisReinforcementInterval=2
    AlliesReinforcementInterval=2
    RoundDuration=15
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=68
}
