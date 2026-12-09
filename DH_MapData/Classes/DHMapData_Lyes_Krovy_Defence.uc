//==============================================================================
// Darkest Hour: Europe '44-'45
// Copyright (c) Darklight Games.  All rights reserved.
//==============================================================================
// Settings for DH-Lyes_Krovy_Defence.
//==============================================================================

class DHMapData_Lyes_Krovy_Defence extends DHMapData;

defaultproperties
{
    Size=SIZE_Small
    GameTypeClass=Class'DHGameType_Defence'
    AlliedNation=NATION_USSR
    // Date (confirmed confidence): Confirmed by lead leveler.
    Year=1944
    Month=7
    AxisUnitName="209 SicherungsAbteilung"
    AlliesUnitName="Divisional Scout Company, 24 Rifle Division"
    AxisUnitDescription="209 SicherungsAbteilung was a rear-area security unit, comfortably dug deep into a Soviet hillside, with the mission to protect the Rollbahn in front of the position and to maintain communications along the road. However, they must suddenly become front-line fighters, as the Soviet offensive roars straight at them.||Objectives:||There are 5 Objectives to hold through the trench system. The Soviets will start by hitting the left flank or the centre of the position. If you can move quickly enough you stand a chance of keeping the Soviets completely out of the trenches. Once they break in, it will become bitter close-quarters fighting. Keep an eye on the final Objectives and be prepared to move fast to protect them."
    AlliesUnitDescription="24 Rifle Division was a heavily-decorated Soviet unit. The Scout Company are used to moving quickly and, when necessary, taking enemy positions by surprise and storming them. They are primarily equipped with automatic weapons and can therefore bring considerable fire-power to bear.||Objectives:||There are a total of 4 Objectives to be taken. You will need to start by hitting the right flank or centre of the position in order to break into the trenches. Once in the trenches, expect bitter fighting. Once Objectives are taken, make sure the enemy do not sneak back behind you and retake them!"
    AxisReinforcementInterval=10
    AlliesReinforcementInterval=10
    RoundDuration=0
    AlliesToAxisRatio=0.45
    bHardTeamRatio=true
    BaseMunitionPercentages(0)=100.0
    BaseMunitionPercentages(1)=40.0
    PhaseEndReinforcements=(AxisReinforcements=12,AlliesReinforcements=5)
}
