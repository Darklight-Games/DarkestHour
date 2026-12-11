//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-St-Clement_Push.
//==============================================================================

class DHMapData_St_Clement_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Medium
    // Date (confirmed confidence): Confirmed by lead leveler: near Isigny-sur-Mer.
    Year=1944
    Month=6
    AxisUnitDescription="352nd and 716th Heer Divisions"
    AlliesUnitDescription="29th Infantry Division and 747th Armor Division"
    AxisReinforcementInterval=25
    AlliesReinforcementInterval=20
    RoundDuration=28
    TempFahrenheit=79
    MaxTeamVehicles(0)=2
    MaxTeamVehicles(1)=4
    VehiclePools(0)=(VehicleClass=Class'DH_WolverineTank_Early',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(1)=(VehicleClass=Class'DH_ShermanTank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=8,MaxActive=1)
    VehiclePools(2)=(VehicleClass=Class'DH_StuartTank',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=6,MaxActive=1)
    VehiclePools(3)=(VehicleClass=Class'DH_GreyhoundArmoredCar',bIsInitiallyActive=true,RespawnTime=25.0,MaxSpawns=12,MaxActive=2)
    VehiclePools(4)=(VehicleClass=Class'DH_Sdkfz2342ArmoredCar_CamoOne',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1)
    VehiclePools(5)=(VehicleClass=Class'DH_PanzerIIILTank_Camo',bIsInitiallyActive=true,RespawnTime=45.0,MaxSpawns=6,MaxActive=2)
    VehiclePools(6)=(VehicleClass=Class'DH_PanzerIVGLateTank_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=4,MaxActive=1)
    VehiclePools(7)=(VehicleClass=Class'DH_Marder3MDestroyer_CamoOne',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=3,MaxActive=1)
    VehiclePools(8)=(VehicleClass=Class'DH_Sdkfz105TransportArmored_Camo',bIsInitiallyActive=true,RespawnTime=30.0,MaxSpawns=3,MaxActive=1)

    // DH_USAntiTank29th: Anti-Tank Soldier
    RoleSettings(0)=(Role=Class'DH_USAntiTank29th',Setting=ROLE_Limit,Value=2)

    // DH_USTanker743rd: Tank Crewman
    RoleSettings(10)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=5)

    // DH_WHAntiTank: Tank Hunter
    RoleSettings(20)=(Role=Class'DH_WHAntiTank',Setting=ROLE_Limit,Value=2)

    // DH_WHAssault: Assault Trooper
    RoleSettings(30)=(Role=Class'DH_WHAssault',Setting=ROLE_Limit,Value=2)

    // DH_WHGunner: Machine-Gunner
    RoleSettings(40)=(Role=Class'DH_WHGunner',Setting=ROLE_Limit,Value=3)

    // DH_WHMarksman: Marksman
    RoleSettings(50)=(Role=Class'DH_WHMarksman',Setting=ROLE_Limit,Value=1)
    RoleItems(50)=(Role=Class'DH_WHMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
}
