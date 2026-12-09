//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Niscemi_Outskirts_Advance.
//==============================================================================

class DHMapData_Niscemi_Outskirts_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    GameTypeClass=Class'DHGameType_Advance'
    AxisNation=NATION_Italy
    // Date (high confidence): Sicily landings.
    Year=1943
    Month=7
    AxisUnitName="4ª Divisione di fanteria “Livorno”"
    AlliesUnitName="16th Infantry Regiment, 1st Infantry Division “Big Red One”"
    AxisUnitDescription="The town of Niscemi serves as a vital logistics hub for both Italian and German forces held further inland in the Gela sector, and acts as a jumping-off point for counterattacks against the American beachhead. Holding Niscemi and its surrounding highways is essential if the landings at Gela are to be reversed."
    AlliesUnitDescription="Following the successful landings at Gela, the Big Red One has been tasked with pushing inland to secure the town of Niscemi, which Axis forces are using as a staging area for counterattacks against the still vulnerable Allied beachhead."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=80.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=82
}
