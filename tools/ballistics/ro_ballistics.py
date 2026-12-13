"""
Python re-implementation of Red Orchestra's native bullet ballistics.

This is AROBallisticProjectile::physProjectile and AROBallisticProjectile::G1 from
System/ROEngine.dll, reconstructed from the disassembly (see
ROBallisticProjectile_physProjectile.cpp for the line-by-line C++ version and the
memory offsets).

HOW THE ENGINE RUNS IT
----------------------
There is no native Tick. Each frame, for a projectile with Physics == PHYS_Projectile,
the engine calls physProjectile(DeltaTime). With no collision, the loop inside runs
exactly once per frame, and one step is:

  1. FudgeScale = SpeedFudgeScale if bTrueBallistics, else 1.0.
     If bTrueBallistics and bInitialAcceleration and FlightTime <= InitialAccelerationTime:
         FudgeScale = lerp(MinFudgeScale -> SpeedFudgeScale) by FlightTime / InitialAccelerationTime
     (uses FlightTime from BEFORE step 2)
  2. FlightTime += dt
  3. If bTrueBallistics and Velocity != (0,0,0):
         SpeedFPS = |Velocity| * 0.0543                 (uu/s -> ft/s)
         Mach     = SpeedFPS * 0.0008958245617          (speed of sound = 1116.29 ft/s)
         Cd       = G1(Mach)                            (step table, no interpolation)
         DragDV   = Cd * BCInverse * SpeedFPS^2 * dt * 0.0038408413704028154    (uu/s)
         Velocity -= normalize(Velocity) * DragDV * FudgeScale
         Velocity.Z -= dt * 591.4496 * FudgeScale        (32.144 ft/s^2 in uu/s^2)
         Clamp |Velocity| to MaxSpeed                   (AProjectile::BoundProjectileVelocity)
     Else if not bTrueBallistics and Acceleration != 0: stock behaviour
         Velocity += Acceleration * dt, then clamp to MaxSpeed
  4. Move by Velocity * dt * FudgeScale (sweep with collision; see "Collision" below).

Note that drag and gravity are applied to Velocity BEFORE the move (semi-implicit Euler),
so the move uses the new velocity.

UNITS
-----
  * Distances in Unreal units (uu). The drag code treats 18.4 uu = 1 ft
    (0.0543 ft/uu, ROBallisticProjectile.ScaleFactorInverse).
    (DH's own DHUnits uses 1 uu = 0.01657 m, i.e. 18.39 uu/ft; same scale.)
  * Velocity in uu/s. Speed= in DH bullet classes is uu/s (e.g. MN9130: 52204 = 2838 fps).
  * BallisticCoefficient: G1 BC in lb/in^2 (standard published values, e.g. 0.511).
  * Gravity: fixed 591.4496 uu/s^2 downward (32.144 ft/s^2 * 18.4). PhysicsVolume or
    zone gravity is NOT used.

WHERE THE DRAG CONSTANT COMES FROM (interpretation, consistent with the numbers)
-------------------------------------------------------------------------------
For a G1 BC in lb/in^2, the standard retardation is
    a [ft/s^2] = Cd(Mach) * v^2 / BC * rho * pi / (8 * 144)
with rho = 0.0764742 lb/ft^3 (sea-level air): rho*pi/1152 = 0.00020856.
0.0038408413704 * 0.0543 = 0.00020856, so the DLL's constant is that value divided by
0.0543, which turns the ft/s^2 result into uu/s^2. The input speed stays in ft/s.

SpeedFudgeScale
---------------
FudgeScale multiplies both the velocity change and the movement, so it acts as a
time-scale (slow motion): the projectile follows the same path as with 1.0, just more
slowly in real time. Speed, and so Mach and Cd, is unaffected. The initial ramp
(MinFudgeScale 0.025 -> 1.0 over 0.1 s by default) means a freshly spawned bullet
barely moves on its first frames. That was added to stop it passing through things at spawn.

Collision (not simulated here)
------------------------------
In the engine, MoveActor sweeps the move. On a hit with Hit.Time < 1 (and not deleted
or teleported): ShrinkCollision() may allow another iteration with the remaining time,
otherwise HitWall() fires, and if bBounce, up to 2 re-iterations happen. Engine quirk
kept in the C++: re-iterations move Velocity * deltaTime (the full frame), not the
remaining time. This module provides the free-flight model; `step()` returns the move
delta so you can do your own collision.

FLOATING POINT
--------------
The DLL uses x87 (80-bit intermediates) and rounds to 32-bit float when it stores
SpeedFPS, Mach, Cd, DragDV, the per-axis velocity deltas, Velocity and FlightTime. With
exact_float32=True this module rounds to float32 at those same points, which gets very
close to the game's numbers. Bit-exact results aren't guaranteed, because Python doubles
are not 80-bit.
"""

