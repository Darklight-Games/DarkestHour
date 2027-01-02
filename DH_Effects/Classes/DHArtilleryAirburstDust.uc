//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Dust raised from the ground below a shell bursting in the air: a ring pushed
// out by the blast, and a low haze that lingers.
//==============================================================================

class DHArtilleryAirburstDust extends Emitter;

var Color SnowColor;

// Fades the dust by Strength (0 to 1), for a burst higher above the ground, and whitens it on snow.
simulated function SetStrength(float Strength, bool bIsSnow)
{
    local int i, j;

    Strength = FClamp(Strength, 0.0, 1.0);

    for (i = 0; i < Emitters.Length; ++i)
    {
        if (Emitters[i] == none)
        {
            continue;
        }

        Emitters[i].Opacity *= Strength;

        if (!bIsSnow)
        {
            continue;
        }

        for (j = 0; j < Emitters[i].ColorScale.Length; ++j)
        {
            Emitters[i].ColorScale[j].Color = SnowColor;
        }
    }
}

defaultproperties
{
    AutoDestroy=true
    bNoDelete=false

    SnowColor=(B=235,G=235,R=235,A=255)

    // A ring of dust pushed out along the ground by the blast.
    Begin Object Class=SpriteEmitter Name=SpriteEmitter0
        UseColorScale=True
        FadeOut=True
        RespawnDeadParticles=False
        SpinParticles=True
        UseSizeScale=True
        UseRegularSizeScale=False
        UniformSize=True
        AutomaticInitialSpawning=False
        Acceleration=(Z=10.000000)
        ColorScale(0)=(Color=(B=104,G=123,R=132,A=255))
        ColorScale(1)=(RelativeTime=1.000000,Color=(B=170,G=180,R=185,A=255))
        Opacity=0.700000
        FadeOutStartTime=1.500000
        MaxParticles=16
        StartLocationRange=(X=(Min=-150.000000,Max=150.000000),Y=(Min=-150.000000,Max=150.000000),Z=(Min=10.000000,Max=30.000000))
        SpinsPerSecondRange=(X=(Min=0.050000,Max=0.100000))
        StartSpinRange=(X=(Min=-0.500000,Max=0.500000))
        SizeScale(0)=(RelativeTime=1.000000,RelativeSize=6.000000)
        StartSizeRange=(X=(Min=30.000000,Max=45.000000))
        InitialParticlesPerSecond=200.000000
        DrawStyle=PTDS_AlphaBlend
        Texture=Texture'Effects_Tex.explosions.DSmoke_2'
        LifetimeRange=(Min=3.000000,Max=4.000000)
        StartVelocityRange=(X=(Min=-1200.000000,Max=1200.000000),Y=(Min=-1200.000000,Max=1200.000000),Z=(Min=0.000000,Max=40.000000))
        VelocityLossRange=(X=(Min=2.500000,Max=2.500000),Y=(Min=2.500000,Max=2.500000))
    End Object
    Emitters(0)=SpriteEmitter'SpriteEmitter0'

    // A low haze over the ground that the fragments struck.
    Begin Object Class=SpriteEmitter Name=SpriteEmitter1
        UseColorScale=True
        FadeOut=True
        FadeIn=True
        RespawnDeadParticles=False
        SpinParticles=True
        UseSizeScale=True
        UseRegularSizeScale=False
        UniformSize=True
        AutomaticInitialSpawning=False
        Acceleration=(X=15.000000,Y=15.000000)
        ColorScale(0)=(Color=(B=110,G=130,R=150,A=255))
        ColorScale(1)=(RelativeTime=1.000000,Color=(B=150,G=165,R=175,A=255))
        Opacity=0.450000
        FadeInEndTime=0.500000
        FadeOutStartTime=3.000000
        MaxParticles=8
        StartLocationRange=(X=(Min=-400.000000,Max=400.000000),Y=(Min=-400.000000,Max=400.000000),Z=(Min=20.000000,Max=60.000000))
        SpinsPerSecondRange=(X=(Max=0.030000))
        StartSpinRange=(X=(Min=-1.000000,Max=1.000000))
        SizeScale(0)=(RelativeSize=1.000000)
        SizeScale(1)=(RelativeTime=1.000000,RelativeSize=4.000000)
        StartSizeRange=(X=(Min=80.000000,Max=120.000000))
        InitialParticlesPerSecond=40.000000
        DrawStyle=PTDS_AlphaBlend
        Texture=Texture'Effects_Tex.LSmoke1'
        LifetimeRange=(Min=5.000000,Max=7.000000)
        StartVelocityRange=(X=(Min=-60.000000,Max=60.000000),Y=(Min=-60.000000,Max=60.000000),Z=(Min=15.000000,Max=40.000000))
    End Object
    Emitters(1)=SpriteEmitter'SpriteEmitter1'
}
