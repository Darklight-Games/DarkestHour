//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Konigsplatz_Push.
//==============================================================================

class DHMapData_Konigsplatz_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    AlliedNation=NATION_USSR
    // Date (high confidence): RO Hist and Tac Guide: Königsplatz, Berlin, 30 April 1945.
    Year=1945
    Month=4
    AxisUnitName="Kampfgruppe 'Babick'"
    AlliesUnitName="756 Rifle Regiment of 150 Rifle Division"
    AxisUnitDescription="The last Axis troops, under SS-Obersturmführer Babick. The backbone of this little force was made up of Waffen SS volunteers from 2 of the SS armoured divisions that had retreated into the city. They were supported by a mix of Naval Infantry and clerks, holed up inside the Reichstag itself. ||Objectives:||Hold onto at least one of the Objectives to win. There a total of 5 landmarks to be held across the Königsplatz, including the final approach to the Reichstag. You have one Tiger in support, as well as Panzerfausts available."
    AlliesUnitDescription="A battalion of Komsomol members, under Captain Neustroyev. These men were volunteers, Communist party stalwarts, all vying for the opportunity to be in at the finish as the Hitlerite invaders were finally crushed.||Objectives||Take the sequence of 5 Objectives, starting with the Moltke Monument, then work your way across the Königsplatz to take the approach to the Reichstag itself. You have plentiful artillery to keep the Germans at bay, plus tank support from T-34s and heavy IS-2s. Be careful to protect your tanks from enemy infantry."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=20
    BaseMunitionPercentages(0)=50.0
}
