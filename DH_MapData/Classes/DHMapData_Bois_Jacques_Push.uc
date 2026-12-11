//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Bois_Jacques_Push.
//==============================================================================

class DHMapData_Bois_Jacques_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    // Date (high confidence): Level description: December 1944, Bastogne.
    Year=1944
    Month=12
    AxisUnitName="2nd Panzer Division"
    AlliesUnitName="101st, 506th Parachute Infantry Regiment, Easy Company"
    AxisUnitDescription="|From: HQ LVIII Armee-Korps||To:  Kdr. 2. Panzer-Division||Bastogne must be taken.|Otherwise it will remain an abscess on our lines of communication. We must clear out the whole of Bastogne and then march on.|You will assign a Regiment to break through the American positions in the Bois Jacques.|Be watchful in this difficult terrain; it is Heaven for the tank-killer team.|Protect your tanks as they advance, we have none to spare."
    AlliesUnitDescription="|From:HQ 101st US Airborne Division||To: CO 506th Parachute Infrantry Regt.||Your orders are to hold on to your positions in BOIS JACQUES.|Patton is heading our way and when he gets here we will start taking ground back!|Foy will be first on your list. But, we can't take Foy from Brussels.|Hang on to what you've got. I've got no tanks for you. You'll have to hold it with what you've got: Bazookas and TNT."
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=25
    TempFahrenheit=16
    Season=SEASON_Winter
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=0
    VehiclePools(0)=(VehicleClass=Class'DH_PantherGTank_ArdennesTwo',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_StuH42Destroyer_Snow',bIsInitiallyActive=true,RespawnTime=120.0,MaxSpawns=2,MaxActive=1)
}
