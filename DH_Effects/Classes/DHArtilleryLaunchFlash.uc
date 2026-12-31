//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A gun's muzzle flash on the horizon: a bright core and the glow it throws on
// the haze around it. A placeholder until it has its own art.
//==============================================================================

class DHArtilleryLaunchFlash extends DHArtilleryLaunchEffect;

defaultproperties
{
    Begin Object Class=SpriteEmitter Name=SpriteEmitter0
        FadeOut=true
        RespawnDeadParticles=false
        AutomaticInitialSpawning=false
        UniformSize=true
        UseColorScale=true
        ColorScale(0)=(Color=(B=200,G=235,R=255,A=255))
        ColorScale(1)=(RelativeTime=1.0,Color=(B=60,G=150,R=255,A=255))
        MaxParticles=1
        InitialParticlesPerSecond=1000.0
        StartSizeRange=(X=(Min=1000.0,Max=1400.0))
        LifetimeRange=(Min=0.12,Max=0.2)
        DrawStyle=PTDS_Brighten
        Texture=Texture'Effects_Tex.BulletHits.glowfinal'
    End Object
    Emitters(0)=SpriteEmitter'SpriteEmitter0'

    Begin Object Class=SpriteEmitter Name=SpriteEmitter1
        FadeOut=true
        RespawnDeadParticles=false
        AutomaticInitialSpawning=false
        UniformSize=true
        UseColorScale=true
        ColorScale(0)=(Color=(B=90,G=170,R=255,A=255))
        ColorScale(1)=(RelativeTime=1.0,Color=(B=20,G=80,R=180,A=255))
        Opacity=0.5
        MaxParticles=1
        InitialParticlesPerSecond=1000.0
        StartSizeRange=(X=(Min=5000.0,Max=7000.0))
        LifetimeRange=(Min=0.25,Max=0.35)
        DrawStyle=PTDS_Brighten
        Texture=Texture'SpecialEffects.SoftFlare'
    End Object
    Emitters(1)=SpriteEmitter'SpriteEmitter1'

    LifeSpan=1.0
}
