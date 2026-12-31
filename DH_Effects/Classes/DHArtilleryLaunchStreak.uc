//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// A rocket's launch on the horizon: a burst of smoke at the launcher, and a
// streak rising from it while the motor burns, which then hangs and spreads.
// The rocket speeds up as it climbs, and its smoke thins, so the streak is
// widest at its base. A placeholder until it has its own art.
//==============================================================================

class DHArtilleryLaunchStreak extends DHArtilleryLaunchEffect;

var float LaunchSpeed; // How fast the rocket climbs on average while its motor burns, in Unreal units a second, at its true size.
var float BurnSeconds; // How long its motor burns, leaving smoke.
// The rocket's speed at launch and at burnout, as fractions of LaunchSpeed, and the size and spread
// of the streak's smoke at burnout, as a fraction of its size at the base.
var float StartSpeedFraction;
var float EndSpeedFraction;
var float TopSizeFraction;
// How much further the motor's flare climbs after the smoke stops, in Unreal units at true size.
var float FlareLeadDistance;
var bool bHasSmokeStopped;
var float ViewScaleUsed;
var float LaunchTime;
var float FlightSpeed;
var Vector FlightDirectionNormal;
var RangeVector BaseSizeRange;
var RangeVector BaseVelocityRange;

simulated function PostBeginPlay()
{
    super.PostBeginPlay();

    SetTimer(BurnSeconds, false);
}

// Sends the streak up along the rocket's flight.
simulated function SetView(Vector FlightDirection, float ViewScale)
{
    super.SetView(FlightDirection, ViewScale);

    LaunchTime = Level.TimeSeconds;
    ViewScaleUsed = ViewScale;
    FlightSpeed = LaunchSpeed * ViewScale;
    FlightDirectionNormal = Normal(FlightDirection);
    BaseSizeRange = Emitters[0].StartSizeRange;
    BaseVelocityRange = Emitters[0].StartVelocityRange;
    SetPhysics(PHYS_Projectile);
    Velocity = FlightDirectionNormal * FlightSpeed * StartSpeedFraction;
}

// While the motor burns, the rocket speeds up and the smoke it leaves narrows.
simulated function Tick(float DeltaTime)
{
    local float Alpha;
    local RangeVector R;

    super.Tick(DeltaTime);

    if (Physics != PHYS_Projectile || BurnSeconds <= 0.0 || Emitters.Length == 0 || Emitters[0] == none)
    {
        return;
    }

    Alpha = FClamp((Level.TimeSeconds - LaunchTime) / BurnSeconds, 0.0, 1.0);
    Velocity = FlightDirectionNormal * FlightSpeed * Lerp(Alpha, StartSpeedFraction, EndSpeedFraction);
    R = BaseSizeRange;
    ScaleRangeVector(R, Lerp(Alpha, 1.0, TopSizeFraction));
    Emitters[0].StartSizeRange = R;
    R = BaseVelocityRange;
    ScaleRangeVector(R, Lerp(Alpha, 1.0, TopSizeFraction));
    Emitters[0].StartVelocityRange = R;
}

// The smoke stops, and the flare climbs a little further before the motor burns out. Then the streak
// stops, and its smoke hangs until it fades.
simulated function Timer()
{
    if (!bHasSmokeStopped && FlightSpeed > 0.0 && EndSpeedFraction > 0.0)
    {
        bHasSmokeStopped = true;

        if (Emitters.Length > 0 && Emitters[0] != none)
        {
            Emitters[0].ParticlesPerSecond = 0.0;
        }

        SetTimer(FMax(0.01, FlareLeadDistance * ViewScaleUsed / (FlightSpeed * EndSpeedFraction)), false);
        return;
    }

    Velocity = vect(0.0, 0.0, 0.0);
    SetPhysics(PHYS_None);
    Kill();
}

