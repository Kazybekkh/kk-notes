---
title: Robotics Basics - Actuators, PWM and H-Bridges
tags: [robotics, theory, actuators, electronics]
---
# Robotics Basics - Actuators, PWM and H-Bridges

[[Robotics Basics - Start Here]] | See also [[Robotics Basics - Embedded Systems]], [[Robotics Basics - Control and PID]]

## 1. Types of actuators

| Actuator | How it works | Good for | Watch out |
|---|---|---|---|
| **Brushed DC motor** | Current through brushes spins the rotor | Simple, cheap, speed by PWM | Brushes wear, needs a driver |
| **Servo motor** | DC motor + gears + position feedback, set by a pulse width | Moving a joint to an angle | Many hobby servos have limited rotation |
| **Stepper motor** | Moves in fixed steps by powering coils in turn | Precise open-loop positioning | Can skip steps under load, needs a driver |
| **BLDC motor** | Brushless, switched electronically | Efficient, drones, thrusters | Needs an ESC (electronic speed controller) |
| **Eccentric vibration motor** | Small motor with an off-centre mass | Vibration, haptics, vibration-driven motion | Output depends on speed and frequency |
| **Coil and magnet** | Coil current makes a magnetic field that moves a magnet | Contactless actuation, sealed small robots | Field drops quickly with distance, coils heat up |

## 2. PWM and duty cycle

- **PWM (pulse-width modulation):** switch a signal on and off quickly.
- **Duty cycle** $D$: the fraction of each period that the signal is on.

$$
D = \frac{t_{on}}{T}, \qquad V_{avg} = D \cdot V_{supply}
$$

**Tiny example.** Supply is 12 V, on for 3 ms of every 10 ms. $D = 0.3$, so $V_{avg} = 0.3 \times 12 = 3.6$ V.

- **Frequency** $f = 1/T$: how many cycles per second.
- The motor smooths the fast switching because of its inductance and inertia, so it responds to the average.
- For vibration-driven robots, **both** frequency and duty cycle change how the robot moves. Here the PWM frequency itself can be the driving frequency, or a slow on/off pattern can be applied on top of a fast PWM.

![[figures/pwm_duty_cycle.gif]]

*25% and 75% duty cycle, with the average voltage each one gives.*

## 3. Why a motor driver?

A microcontroller pin can only supply a small current, usually a few tens of mA. Motors and coils need much more. So the pin controls a **driver**, and the driver switches the motor power.

```mermaid
flowchart LR
    A[Microcontroller PWM pin] --> B[Motor driver or H-bridge]
    C[External motor supply] --> B
    B --> D[Motor, vibration motor or coil]
    G[Common ground] --- A
    G --- B
    G --- C
```

## 4. H-bridge

An **H-bridge** is four switches around the motor, laid out like the letter H.

- Close the top-left and bottom-right switches: current flows one way, motor turns **forward**.
- Close the top-right and bottom-left switches: current flows the other way, motor turns **reverse**.
- Switch the active pair on and off with PWM: control **speed**.
- Short the motor terminals through the two low-side (or two high-side) switches: **brake**.
- Open all switches: **coast**.
- Never close both switches on the same side at once. That shorts the supply (**shoot-through**).

The **L298N** is a common dual H-bridge module. It uses bipolar transistors, so it drops roughly 2 V, and the motor gets less than the supply voltage. Modern MOSFET drivers waste much less.

![[figures/h_bridge_direction.gif]]

*Forward, reverse, and shoot-through, which shorts the supply.*

## 5. Separate supply and common ground

- Motors draw large currents at start-up and when **stalled**. This can pull the voltage down and **reset the microcontroller**.
- So motors usually get their **own supply**, sized for their current.
- **Common ground:** connect all grounds together. Without a shared reference, the control signals have no meaning to the driver.
- **Decoupling capacitors** near motors and drivers smooth spikes.
- **Flyback diodes** give coil current a safe path when switched off. Many driver boards already include them.

## 6. Torque, speed and gears

- A DC motor trades **torque against speed**: fastest at no load, strongest torque at stall.
- Gear ratio with $N$ = output teeth / input teeth, for a reduction gear $N > 1$:

$$
\text{output speed} = \frac{\text{input speed}}{N}, \qquad \text{output torque} \approx N \cdot \text{input torque} \cdot \eta
$$

- $\eta$ is efficiency, less than 1.

**Tiny example.** Motor spins at 3000 rpm, $N = 10$, $\eta = 0.8$, input torque 0.01 N·m. Output speed is 300 rpm, output torque about $10 \times 0.01 \times 0.8 = 0.08$ N·m.

- **Backlash:** small play between gear teeth. It hurts precision when reversing.

## 7. Safe habits

- Read the datasheet for voltage and current before wiring.
- Power off before changing wiring.
- Test one component at a time with a simple sketch.

> [!tip] In 2 sentences
> PWM switches power on and off quickly, and the duty cycle sets the average voltage. A microcontroller pin cannot supply motor current, so a driver such as an H-bridge with its own supply does the switching, and all grounds are connected together.

## Check yourself

- What average voltage does 25% duty cycle give from 8 V?
- Why can an H-bridge reverse a motor?
- Why use a separate motor supply?
- What is shoot-through?

## Next

- [[Robotics Basics - Sensors and Signals]]
