//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_La_Monderie_Clash.
//==============================================================================

class DHMapData_Armored_La_Monderie_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    // Date (high confidence): Level description: September 1944, Patton's Third Army in Lorraine.
    Year=1944
    Month=9
    AxisUnitDescription="Elements of the newly formed Panzer Brigade 113 "
    AlliesUnitDescription="Elements of Combat Command A (CCA) of the 4th Armored Division"
    AlliesReinforcementInterval=20
    RoundDuration=55
    bHardTeamRatio=true
    AttritionRateCurve=(Points=((InVal=0.0,OutVal=0.0),(InVal=0.33,OutVal=40.0),(InVal=0.66,OutVal=80.0),(InVal=1.0,OutVal=200.0)))
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=70
}
