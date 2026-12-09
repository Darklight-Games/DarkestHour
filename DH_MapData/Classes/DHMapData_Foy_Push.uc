//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Foy_Push.
//==============================================================================

class DHMapData_Foy_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): 506th PIR takes Foy.
    Year=1945
    Month=1
    AxisUnitName="Pionier-Abteilung 26 from 26th Volksgrenadier Engineer Battalion and 244th Assault Gun Brigade"
    AlliesUnitName="Item Company, 3rd Battalion, 506th PIR, 101st Airborne"
    AxisUnitDescription="From: HQ Volksgrenadier Division 26||To: Pionier-Abteilung 26||You are tasked with the defense of Foy.||Be on your guard for attack by paratrooper infantry. Elements of American 101st Div. are confirmed in your area.||To support your defense, Sturmgeschutze III will be provided to you from the Division Reserve.||Use the ruined town as your fortifications. This Division expects the utmost from your unit; I know we will receive it."
    AlliesUnitDescription="From: HQ 506th Parachute Infantry Regiment||To: Item Company, 3nd Battalion||Commence offensive operations in FOY.||2nd BN, will attack the town of FOY from the West of the town.||3rd BN will assault from the South.||Recommend your men move aggressively using the ruins as cover. Vital you keep good communications and do not get seperated in the town.Work as a team, clear the houses and watch your flanks."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=35
    AlliesToAxisRatio=0.55
    TempFahrenheit=28
    VehiclePools(0)=(Tag=StugIIIG,VehicleClass=Class'DH_Stug3GDestroyer_Late_Snow',RespawnTime=60.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(1)=(Tag=Sdkfz105,VehicleClass=Class'DH_Sdkfz105TransportArmored_Snow',RespawnTime=120.0,MaxSpawns=2,MaxActive=1)
}
