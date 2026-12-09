//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Armored_Gran_Advance.
//==============================================================================

class DHMapData_Armored_Gran_Advance extends DHMapData;

defaultproperties
{
    GameTypeClass=Class'DHGameType_Armored_Advance'
    // Date (medium confidence): Confirmed by lead leveler as the Gran bridgehead in Hungary; February 1945 (Operation Südwind) is assumed. Its units are wrong and need a map rework.
    Year=1945
    Month=2
    AxisUnitName="Kampfgruppe Tanz. Elements of the SS Panzer Brigade Nibelungen."
    AlliesUnitName="Task Force Noble.  Elements of Combat Command B, 16th Armored Division"
    AxisUnitDescription="Our Kampfgruppe has been pushed back from our positions in Germany. With the Russians at our rear, we must hold for long enough to allow as many troops to flee west. You have limited reserves of heavy armour available, use it well"
    AlliesUnitDescription="The end of the war is near. As the germans retreat into Czechoslovakia, our task is to puruse them east towards the Russians. Expect desperate defence from the Germans."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=60
    AlliesToAxisRatio=0.525
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=45.0
    BaseMunitionPercentages(1)=75.0
    DangerZoneNeutral=44
    TempFahrenheit=54
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=2,MaxActive=1)
}
