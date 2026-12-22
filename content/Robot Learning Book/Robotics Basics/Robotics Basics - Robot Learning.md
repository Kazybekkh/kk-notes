---
title: Robotics Basics - Robot Learning
tags: [robotics, theory, robot-learning]
---
# Robotics Basics - Robot Learning

[[Robotics Basics - Start Here]] | See also [[Robotics Basics - Sensors and Signals]], [[Robotics Basics - Control and PID]]

## 1. Key terms

- **Reinforcement learning (RL):** an agent learns a policy by trial and error to maximise reward.
- **Imitation learning (IL):** learn a policy from demonstrations, for example teleoperated data.
- **ACT (Action Chunking with Transformers):** an imitation-learning policy that predicts short chunks of future actions.
- **VLA (vision-language-action):** a model that takes images and language instructions and outputs robot actions.
- **Sim-to-real:** train or test in simulation, then move to real hardware. The **reality gap** (physics, sensors, friction) makes this hard.
- **Vision + IK:** find a target with a camera, then use inverse kinematics to reach it.

## 2. Learning from data for dynamics

- **System identification:** find model parameters, such as friction or stiffness, from measured data.
- **Data-driven dynamics models:** learn how a nonlinear system behaves from experiments, to predict or optimise it.
- ML can also classify or interpret sensor signals, such as vibration responses.

All of these depend on **clean, well-logged data** from careful, repeated experiments.

```mermaid
flowchart LR
    E[Experiments] --> D[Clean, logged data]
    D --> M[Models: CFD, dynamics, ML]
    M --> I[Insight for next design]
    I --> E
```

## Check yourself

- What is the difference between RL and imitation learning?
- What is system identification?

## Back to

- [[Robotics Basics - Start Here]]
