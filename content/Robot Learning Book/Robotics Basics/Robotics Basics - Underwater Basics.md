---
title: Robotics Basics - Underwater Basics
tags: [robotics, theory, underwater]
---
# Robotics Basics - Underwater Basics

[[Robotics Basics - Start Here]] | See also [[Robotics Basics - Dynamics and Vibration]], [[Robotics Basics - CAD and 3D Printing]]

## 1. Buoyancy

**Archimedes' principle:** the upward buoyant force equals the weight of the fluid pushed aside.

$$
F_b = \rho_{fluid}\, V_{displaced}\, g
$$

**Tiny example.** A fully underwater body with volume 100 cm³ = $10^{-4}$ m³ in fresh water ($\rho = 1000$ kg/m³):

$$
F_b = 1000 \times 10^{-4} \times 9.81 \approx 0.98 \text{ N}
$$

That is the weight of about 100 g. So if the body weighs less than 100 g it floats, and more than 100 g it sinks.

- **Floats:** average density less than the fluid.
- **Sinks:** average density greater than the fluid.
- **Neutrally buoyant:** equal densities. It stays at its depth.
- Underwater robots are often built close to neutral buoyancy, then trimmed with small weights or floats.

## 2. Stability: centre of buoyancy vs centre of gravity

- **Centre of gravity (CG):** where the weight acts.
- **Centre of buoyancy (CB):** the centre of the displaced fluid volume.
- For a fully submerged robot, **CB above CG** is stable. If it tilts, buoyancy pushes up at CB and weight pulls down at CG, making a torque that turns it back.
- If CG is above CB, a tilt makes it tip further.

So heavy parts go low, and light or hollow parts go high.

![[figures/underwater_stability.gif]]

*Tilted robots: heavy parts low come back upright, heavy parts high tip over.*

## 3. Drag

Drag opposes motion through a fluid. At moderate to high speeds:

$$
F_d = \frac{1}{2}\,\rho\, v^2\, C_d\, A
$$

- $\rho$: fluid density, $v$: speed, $C_d$: drag coefficient (depends on shape), $A$: reference area.
- Drag grows with the **square of speed**: twice the speed, about four times the drag.
- At very low speeds and small sizes, drag is closer to **linear** in speed (Stokes drag).

**Added mass:** when a body speeds up in water, it also speeds up some water around it, so it behaves as if it were heavier.

## 4. Reynolds number

$$
Re = \frac{\rho\, v\, L}{\mu} = \frac{v\, L}{\nu}
$$

- $L$: size, $v$: speed, $\mu$: dynamic viscosity, $\nu = \mu/\rho$: kinematic viscosity.
- For water, $\nu \approx 10^{-6}$ m²/s.

**Tiny example.** A 2 cm robot ($L = 0.02$ m) moving at 5 cm/s ($v = 0.05$ m/s):

$$
Re = \frac{0.05 \times 0.02}{10^{-6}} = 1000
$$

A 1 m vehicle at 1 m/s has $Re = 10^6$, a thousand times larger.

- **High Re:** inertia dominates, turbulence more likely.
- **Low Re:** viscosity dominates, flow is smooth and syrup-like.
- **Scallop theorem:** at very low Re, a motion that looks the same forwards and backwards in time gives no net movement. Small swimmers need a **non-reciprocal** stroke.
- So intuition from big underwater vehicles may not carry over to small robots.

## 5. Ways to move underwater

| Method | Idea | Notes |
|---|---|---|
| **Propellers / thrusters** | Spin to push water | Common in ROVs and AUVs, shafts need sealing or magnetic coupling |
| **Magnetic actuation** | External fields or coils move internal magnets | Contactless, body can be fully sealed |
| **Vibro-impact** | Internal mass hits the body, friction gives net motion | Depends strongly on frequency and friction |
| **Vibration motor** | Spinning off-centre mass makes oscillations | Output depends on speed |
| **Fins / tails** | Oscillating or waving surfaces | Inspired by fish |

## 6. Tanks, flow systems and CFD

- **Water tank:** still-water tests of motion, buoyancy and sealing.
- **Flow system (flume or flow channel):** water moves past the robot at a set speed, useful for drag or swimming against a current.
- **CFD (computational fluid dynamics):** simulates fluid flow on a computer. Experiments can be compared with CFD.

## 7. Logging repeatable tests

For each run, record:

- Date, robot or part version
- Setup: tank, water level, temperature
- Settings: driving frequency, duty cycle, supply voltage
- Start position and orientation
- Data: video, sensor logs, timings
- Anything unusual

Then repeat runs, report mean and spread, and use the same format every time.

## 8. Safety with water and electricity

- Keep power and water apart where possible. Power electronics from outside the tank.
- Use low-voltage supplies and follow the lab's procedures.
- Dry hands before touching plugs or supplies.
- Power off before changing wiring.
- Soldering: ventilation and eye protection.
- Ask before using equipment you have not been shown.

> [!tip] In 2 sentences
> Underwater robots balance weight against buoyancy, and they are stable when the centre of buoyancy is above the centre of gravity. At small sizes and low speeds the Reynolds number is low, so viscosity matters more and swimming works differently from large vehicles.

## Check yourself

- A 50 cm³ object weighs 60 g. Does it sink in fresh water?
- Where should heavy parts go for stability?
- What happens to drag if speed doubles?
- Why do small swimmers need non-reciprocal motion?

## Next

- [[Robotics Basics - Big Picture]]
