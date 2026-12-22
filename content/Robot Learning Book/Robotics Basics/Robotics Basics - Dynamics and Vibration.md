---
title: Robotics Basics - Dynamics and Vibration
tags: [robotics, theory, dynamics, vibration]
---
# Robotics Basics - Dynamics and Vibration

[[Robotics Basics - Start Here]] | See also [[Robotics Basics - Control and PID]]

## 1. Kinematics vs dynamics

- **Kinematics:** motion without forces. Positions, velocities.
- **Dynamics:** how **forces and torques** cause motion.

## 2. Newton: forces and torques

$$
\sum F = m a, \qquad \sum \tau = I \alpha
$$

- $m$: mass, $a$: acceleration.
- $\tau$: torque, $I$: moment of inertia, $\alpha$: angular acceleration.

**Torque** is a turning force:

$$
\tau = r\,F\sin\theta
$$

**Tiny example.** A 10 N force at the end of a 0.2 m lever, at right angles: $\tau = 0.2 \times 10 = 2$ N·m.

**Moment of inertia** $I$ is resistance to angular acceleration. It depends on mass and how far the mass is from the axis.

## 3. Lagrange: energy instead of forces

$$
L = T - V
$$

$T$ is kinetic energy, $V$ is potential energy.

$$
\frac{d}{dt}\left(\frac{\partial L}{\partial \dot{q}}\right) - \frac{\partial L}{\partial q} = Q
$$

- $q$: a coordinate, such as an angle.
- $Q$: the generalised force for that coordinate (for example a motor torque).
- Useful with constraints, because you do not need to find internal forces.
- Newton and Lagrange give the same equations of motion.

## 4. The standard robot equation

$$
M(q)\,\ddot{q} + C(q, \dot{q})\,\dot{q} + g(q) = \tau
$$

- $M$: inertia matrix.
- $C$: Coriolis and centrifugal terms.
- $g$: gravity.
- $\tau$: applied torques.

## 5. Inertia, damping, friction

- **Inertia:** resists changes in motion. Heavy things are slower to start and stop.
- **Damping:** a force that opposes velocity, for example viscous drag. It removes energy.
- **Dry (Coulomb) friction:** roughly constant size, always opposes sliding. It flips direction when motion reverses, so it is **non-smooth**.
- **Static vs kinetic friction:** it usually takes more force to start sliding than to keep sliding. This causes **stick-slip**.

## 6. Mass, spring, damper

The basic vibration model:

$$
m\ddot{x} + c\dot{x} + kx = F(t)
$$

- $m$: mass, $c$: damping, $k$: spring stiffness, $F(t)$: driving force.

### Natural frequency

How fast the system oscillates on its own (undamped):

$$
\omega_n = \sqrt{\frac{k}{m}}, \qquad f_n = \frac{\omega_n}{2\pi}
$$

**Tiny example.** $k = 100$ N/m, $m = 1$ kg. $\omega_n = \sqrt{100} = 10$ rad/s, so $f_n = 10 / 2\pi \approx 1.6$ Hz.

- Stiffer spring: higher frequency. Heavier mass: lower frequency.

### Damping ratio

$$
\zeta = \frac{c}{2\sqrt{km}}
$$

| $\zeta$ | Name | Behaviour |
|---|---|---|
| $< 1$ | Underdamped | Oscillates, slowly dying away |
| $= 1$ | Critically damped | Fastest return with no oscillation |
| $> 1$ | Overdamped | Slow return, no oscillation |

**Tiny example.** $k = 100$, $m = 1$, $c = 4$. $\zeta = 4 / (2 \times 10) = 0.2$. Underdamped, so it rings.

![[figures/mass_spring_damper_damping.gif]]

*Underdamped rings, critically damped returns fastest without ringing, overdamped is slow.*

### Resonance

If you drive the system near its natural frequency, a small input gives a large response.

- With light damping, the peak is close to $\omega_n$.
- With more damping, the peak gets smaller and moves lower.

This is why the **driving frequency** matters for vibration-driven robots.

## 7. Nonlinear and non-smooth dynamics

- **Nonlinear:** output is not proportional to input. Doubling the input does not simply double the output.
- **Non-smooth:** sudden events such as impacts or friction reversals make the equations jump.
- **Vibro-impact system:** a moving part repeatedly hits another part. Example: a capsule with an internal moving mass that hits the shell and pushes the capsule forward.
- **Multistability:** the same settings can give different stable motions, depending on the starting state or history.
- **Bifurcation:** a sudden change in the type of behaviour as a parameter changes, for example steady motion becoming periodic.

**Practical meaning:** repeat runs, change parameters in small steps, and log every setting, because results can be sensitive.

> [!tip] In 2 sentences
> Dynamics links forces and torques to motion, including inertia, friction and damping. Vibration systems respond most strongly near their natural frequency, and impacts and friction make small vibration-driven robots nonlinear and non-smooth.

## Check yourself

- What happens to natural frequency if the mass doubles?
- What does $\zeta = 0.1$ look like?
- What is resonance?
- Why is dry friction called non-smooth?

## Next

- [[Robotics Basics - Actuators, PWM and H-Bridges]]
