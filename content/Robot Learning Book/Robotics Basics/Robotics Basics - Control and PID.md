---
title: Robotics Basics - Control and PID
tags: [robotics, theory, control]
---
# Robotics Basics - Control and PID

[[Robotics Basics - Start Here]] | Maths: [[Robotics Basics - Maths You Need First]]

## 1. Open loop vs closed loop

- **Open loop:** send a command and hope. The robot does not check the result.
- **Closed loop (feedback):** measure the result, compare it to the target, and correct.

**Tiny example.**

- Open loop: run a motor at 50% for 2 s and assume it moved the right distance.
- Closed loop: measure the distance, see it is short, and keep driving until it is right.

| | Open loop | Closed loop |
|---|---|---|
| Measures output? | No | Yes |
| Fixes disturbances? | No | Yes |
| Needs a sensor? | No | Yes |
| Can go unstable? | No | Yes, if badly tuned |

## 2. The error

The **error** is target minus measured output:

$$
e = r - y
$$

- $r$: reference (target)
- $y$: measured output

**Tiny example.** Target is 10 cm, measured is 7 cm. Error $e = 10 - 7 = 3$ cm.

```mermaid
flowchart LR
    R[Target r] --> E(("Error e = r - y"))
    E --> C[Controller, e.g. PID]
    C --> P[Robot or actuator]
    P --> Y[Output y]
    Y --> S[Sensor]
    S -- measured y --> E
```

## 3. PID, one term at a time

$$
u(t) = K_p\,e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}
$$

$u$ is the command sent to the actuator. $K_p$, $K_i$, $K_d$ are gains you tune.

### P: proportional

Push harder when the error is bigger.

**Tiny example.** $K_p = 2$, error $e = 3$. P output is $2 \times 3 = 6$.

- Too low: slow, and a small leftover error can remain.
- Too high: overshoot and oscillation.

### I: integral

Add up the error over time. A small leftover error keeps adding up until it is big enough to fix.

**Tiny example.** Error stays at 1 for 4 s, $K_i = 0.5$. The integral is $1 \times 4 = 4$, so I output is $0.5 \times 4 = 2$.

- Too high: overshoot, slow oscillation.
- **Integral windup:** if the actuator is already at its maximum, the integral keeps growing. When the error finally reverses, the big integral causes a large overshoot. Fix: clamp the integral, or stop integrating while the actuator is saturated.

### D: derivative

Look at how fast the error is changing. It acts like a brake when the output is rushing towards the target.

**Tiny example.** Error drops from 3 to 1 in 1 s. The rate is $-2$ per second. With $K_d = 1$, D adds $-2$, which reduces the push.

- Too high, or with noisy sensors: jittery output, because D amplifies noise.
- Common fix: filter the derivative, or use the measured speed instead of the derivative of the error.

## 4. Reading a step response

A **step response** is what happens when you suddenly change the target.

| Measure | Meaning |
|---|---|
| **Rise time** | How fast it gets close to the target |
| **Overshoot** | How far it goes past the target |
| **Settling time** | How long until it stays inside a small band around the target |
| **Steady-state error** | The leftover gap after settling |

Rough effects of raising each gain (these are rules of thumb, not guarantees):

| Raise | Rise time | Overshoot | Settling time | Steady-state error |
|---|---|---|---|---|
| $K_p$ | Decreases | Increases | Small change | Decreases |
| $K_i$ | Decreases | Increases | Increases | Removes it |
| $K_d$ | Small change | Decreases | Decreases | No direct effect |

![[figures/pid_step_response.gif]]

*Step response of the same system with P only, PD and PID.*

## 5. A simple tuning method

1. Set $K_i = 0$ and $K_d = 0$.
2. Raise $K_p$ until the response is fast, with a little overshoot.
3. Add $K_d$ to reduce overshoot and oscillation.
4. Add a little $K_i$ to remove leftover error.
5. Change one gain at a time and log each try.

## 6. Stability

- **Stable:** after a push, the system comes back to the target (or stays near it).
- **Unstable:** the error grows, for example an oscillation that gets bigger.
- Causes: gains too high, delays in sensing or communication, noisy D term.
- **Delays** are dangerous because the controller reacts to old information.

## 7. Limits and safety

- **Saturation:** every actuator has a maximum output, so commands get clamped.
- **Velocity or torque limits** protect the hardware and people.

## 8. State-space idea (short)

- A **state** is the smallest set of numbers that describes the system now, for example position and velocity.

$$
\dot{x} = Ax + Bu, \qquad y = Cx + Du
$$

- **State feedback** $u = -Kx$ pushes the state towards the target.
- If you cannot measure every state, an **observer** or **state estimator** (such as a Kalman filter) estimates it from sensors.

## 9. Small robots

- Some small robots are driven **open loop**: you choose a driving frequency and duty cycle, then measure the motion afterwards from video.
- Closed loop needs a way to sense position or orientation, which is harder at small scale and underwater.

> [!tip] In 2 sentences
> Open loop sends a command without checking. Closed loop measures the output and corrects the error. PID is the most common feedback controller: P reacts to the current error, I removes leftover error over time, and D damps the motion but amplifies noise.

## Check yourself

- What is the error if the target is 5 and the measurement is 6.5?
- Which term removes steady-state error?
- Why can the D term cause jitter?
- What is integral windup?

## Next

- [[Robotics Basics - Dynamics and Vibration]]
