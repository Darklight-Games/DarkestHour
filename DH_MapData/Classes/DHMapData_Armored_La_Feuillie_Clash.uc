//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_La_Feuillie_Clash.
//==============================================================================

class DHMapData_Armored_La_Feuillie_Clash extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Clash'
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=7
    AxisUnitDescription="Go on the offensive against the Americans to gain a forward staging area !  For an advanced spawn you need to capture and hold Le Vernay, La Gislarderie, Le Pont, La Gruerie and Le Grand Heugueville."
    AlliesUnitDescription="Push the Germans back to create a forward base !!  For an advanced spawn you need to capture and hold La Feuillie, La Gruerie, La Verderie, Le Petit Heugueville and Le Pont."
    AxisReinforcementInterval=15
    AlliesReinforcementInterval=10
    RoundDuration=50
    AlliesToAxisRatio=0.55
    bHardTeamRatio=true
}
