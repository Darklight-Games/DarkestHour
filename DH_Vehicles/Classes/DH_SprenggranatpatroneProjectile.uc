//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

// German 2.6cm 'Sprenggranatpatrone mit Zeitzuender (Lp)' timed-fuze HE round, fired from the Nahverteidigungswaffe as an airburst against nearby infantry.
// Filler is 56.7g of a 54/46 RDX/TNT mix, around 91g TNT equivalent.
// This is larger than the filler of the standard 2.6cm Sprenggranatpatrone 326, as this is the special timed fuze variant for use from vehicles.
// The round bursts about 1 second after firing, about 7m from the launcher.
class DH_SprenggranatpatroneProjectile extends DHGrenadeProjectile;

var float RealisticGravity; // gravity (in UU/s^2) this projectile falls with, ignoring the map's gravity (712.5 matches thrown grenades)
var class<Emitter> FireEmitterClass; // launch effect spawned at the launcher

// Modified to spawn a launch effect at the launcher, like the smoke rounds fired from it.
// We use the launcher's own fire location, as the vehicle's location can differ between server & net client.
simulated function PostNetBeginPlay()
{
    local DHVehicleCannonPawn CannonPawn;

    super.PostNetBeginPlay();

    CannonPawn = DHVehicleCannonPawn(Instigator);

    if (Level.NetMode == NM_DedicatedServer
        || FireEmitterClass == none
        || CannonPawn == none
        || CannonPawn.Cannon == none
        || CannonPawn.Cannon.SmokeLauncherClass == none)
    {
        return;
    }

    Spawn(FireEmitterClass,,, CannonPawn.Cannon.GetSmokeLauncherFireLocation(), Rotation);
}

// Modified to make the projectile fall with real world gravity, instead of the lighter gravity of thrown grenades, so that it bursts at the correct distance.
simulated function PostBeginPlay()
{
    super.PostBeginPlay();

    // Falling physics applies Acceleration on top of the physics volume's gravity.
    // For a bouncing actor (as grenades are) it only applies half of the combined acceleration, so we double what we need.
    Acceleration = vect(0.0, 0.0, 0.0);
    Acceleration.Z = -2.0 * RealisticGravity;

    if (PhysicsVolume != none)
    {
        Acceleration -= PhysicsVolume.Gravity;
    }
}

// Modified to ignore any collision with the launcher's own vehicle.
simulated function ProcessTouch(Actor Other, Vector HitLocation)
{
    if (Other == none || IsOwnVehicle(Other) || IsOwnVehicle(Other.Base))
    {
        return;
    }

    super.ProcessTouch(Other, HitLocation);
}

// Modified to ignore any collision with the launcher's own vehicle.
// As in DHSmokeLauncherProjectile, the projectile is moved on by 1 UU, otherwise it would get stuck on the vehicle.
simulated function HitWall(Vector HitNormal, Actor Wall)
{
    if (IsOwnVehicle(Wall))
    {
        SetLocation(Location + Normal(Velocity));

        return;
    }

    super.HitWall(HitNormal, Wall);
}

// Returns whether the actor is the vehicle this projectile was launched from.
simulated function bool IsOwnVehicle(Actor Other)
{
    return Other != none && Instigator != none && Other == Instigator.GetVehicleBase();
}

defaultproperties
{
    // Damage is interpolated between the SRCM Mod. 35 (43g, 120 damage) & M34 (100g TNT, 160 damage).
    // The radius is that of the F1, as the airburst distributes fragments better than a blast grenade like the Stielhandgranate.
    Damage=155.0
    DamageRadius=700.0
    MyDamageType=Class'DH_SprenggranatpatroneDamType'

    // Fired at 51 degrees with real world gravity (9.81 m/s^2), this bursts after 1.3 seconds at 6.8m from the launcher & about level with it.
    // The fuze is longer than the nominal 1 second, so it doesn't burst too high above the ground at that distance.
    Speed=500.0
    RealisticGravity=592.0
    FuzeType=FT_Timed
    FuzeLengthRange=(Min=1.3,Max=1.3)

    ExplodeMidAirEffectClass=Class'DHGrenadeEffect_LauncherAirburst'
    FireEmitterClass=Class'DHMortarFireEffect'

    StaticMesh=StaticMesh'WeaponPickupSM.shells.85mm_shell' // stand-in, as the projectile is barely visible
    DrawScale3D=(X=0.254,Y=0.192,Z=0.192) // scales the shell to the size of the real projectile (1 inch wide & 5 inches long)
    bOrientToVelocity=true // flies nose first, instead of with the random spin given to thrown grenades
    ExplosionSound(0)=SoundGroup'Inf_Weapons.f1_explode01'
    ExplosionSound(1)=SoundGroup'Inf_Weapons.f1_explode02'
    ExplosionSound(2)=SoundGroup'Inf_Weapons.f1_explode03'
}
