//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Rhine_River_Advance.
//==============================================================================

class DHMapData_Rhine_River_Advance extends DHMapData;

defaultproperties
{
    Size=SIZE_Large
    GameTypeClass=Class'DHGameType_Advance'
    // Date (low confidence): Rhine; but its units are 352nd ID vs 29th ID.
    Year=1945
    Month=3
    AxisUnitName="German 352.ID, supported by local Volkssturm militias"
    AlliesUnitName="29th Infantry Division supported by 747th Tank Battalion"
    AxisUnitDescription="352. Infanterie-Division fought the allied invasion from day one on Omaha beach. On Omaha Beach alone they lost close to 1200 man. The 352 was shattered during the fighting that followed during June and July and on 30 July it was withdrawn from the front and reformed in September into the 352 Volksgrenadier Division and fought in the Battle of the Bulge. After the failed offensive they fought on the defense until they once again was considered not strong enough to be an active division and its remains fled across the Rhine. It was then one a again reconstructed as a battlegroup together with other ad hoc formations to defend the Rhine crossings. The battlegroup was a mixture of battle hardened veterans from the western front that has fought since day one to young boys and old men from the Volkssturm."
    AlliesUnitDescription="The 29th landed on Omaha beach and fought its way inlands. The division fought fiercly in some of the bloodies battles in France. After 3 months of heavy fighting the battleharded but tirred solidiers got some rest before once again being thrown into the frontline to prepare for the next major offensive. This time attacking across the ruhr river, after ruhr came the Rhine. Germans had blown almost all river crossings across the river and the once that were left had to be hard fought for. Forward units of the 29th infantry found two unblwon bridges. Now the 29th have to throw everything they have into the battle to secure these vital crossings but they are unavare off this is infact what the Germans want. The Germans have blown as many bridges as they can and left a few that can be easly defended and turnede them into death traps for the advancing Americans. "
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=15
    RoundDuration=0
    AlliesToAxisRatio=0.52
    BaseMunitionPercentages(1)=80.0
    TempFahrenheit=48
    Season=SEASON_Spring
    Constructions(0)=(TeamIndex=0,ConstructionClass=Class'DHConstruction_PlatoonHQ_Germany',Limit=-1,MaxActive=7)
    Constructions(1)=(TeamIndex=0,ConstructionClass=Class'DH_Pak43ATGunConstruction',Limit=1,MaxActive=1)
    Constructions(2)=(TeamIndex=1,ConstructionClass=Class'DHConstruction_PlatoonHQ_USA',Limit=-1,MaxActive=10)
    Constructions(3)=(TeamIndex=1,ConstructionClass=Class'DH_M1MortarConstruction',Limit=4,MaxActive=2)
    RestrictedConstructions(0)=Class'DH_Pak36ATGunConstruction'
}
