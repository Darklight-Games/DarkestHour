//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Endsieg_Advance.
//==============================================================================

class DHMapData_Endsieg_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    AlliedNation=NATION_USSR
    // Date (high confidence): Berlin; description dates April 1945.
    Year=1945
    Month=4
    AxisUnitName="Mixed defenders, consisting of SS, Hitler Youth, Wehrmacht and Volksturm, with limited panzers"
    AlliesUnitName="756 Rifle Regiment of the 150th Rifle Division, 3rd Shock Army"
    AxisUnitDescription="Eines der letzten heftigen Gefechte entwickelte sich um das Reichstagsgebäude, das von Wilhelm Mohnke mit SS-Männern bis zum 30. April gehalten wurde. Dann war auch dieser Kampf entschieden, als um 14:25 Uhr zwei Rotarmisten erstmals die sowjetische Flagge aus einem Fenster des deutschen Reichstags hissten. Um 22 Uhr desselben Tages wehte die rote Fahne auf der Kuppel des Gebäudes. Der sowjetische Soldat Michail Petrowitsch Minin (1922–2008) hat als erster Rotarmist die sowjetische Fahne auf den Reichstag gehisst. Das berühmte Photo von Jewgeni Ananjewitsch Chaldej entstand erst wenige Tage später. Über den Ruinen der Stadt wurde am 2. Mai 1945 um 6.55 Uhr früh (Moskauer Zeit) auf dem Brandenburger Tor neben der sowjetischen auch die weiß-rote polnische Flagge gehisst. Am 1. Mai kämpfte die Rote Armee noch gegen zahlreiche deutsche Widerstandsnester, und in den Morgenstunden des 2. Mai kapitulierte General Helmuth Weidling im Divisionsgefechtsstand General Tschuikows in einem Gebäude am Schulenburgring 2 in Berlin-Tempelhof. Bis 15 Uhr waren schließlich alle Kampfhandlungen eingestellt und die meisten der überlebenden rund 130.000 deutschen Soldaten gerieten in Kriegsgefangenschaft."
    AlliesUnitDescription="The Battle of Berlin, designated the Berlin Strategic Offensive Operation by the Soviet Union, was the final major offensive of the European Theatre of World War II. Starting on 16 April 1945, the Red Army breached the German front as a result of the Vistula–Oder Offensive and advanced westward as much as 40 kilometres a day through East Prussia, Lower Silesia, East Pomerania, and Upper Silesia, temporarily halting on a line 60 kilometres east of Berlin along the Oder River. When the offensive resumed, two Soviet fronts (army groups) attacked Berlin from the east and south, while a third overran German forces positioned north of Berlin. The Battle in Berlin lasted from 20 April 1945 until the morning of 2 May. The first defensive preparations at the outskirts of Berlin were made on 20 March, when the newly appointed commander of Army Group Vistula, General Gotthard Heinrici, correctly anticipated that the main Soviet thrust would be made over the Oder River. Before the main battle in Berlin commenced, the Soviets managed to encircle the city as a result of their success in the battles of the Seelow Heights and Halbe. During 20 April 1945, the 1st Belorussian Front led by Marshal Georgy Zhukov started shelling Berlin's city centre, while Marshal Ivan Konev's 1st Ukrainian Front had pushed in the north through the last formations of Army Group Centre. The German defences were mainly led by Helmuth Weidling and consisted of several depleted, badly equipped, and disorganised Wehrmacht and Waffen-SS divisions, as well as many Volkssturm and Hitler Youth members. Within the next few days, the Soviets rapidly advanced through the city and reached the city centre where close combat raged. Before the battle was over, German Führer Adolf Hitler and a number of his followers committed suicide. The city's defenders finally surrendered on 2 May. However, fighting continued to the north-west, west and south-west of the city until the end of the war in Europe on 8 May as German units fought westward so that they could surrender to the Western Allies rather than to the Soviets."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=0
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=40.0
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=55
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DH_Flak38GunConstruction',Limit=-1,MaxActive=2)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Flak88GunConstruction',Limit=3,MaxActive=1)
    Constructions(2)=(TeamIndex=0,ConstructionClass=Class'DH_Granatwerfer34MortarConstruction',Limit=4,MaxActive=2)
    Constructions(3)=(TeamIndex=0,ConstructionClass=Class'DH_LeIG18GunConstruction',Limit=2,MaxActive=1)
    Constructions(4)=(TeamIndex=0,ConstructionClass=Class'DH_Pak38ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(5)=(TeamIndex=0,ConstructionClass=Class'DH_Pak40ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(6)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Vehicles_Germany',Limit=-1,MaxActive=4)
    Constructions(7)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_Resupply_Players_Germany',Limit=-1,MaxActive=4)
    Constructions(8)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=2,MaxActive=1)
    Constructions(9)=(TeamIndex=0,ConstructionClass=Class'DH_Pak36ATGunConstruction',Limit=-1,MaxActive=2)
    Constructions(10)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=8)
    Constructions(11)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USSR',Limit=-1,MaxActive=10)
    Constructions(12)=(TeamIndex=1,ConstructionClass=Class'DH_Zis3GunLateConstruction',Limit=-1,MaxActive=6)
    Constructions(13)=(TeamIndex=1,ConstructionClass=Class'DH_BM36MortarConstruction',Limit=6,MaxActive=3)
    Constructions(14)=(TeamIndex=1,ConstructionClass=Class'DH_M1927GunConstruction',Limit=4,MaxActive=2)
    Constructions(15)=(TeamIndex=1,ConstructionClass=Class'DH_Zis2GunConstruction',Limit=-1,MaxActive=3)
    Constructions(16)=(TeamIndex=1,ConstructionClass=Class'DH_45mmM1942GunConstruction',Limit=-1,MaxActive=6)
}