defaultproperties
{
    Begin Object Class=SpriteEmitter Name=SpriteEmitter0
        FadeOut=true
        SpinParticles=true
        UseSizeScale=true
        UseRegularSizeScale=false
        UniformSize=true
        AutomaticInitialSpawning=false
        UseColorScale=true
        ColorScale(0)=(Color=(B=235,G=235,R=235,A=255))
        ColorScale(1)=(RelativeTime=1.0,Color=(B=190,G=190,R=190,A=255))
        Opacity=0.6
        FadeOutStartTime=4.0
        MaxParticles=200
        SpinsPerSecondRange=(X=(Min=-0.05,Max=0.05))
        SizeScale(0)=(RelativeSize=1.0)
        SizeScale(1)=(RelativeTime=1.0,RelativeSize=3.0)
        StartSizeRange=(X=(Min=400.0,Max=550.0))
        ParticlesPerSecond=160.0
        InitialParticlesPerSecond=160.0
        LifetimeRange=(Min=8.0,Max=12.0)
        StartVelocityRange=(X=(Min=-50.0,Max=50.0),Y=(Min=-50.0,Max=50.0),Z=(Min=-20.0,Max=50.0))
        Acceleration=(X=20.0,Z=10.0)
        DrawStyle=PTDS_AlphaBlend
        Texture=Texture'Effects_Tex.explosions.DSmoke_2'
    End Object
    Emitters(0)=SpriteEmitter'SpriteEmitter0'

    Begin Object Class=SpriteEmitter Name=SpriteEmitter1
        FadeOut=true
        UniformSize=true
        AutomaticInitialSpawning=false
        UseColorScale=true
        ColorScale(0)=(Color=(B=150,G=220,R=255,A=255))
        ColorScale(1)=(RelativeTime=1.0,Color=(B=40,G=120,R=255,A=255))
        MaxParticles=10
        StartSizeRange=(X=(Min=300.0,Max=500.0))
        ParticlesPerSecond=60.0
        InitialParticlesPerSecond=60.0
        LifetimeRange=(Min=0.05,Max=0.1)
        DrawStyle=PTDS_Brighten
        Texture=Texture'SpecialEffects.SoftFlare'
    End Object
    Emitters(1)=SpriteEmitter'SpriteEmitter1'

    Begin Object Class=SpriteEmitter Name=SpriteEmitter2
        FadeOut=true
        SpinParticles=true
        UseSizeScale=true
        UseRegularSizeScale=false
        UniformSize=true
        RespawnDeadParticles=false
        AutomaticInitialSpawning=false
        UseColorScale=true
        ColorScale(0)=(Color=(B=215,G=220,R=225,A=255))
        ColorScale(1)=(RelativeTime=1.0,Color=(B=175,G=180,R=185,A=255))
        Opacity=0.55
        FadeOutStartTime=5.0
        MaxParticles=8
        InitialParticlesPerSecond=200.0
        SpinsPerSecondRange=(X=(Min=-0.03,Max=0.03))
        SizeScale(0)=(RelativeSize=1.0)
        SizeScale(1)=(RelativeTime=1.0,RelativeSize=4.0)
        StartSizeRange=(X=(Min=700.0,Max=1100.0))
        StartLocationRange=(X=(Min=-300.0,Max=300.0),Y=(Min=-300.0,Max=300.0))
        LifetimeRange=(Min=10.0,Max=14.0)
        StartVelocityRange=(X=(Min=-150.0,Max=150.0),Y=(Min=-150.0,Max=150.0),Z=(Min=0.0,Max=40.0))
        VelocityLossRange=(X=(Min=0.3,Max=0.3),Y=(Min=0.3,Max=0.3),Z=(Min=0.3,Max=0.3))
        Acceleration=(X=20.0,Z=10.0)
        DrawStyle=PTDS_AlphaBlend
        Texture=Texture'Effects_Tex.explosions.DSmoke_2'
    End Object
    Emitters(2)=SpriteEmitter'SpriteEmitter2'

    LaunchSpeed=26000.0
    BurnSeconds=0.8
    StartSpeedFraction=0.3
    EndSpeedFraction=1.5
    TopSizeFraction=0.35
    FlareLeadDistance=1810.0 // 30 m
    LifeSpan=14.0
}
