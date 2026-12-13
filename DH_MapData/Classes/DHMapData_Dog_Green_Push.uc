//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Dog_Green_Push.
//==============================================================================

class DHMapData_Dog_Green_Push extends DHMapData;

defaultproperties
{
    // --- Map ---
    Size=SIZE_Medium
    // Date (high confidence): Omaha Beach; description dates 6 June.
    Year=1944
    Month=6

    // --- Briefing ---
    AxisUnitName="352. Infanterie-Division"
    AlliesUnitName="1st Brigade, 29th Infantry Division "
    AxisUnitDescription="The 352nd was formed in November 1943 in France, commanded by Generalleutnant Dietrich Kraiss. The 352nd began its coastal duty by improving the beach obstacles, emplacing mined stakes and timber structures. Major Werner Pluskat was in the 352nd Artillery (Artillerie Abteilung) and fired his guns on Omaha Beach until he ran out of ammunition."
    AlliesUnitDescription="The 29th Division was reactivated on 3 February 1941, It teamed with the U.S. 1st Infantry Division, the 116th Infantry Regiment of the 29th Division was in the first assault wave to hit the beaches at Normandy on D-Day, 6 June 1944."

    // --- Round ---
    RoundDuration=25
    NumObjectiveWin=6
    AxisReinforcementInterval=25
    AlliesReinforcementInterval=7
    AlliesToAxisRatio=0.54
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0 // Axis.

    // --- Environment ---
    TempFahrenheit=0

    // --- Vehicles ---
    // Allies vehicles
    VehiclePools(0)=(Tag=HigginsBoat,VehicleClass=Class'DH_HigginsBoat',bIsInitiallyActive=true,bIsSpawnVehicle=true,MaxSpawns=255,MaxActive=4) // Unlimited spawns.

    // --- Roles ---
    // DH_WHAssault: Assault Trooper
    RoleSettings(0)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHMarksman: Marksman
    RoleSettings(10)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(10)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
}
