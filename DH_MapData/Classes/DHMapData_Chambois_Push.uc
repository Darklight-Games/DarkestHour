//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Chambois_Push.
//==============================================================================

class DHMapData_Chambois_Push extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    // Date (high confidence): 90th Division at Chambois: Falaise Gap.
    Year=1944
    Month=8
    AxisUnitName="Various Units of 5. Armee and 7. Armee"
    AlliesUnitName="359th Infantry Regiment, 90th Infantry Division"
    AxisReinforcementInterval=20
    AlliesReinforcementInterval=10
    RoundDuration=40
    MaxTeamVehicles(0)=1
    MaxTeamVehicles(1)=1
    VehiclePools(0)=(VehicleClass=Class'DH_ShermanTank_M4A375W',bIsInitiallyActive=true,RespawnTime=60.0,MaxSpawns=5,MaxActive=1,bIgnoreMaxTeamVehicles=true)
    RoleSettings(0)=(Role=Class'DH_FJMarksman',Setting=ROLE_Limit,Value=1)
    RoleSettings(1)=(Role=Class'DH_FJSquadLeader',Setting=ROLE_Limit33to44,Value=1)
    RoleSettings(2)=(Role=Class'DH_FJSquadLeader',Setting=ROLE_LimitOver44,Value=1)
    RoleSettings(3)=(Role=Class'DH_USPlatoonMG3rd',Setting=ROLE_Limit,Value=2)
    RoleSettings(4)=(Role=Class'DH_USSquadMG3rd',Setting=ROLE_Limit,Value=3)
    RoleSettings(5)=(Role=Class'DH_USTanker743rd',Setting=ROLE_Limit,Value=2)
    RoleItems(0)=(Role=Class'DH_FJAntiTank',Slot=SLOT_Primary,Index=1,Item=Class'DH_G43Weapon',Amount=6,Attachment=Class'ROG43AmmoPouch')
    RoleItems(1)=(Role=Class'DH_FJAntiTank',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(2)=(Role=Class'DH_FJAntiTank',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(3)=(Role=Class'DH_FJAssault',Slot=SLOT_Secondary,Index=0,Item=None)
    RoleItems(4)=(Role=Class'DH_FJGunner',Slot=SLOT_Grenade,Index=0,Item=Class'DH_StielGranateWeapon',Amount=2)
    RoleItems(5)=(Role=Class'DH_FJMarksman',Slot=SLOT_Primary,Index=0,Item=Class'DH_Kar98ScopedZF41Weapon',Attachment=Class'ROKar98AmmoPouch')
}
