//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

class DH_StielGranateProjectile extends DHGrenadeProjectile;

defaultproperties
{
    MyDamageType=Class'DH_StielGranateDamType'
    StaticMesh=StaticMesh'WeaponPickupSM.Stielhandgranate_throw'
    ExplosionSound(0)=SoundGroup'Inf_Weapons.stielhandgranate24_explode01'
    ExplosionSound(1)=SoundGroup'Inf_Weapons.stielhandgranate24_explode02'
    ExplosionSound(2)=SoundGroup'Inf_Weapons.stielhandgranate24_explode03'
    Damage=180.0
    DamageRadius=639.0
    SpinType=ST_Tumble

    AmbientSound=Sound'DH_WeaponSounds.stieldhandgranate.stieldhandgranate_fuze_burn'
    SoundVolume=255
    SoundRadius=25.0
}