from __future__ import annotations

import math
import struct
from dataclasses import dataclass, field

from g1_table import G1_TABLE, G1_BELOW_TABLE

# --- Constants exactly as stored in ROEngine.dll .rdata ---------------------
FEET_PER_UU = 0.0543                       # double
MACH_PER_FPS = 0.0008958245617             # double (1 / 1116.29 ft/s)
DRAG_CONSTANT = 0.0038408413704028154      # double
GRAVITY_UU = 591.4496                      # double (uu/s^2)
SAFE_NORMAL_EPSILON = 1e-8                 # double (FVector::SafeNormal threshold on SizeSquared)

UU_PER_FOOT = 18.4                         # ROBallisticProjectile.ScaleFactor
UU_PER_METER = 1.0 / 0.01657               # DHUnits (≈ 60.35 uu/m)


def f32(x: float) -> float:
    """Round a Python float to the nearest IEEE-754 single (what an x87 'fstp dword' does)."""
    return struct.unpack('<f', struct.pack('<f', x))[0]


def g1(mach: float) -> float:
    """
    G1 drag coefficient for a Mach number, as AROBallisticProjectile::G1 computes it.

    A step function: returns the Cd of the first row (highest Mach first) whose threshold
    is <= mach. No interpolation. NaN returns the bottom value (0.2629).
    """
    for threshold, cd in G1_TABLE:
        if mach >= threshold:
            return f32(cd)
    return f32(G1_BELOW_TABLE)


