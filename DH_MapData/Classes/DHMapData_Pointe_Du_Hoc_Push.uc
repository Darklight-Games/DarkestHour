//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Pointe_Du_Hoc_Push.
//==============================================================================

class DHMapData_Pointe_Du_Hoc_Push extends DHMapData;

defaultproperties
{
    // Date (high confidence): Pointe du Hoc; description dates 6 June.
    Year=1944
    Month=6
    AxisUnitName="1260. Heeres-Küstenregiment "
    AlliesUnitName="2nd Ranger Battalion"
    AxisUnitDescription="716. Infanterie-Division was formed May 1941 as part of the 15. Welle (wave). It was transferred to France in June 1941 where it served on occupation, security, coastal defense and air raid protection duties. Facing the brunt of the Allied invasion of Normandy on the 6 June 1944, the division was largely destroyed before Caen while defending Gold, Juno, Sword and Omaha beaches.The division suffered extensive losses in Normandy. Until 11 July, the division recorded 6 261 casualties."
    AlliesUnitDescription="The 2nd Ranger Battalion was first constituted on 11 March 1943, and activated on 1 April 1943 at Camp Forrest, Tennessee. In command would be Major James Earl Rudder. Along with the 5th Rangers Battalion, the 2nd Rangers participated in the D-Day assault on 6 june 1944, as well as the campaigns in Northern France, the Rhineland, Central Europe and Ardennes-Alsace. The 2nd Rangers Battalion earned a Presidential Unit Citation and French Croix de Guerre with Silver-Gilt Star for the assault of Pointe Du Hoc and on Omaha Beach. Out of 225+ Ranger's from Dog, Easy and Fox companies that attacked Pointe Du Hoc, 90 men were left standing and able to fight after the intense two day battle."
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=45
    AlliesToAxisRatio=0.51
    BaseMunitionPercentages(0)=100.0
    TempFahrenheit=50
    SetupPhaseDuration=120
    PhaseEndReinforcements=(AxisReinforcements=-1,AlliesReinforcements=-1)
    VehiclePools(0)=(VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,RespawnTime=30.0,MaxSpawns=255,MaxActive=5,bIgnoreMaxTeamVehicles=true)
    VehiclePools(1)=(Tag=sdkz,VehicleClass=Class'DH_Sdkfz251Transport_CamoOne',MaxSpawns=1,MaxActive=1)
}
