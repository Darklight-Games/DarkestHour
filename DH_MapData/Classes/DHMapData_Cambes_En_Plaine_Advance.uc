//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Cambes-En-Plaine_Advance.
//==============================================================================

class DHMapData_Cambes_En_Plaine_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_Britain
    // Date (high confidence): Royal Ulster Rifles at Cambes.
    Year=1944
    Month=6
    AxisUnitName="25th SS-Panzergrenadier Regiment of 12th SS, Panzers of 21st Panzer Division"
    AlliesUnitName="2nd Royal Ulster Rifles, 1st East Riding Yeomanry's 'C' Squadron"
    AxisUnitDescription="This morning, orders arrived from SS Major General Fritz Witt, commander of the 12th SS Panzer Division, to brace for an armored thrust on our positions around Cambes and Galmanche by British Forces as part of a larger drive on Caen."
    AlliesUnitDescription="You have a strong force under your command since losses on the invasion beaches were light and were quickly replaced, consisting of infantry from the 2nd Battalion, Royal Ulster Rifles, supported by a number of Shermans from the 1st East Riding Yeomanry. Our most important task is to withstand and repel the expected enemy armored counterattack by the 12th SS Panzer Division, stationed around Caen, and push on forward as quickly as possible to secure the beachhead."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=0
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=100.0
    TempFahrenheit=75
}
