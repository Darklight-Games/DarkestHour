//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-OmahaBeach_Push.
//==============================================================================

class DHMapData_OmahaBeach_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): Omaha Beach; description dates 6 June.
    Year=1944
    Month=6
    AxisUnitName="352nd infantry Division supported by 439th Ost-Battalion"
    AlliesUnitName="29th Infantry Division supported by nine companies of U.S. Army Rangers redirected from Pointe du Hoc"
    AxisUnitDescription="The 352nd was formed in November 1943 in France, commanded by Generalleutnant Dietrich Kraiss. The 352nd began its coastal duty by improving the beach obstacles, emplacing mined stakes and timber structures. Major Werner Pluskat was in the 352nd Artillery (Artillerie Abteilung) and fired his guns on Omaha Beach until he ran out of ammunition."
    AlliesUnitDescription="The 29th Division was reactivated on 3 February 1941,It Teamed with the U.S. 1st Infantry Division, the 116th Infantry Regiment of the 29th Division was in the first assault wave to hit the beaches at Normandy on D-Day, 6 June 1944."
    AxisReinforcementInterval=50
    AlliesReinforcementInterval=8
    RoundDuration=15
    AlliesToAxisRatio=0.52
    bHardTeamRatio=true
    bIsDangerZoneInitiallyEnabled=false
    TempFahrenheit=72
    VehiclePools(0)=(Tag=HigginsBoat,VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4)
}
