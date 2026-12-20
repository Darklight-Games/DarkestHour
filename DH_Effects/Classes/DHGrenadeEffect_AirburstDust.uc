//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================

// A small ring of dust kicked up from the ground beneath an airburst.
// Based on the horizontal smoke of DHGrenadeEffect_Generic, but smaller & fainter, as the blast is further from the ground.
class DHGrenadeEffect_AirburstDust extends Emitter;

defaultproperties
{
    Begin Object Class=SpriteEmitter Name=SpriteEmitter0
        UseColorScale=True
        FadeOut=True
        RespawnDeadParticles=False
        AlphaTest=False
        SpinParticles=True
        UseSizeScale=True
        UseRegularSizeScale=False
        UniformSize=True
        AutomaticInitialSpawning=False
        Acceleration=(X=-50.000000,Z=-5.000000)
        DampingFactorRange=(X=(Min=100.000000,Max=100.000000),Y=(Min=100.000000,Max=100.000000),Z=(Min=100.000000,Max=100.000000))
        MaxCollisions=(Min=1.000000,Max=1.000000)
        ColorScale(0)=(Color=(B=60,G=60,R=60,A=255))
        ColorScale(1)=(RelativeTime=1.000000,Color=(B=160,G=160,R=160,A=255))
        Opacity=0.500000
        FadeOutStartTime=1.000000
        MaxParticles=8
        StartLocationOffset=(X=10.000000,Y=10.000000,Z=-0.300000)
        StartLocationRange=(Z=(Max=10.000000))
        SpinsPerSecondRange=(X=(Min=0.050000,Max=0.100000))
        StartSpinRange=(X=(Min=-1.000000,Max=1.000000))
        SizeScale(0)=(RelativeTime=1.000000,RelativeSize=2.500000)
        StartSizeRange=(X=(Min=25.000000,Max=40.000000),Y=(Min=25.000000,Max=40.000000),Z=(Min=25.000000,Max=40.000000))
        InitialParticlesPerSecond=100.000000
        DrawStyle=PTDS_AlphaBlend
        Texture=Texture'DH_FX_Tex.grenadesmoke'
        MinSquaredVelocity=150.000000
        LifetimeRange=(Min=1.500000,Max=2.200000)
        StartVelocityRange=(X=(Min=-1000.000000,Max=1000.000000),Y=(Min=-1000.000000,Max=1000.000000),Z=(Max=15.000000))
        StartVelocityRadialRange=(Min=50.000000,Max=50.000000)
        VelocityLossRange=(X=(Min=5.700000,Max=5.700000),Y=(Min=5.700000,Max=5.700000),Z=(Min=5.700000,Max=5.700000))
        AddVelocityMultiplierRange=(Z=(Min=-50.000000,Max=-50.000000))
        GetVelocityDirectionFrom=PTVD_StartPositionAndOwner
    End Object
    Emitters(0)=SpriteEmitter'SpriteEmitter0'

    AutoDestroy=True
    bNoDelete=False
}
