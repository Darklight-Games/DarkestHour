//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-La_Gleize_Push.
//==============================================================================

class DHMapData_La_Gleize_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (high confidence): Description dates 18 December 1944.
    Year=1944
    Month=12
    AxisUnitName="Kamfgruppe “Peiper” of 1.SS-Panzer-Division “LSSAH” & I./Fallschirmjäger-Regiment 9"
    AlliesUnitName="30th ID, 119th regiment, 3rd batallion, Major Mc Cown"
    AxisUnitDescription="December 18th, 1944.  After we succesfully took the nearby town of Stavelot this morning, we intended to cross the bridges at Trois ponts, but the Americans blew them up as we arrived.  Now we are forced to take La Gleize in order to continue our march toward the Meuse.  The enemy is reported to be low on equipment.  You're expected to take this village without delay.  Fürs Vaterland!  "
    AlliesUnitDescription="December 18th, 1944.  This afternoon our radio reported that the Germans took Stavelot and our forces were repulsed from Trois Ponts.  We expect them to head your way now.  We've setup a defence on the East side of the village.  Armor reinforcements are in route from Stoumont.  Be prepared to deal with enemy armor until then.  Hold the village at all costs!"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=20
    RoundDuration=35
    TempFahrenheit=26
    Season=SEASON_Winter
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=2
    VehiclePools(0)=(Tag=PIV,VehicleClass=Class'DH_PanzerIVJTank_SnowOne',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=6,MaxActive=2)
    VehiclePools(1)=(Tag=Panther,VehicleClass=Class'DH_PantherGTank_SnowTwo',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(2)=(Tag=KT,VehicleClass=Class'DH_Tiger2BTank_Ardennes',RespawnTime=25.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(3)=(Tag=Sherman75,VehicleClass=Class'DH_ShermanTank_M4A375W_Snow',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(4)=(Tag=Wolverine,VehicleClass=Class'DH_WolverineTank_Snow',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=2,MaxActive=1)
    VehiclePools(5)=(Tag=Sherman76,VehicleClass=Class'DH_ShermanTank_M4A376W_Snow',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(6)=(Tag=Sherman105,VehicleClass=Class'DH_ShermanTank_M4A3105_Snow',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=1,MaxActive=1)
    VehiclePools(7)=(Tag=M36Jackson,VehicleClass=Class'DH_JacksonTank_Snow',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=2,MaxActive=1)

    // DH_USPlatoonMGWinter: Machine-Gunner
    RoleSettings(0)=(Role=Class'DH_USPlatoonMGWinter',Setting=ROLE_Limit,Value=2)

    // DH_WSSAntiTank_Snow: Tank Hunter
    RoleItems(10)=(Role=Class'DH_WSSAntiTank_Snow',Slot=SLOT_Primary,Index=1,Item=Class'DH_MP40Weapon',Attachment=Class'ROMP40AmmoPouch')

    // DH_WSSAssault_Snow: Assault Trooper
    RoleSettings(20)=(Role=Class'DH_WSSAssault_Snow',Setting=ROLE_Limit,Value=2)

    // DH_WSSCombatEngineer_Snow: Combat Engineer
    RoleSettings(30)=(Role=Class'DH_WSSCombatEngineer_Snow',Setting=ROLE_Limit,Value=4)

    // DH_WSSRifleman_Snow: Rifleman
    RoleItems(40)=(Role=Class'DH_WSSRifleman_Snow',Slot=SLOT_Primary,Index=1,Item=None)
}
