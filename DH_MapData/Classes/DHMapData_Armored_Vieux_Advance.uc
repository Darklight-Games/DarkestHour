//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Vieux_Advance.
//==============================================================================

class DHMapData_Armored_Vieux_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Level description: 43rd Wessex holds Maltot against 10th SS (Operation Jupiter).
    Year=1944
    Month=7
    AxisUnitName="10 SS Panzer Division “Frundsberg”"
    AlliesUnitName="43rd Wessex Division"
    AxisUnitDescription="Hostilities on Hill 112 have ceased. It seems the British have changed position and are moving through Maltot and Vieux  en route to St Andre to meet up with other British forces.||Most of our division has been sent to meet up with the other Panzer division to stop British at St Andre, so we have to destroy the British forces we find here with what we have left.||Your oders are to secure the river crossings, then move in the direction of Caen to clear the British from this area.||We have limited heavy tank support so use them wisely."
    AlliesUnitDescription="After we failed to secure Hill 112, HQ has orded us to move east and meet up with the Canadian Black Watch divisions.||Most of the 10 SS Panzer Division have already left to intercept them, so resistance will not be at full force, but with our losses, they will still be formidable.||They have heavier equipment than we do, so use what firepower you have available to hold the line"
    AxisReinforcementInterval=8
    AlliesReinforcementInterval=8
    RoundDuration=0
    AlliesToAxisRatio=0.45
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=73
}