@dataclass
class BallisticProjectile:
    """State and properties of an ROBallisticProjectile (defaults = ROBallisticProjectile defaultproperties)."""

    velocity: list[float]                       # uu/s, [x, y, z]; z is up
    location: list[float] = field(default_factory=lambda: [0.0, 0.0, 0.0])

    ballistic_coefficient: float = 0.3          # G1 BC, lb/in^2
    b_true_ballistics: bool = True
    b_initial_acceleration: bool = True
    speed_fudge_scale: float = 1.0
    min_fudge_scale: float = 0.025
    initial_acceleration_time: float = 0.1
    max_speed: float = 2000.0                   # Projectile default. DHBullet sets 100000. Clamp applies!
    acceleration: list[float] = field(default_factory=lambda: [0.0, 0.0, 0.0])  # used only if not b_true_ballistics

    flight_time: float = 0.0                    # FlightTime: advanced by native code
    exact_float32: bool = True

    @property
    def bc_inverse(self) -> float:
        """BCInverse, set in PostBeginPlay as 1 / BallisticCoefficient (a float in script)."""
        v = 1.0 / self.ballistic_coefficient
        return f32(v) if self.exact_float32 else v

    # ------------------------------------------------------------------
    def fudge_scale(self) -> float:
        """Step 1: time/speed fudge scale for this step (uses FlightTime before it advances)."""
        scale = self.speed_fudge_scale if self.b_true_ballistics else 1.0

        if (self.b_true_ballistics and self.b_initial_acceleration
                and self.flight_time <= self.initial_acceleration_time):
            scale = ((self.speed_fudge_scale - self.min_fudge_scale) / self.initial_acceleration_time
                     * self.flight_time + self.min_fudge_scale)

        return self._r(scale)

    def _r(self, x: float) -> float:
        return f32(x) if self.exact_float32 else x

    def _bound_velocity(self) -> None:
        """AProjectile::BoundProjectileVelocity: clamp |Velocity| to MaxSpeed."""
        vx, vy, vz = self.velocity
        size_sq = vx * vx + vy * vy + vz * vz

        if size_sq > self.max_speed * self.max_speed:
            inv = 1.0 / math.sqrt(size_sq) if size_sq >= SAFE_NORMAL_EPSILON else 0.0
            self.velocity = [self._r(c * inv * self.max_speed) for c in self.velocity]

    # ------------------------------------------------------------------
    def step(self, dt: float) -> list[float]:
        """
        Advance one frame of free flight (no collision), exactly as one iteration of
        physProjectile's loop. Updates velocity, location and flight_time; returns the
        movement delta (uu) that the engine would pass to MoveActor.
        """
        r = self._r
        fudge = self.fudge_scale()
        self.flight_time = r(self.flight_time + dt)

        vx, vy, vz = self.velocity

        if self.b_true_ballistics:
            if vx != 0.0 or vy != 0.0 or vz != 0.0:
                size_sq = vx * vx + vy * vy + vz * vz
                speed_fps = r(math.sqrt(size_sq) * FEET_PER_UU)
                mach = r(speed_fps * MACH_PER_FPS)
                cd = g1(mach)

                # FVector::SafeNormal
                if size_sq < SAFE_NORMAL_EPSILON:
                    nx = ny = nz = 0.0
                else:
                    inv = 1.0 / math.sqrt(size_sq)
                    nx, ny, nz = r(vx * inv), r(vy * inv), r(vz * inv)

                # Same multiplication order as the binary
                drag_dv = r(cd * self.bc_inverse * (speed_fps * speed_fps) * dt * DRAG_CONSTANT)

                dvx = r(-nx * drag_dv * fudge)
                dvy = r(-ny * drag_dv * fudge)
                dvz = r(-nz * drag_dv * fudge)

                vx, vy, vz = r(vx + dvx), r(vy + dvy), r(vz + dvz)
                vz = r(vz - dt * GRAVITY_UU * fudge)

                self.velocity = [vx, vy, vz]
                self._bound_velocity()
            # velocity exactly zero: nothing (no gravity either)
        elif any(self.acceleration):
            self.velocity = [r(v + a * dt) for v, a in zip(self.velocity, self.acceleration)]
            self._bound_velocity()

        # Movement: Velocity * deltaTime * FudgeScale
        delta = [r(r(v * dt) * fudge) for v in self.velocity]
        self.location = [l + d for l, d in zip(self.location, delta)]
        return delta

    @property
    def speed_fps(self) -> float:
        return math.sqrt(sum(v * v for v in self.velocity)) * FEET_PER_UU


# ----------------------------------------------------------------------------
# Example: Mosin-Nagant bullet from DH (DH_MN9130Bullet: Speed=52204 uu/s, BC 0.511).
# DHBullet sets MaxSpeed=100000; leaving the Projectile default of 2000 would clamp
# the bullet to 2000 uu/s on its first step.
# ----------------------------------------------------------------------------
if __name__ == '__main__':
    bullet = BallisticProjectile(
        velocity=[52204.0, 0.0, 0.0],   # fired horizontally along +X
        ballistic_coefficient=0.511,
        max_speed=100000.0,
    )

    dt = 1.0 / 60.0  # one frame at 60 fps (the engine passes the real frame time)
    next_report_m = 100

    print(f'{"t (s)":>7} {"range (m)":>10} {"speed (ft/s)":>13} {"drop (cm)":>10} {"Mach":>6} {"Cd":>7}')
    while bullet.flight_time < 3.0:
        bullet.step(dt)
        range_m = bullet.location[0] / UU_PER_METER

        if range_m >= next_report_m:
            mach = bullet.speed_fps * MACH_PER_FPS
            print(f'{bullet.flight_time:7.3f} {range_m:10.1f} {bullet.speed_fps:13.1f} '
                  f'{-bullet.location[2] / UU_PER_METER * 100:10.1f} {mach:6.2f} {g1(mach):7.4f}')
            next_report_m += 100
