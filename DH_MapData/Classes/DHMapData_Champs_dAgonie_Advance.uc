//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Champs_d'Agonie_Advance.
//==============================================================================

class DHMapData_Champs_dAgonie_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (medium confidence): CCB 3rd Armored vs Panzer Lehr around St Lô; description mentions the breakout.
    Year=1944
    Month=7
    AxisUnitName="130. Panzer-Lehr-Division"
    AlliesUnitName="Combat Command B, 3rd Armored Division"
    AxisUnitDescription="As the Americans began pressing inland from Normandy, the elite Panzer Lehr Division was transfered from action against the British and Canadians around Caen to the St. Lo sector around the Vire river. Initially intended to counter-attack and push the Americans back to Carentan, they found themselves unable to breakthrough and instead dug in at various points around St. Lo during the battle."
    AlliesUnitDescription="During the Normandy breakout and battle for St. Lo the 3rd Armored Division “Spearhead” fought numerous battles against German forces and would ultimately prove decisive in supporting the drive that would eventually lead to the capture of the town and subsequent Operation Cobra. "
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=75
}
