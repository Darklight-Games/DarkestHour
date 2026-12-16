//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Fragments of a shell bursting in the air. Glowing streaks fly out and down,
// and invisible fragments raise puffs of dust where they hit the ground below.
//==============================================================================

class DHArtilleryAirburstFragments extends Emitter;

defaultproperties
{
    AutoDestroy=true
    bNoDelete=false

    // Glowing fragment streaks.
    Begin Object Class=SparkEmitter Name=SparkEmitter0
        LineSegmentsRange=(Min=1.000000,Max=2.000000)
        TimeBeforeVisibleRange=(Min=0.000000,Max=0.100000)
        TimeBetweenSegmentsRange=(Min=0.020000,Max=0.050000)
        UseColorScale=True
        FadeOut=True
        RespawnDeadParticles=False
        AutomaticInitialSpawning=False
        Acceleration=(Z=-500.000000)
        ColorScale(0)=(Color=(B=128,G=255,R=255,A=255))
        ColorScale(1)=(RelativeTime=1.000000,Color=(R=128,A=255))
        MaxParticles=40
        InitialParticlesPerSecond=2000.000000
        Texture=Texture'Effects_Tex.fire_quad'
        LifetimeRange=(Min=0.200000,Max=0.500000)
        StartVelocityRange=(X=(Min=-1800.000000,Max=1800.000000),Y=(Min=-1800.000000,Max=1800.000000),Z=(Min=-2500.000000,Max=200.000000))
    End Object
    Emitters(0)=SparkEmitter'SparkEmitter0'

    // Invisible fragments, thrown mostly downwards, that spawn the dust puffs below where they hit.
    Begin Object Class=SpriteEmitter Name=SpriteEmitter0
        UseCollision=True
        UseMaxCollisions=True
        RespawnDeadParticles=False
        AutomaticInitialSpawning=False
        UniformSize=True
        Acceleration=(Z=-1000.000000)
        MaxCollisions=(Min=1.000000,Max=1.000000)
        SpawnFromOtherEmitter=2
        SpawnAmount=1
        MaxParticles=30
        InitialParticlesPerSecond=3000.000000
        StartSizeRange=(X=(Min=0.000000,Max=0.000000))
        LifetimeRange=(Min=1.200000,Max=1.200000)
        StartVelocityRange=(X=(Min=-1500.000000,Max=1500.000000),Y=(Min=-1500.000000,Max=1500.000000),Z=(Min=-2500.000000,Max=-500.000000))
    End Object
    Emitters(1)=SpriteEmitter'SpriteEmitter0'

    // Dust kicked up where a fragment hits.
    Begin Object Class=SpriteEmitter Name=SpriteEmitter1
        UseColorScale=True
        FadeOut=True
        RespawnDeadParticles=False
        SpinParticles=True
        UseSizeScale=True
        UseRegularSizeScale=False
        UniformSize=True
        AutomaticInitialSpawning=False
        Acceleration=(Z=20.000000)
        ColorScale(0)=(Color=(B=110,G=130,R=150,A=255))
        ColorScale(1)=(RelativeTime=1.000000,Color=(B=110,G=130,R=150,A=255))
        Opacity=0.600000
        FadeOutStartTime=0.500000
        MaxParticles=30
        SpinsPerSecondRange=(X=(Max=0.050000))
        StartSpinRange=(X=(Min=-1.000000,Max=1.000000))
        SizeScale(0)=(RelativeTime=1.000000,RelativeSize=15.000000)
        StartSizeRange=(X=(Min=2.000000,Max=4.000000))
        InitialParticlesPerSecond=0.000000
        DrawStyle=PTDS_AlphaBlend
        Texture=Texture'Effects_Tex.LSmoke1'
        LifetimeRange=(Min=1.500000,Max=2.500000)
    End Object
    Emitters(2)=SpriteEmitter'SpriteEmitter1'
}
