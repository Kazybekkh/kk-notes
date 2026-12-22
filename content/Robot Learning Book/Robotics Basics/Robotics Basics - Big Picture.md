---
title: Robotics Basics - Big Picture
tags: [robotics, theory]
---
# Robotics Basics - Big Picture

[[Robotics Basics - Start Here]]

## 1. Sense, think, act

A robot **senses** its world, **decides** what to do, and **acts**, over and over.

```mermaid
flowchart LR
    E[Environment] --> S[Sense: IMU, camera, encoders]
    S --> T[Think: microcontroller or PC]
    T --> A[Act: motors, vibration motors, coils]
    A --> E
```

**Tiny example.** A line-following robot: sensors read the line (sense), code compares left and right (think), motors turn (act).

## 2. The layers of a robot

| Layer | Examples | What you worry about |
|---|---|---|
| **Mechanical** | Frame, body, joints, seals, printed parts | Fit, tolerances, stiffness, friction, waterproofing |
| **Electrical** | Motors, drivers, power supplies, wiring | Voltage, current, common ground, safety |
| **Embedded** | Arduino, ESP32, firmware | Timing, reading sensors, driving actuators |
| **Software** | Control, analysis, learning | Data quality, algorithms, repeatability |

A control bug can look like a mechanical problem, and the other way round. Test one layer at a time.

## 3. Prototyping loop

```mermaid
flowchart LR
    D[Design in CAD] --> P[Print or build]
    P --> I[Integrate electronics]
    I --> T[Test]
    T --> M[Measure and log]
    M --> D
```

Good habits: test one thing at a time, log everything, measure before and after.

## Next

- [[Robotics Basics - Kinematics and Frames]]
