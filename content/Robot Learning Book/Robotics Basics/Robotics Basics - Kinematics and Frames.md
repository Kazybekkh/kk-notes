---
title: Robotics Basics - Kinematics and Frames
tags: [robotics, theory, kinematics]
---
# Robotics Basics - Kinematics and Frames

[[Robotics Basics - Start Here]] | See also [[Robotics Basics - Dynamics and Vibration]]

## 1. Degrees of freedom (DOF)

A **degree of freedom** is one independent way a body can move.

- A free rigid body in 3D has **6 DOF**: 3 translations ($x, y, z$) and 3 rotations (roll, pitch, yaw).
- A robot swimming freely in water also has 6 DOF.
- A robot arm usually has one DOF per joint.

## 2. Coordinate frames

A **frame** is an origin plus axes. The same point has different coordinates in different frames.

**Tiny example.** A marker is 10 cm to the right of a camera. If the camera is 30 cm to the right of the tank origin, the marker is 40 cm from the tank origin.

Typical frames: world or tank frame, robot body frame, sensor frame, camera frame.

**Calibration** finds the transform between frames, for example where the camera sits relative to the robot.

## 3. Homogeneous transforms

Rotation $R$ and translation $t$ fit in one 4x4 matrix:

$$
T = \begin{bmatrix} R & t \\ 0 & 1 \end{bmatrix}, \quad
\begin{bmatrix} p' \\ 1 \end{bmatrix} = T \begin{bmatrix} p \\ 1 \end{bmatrix}
$$

- Chain transforms by multiplying them in order.
- Rotation matrices satisfy $R^T R = I$ and $\det R = 1$.

## 4. Forward vs inverse kinematics

| | Input | Output | Difficulty |
|---|---|---|---|
| **Forward kinematics (FK)** | Joint angles | Where the end effector is | Easy, one answer |
| **Inverse kinematics (IK)** | Desired pose | Joint angles to get there | Harder, may have many or no solutions |

**Tiny example.** A 2-link arm: FK says "shoulder 30°, elbow 45°, so the hand is here". IK says "hand should be here, so which angles?"

## 5. Jacobian

The **Jacobian** $J(q)$ maps joint speeds to end-effector speed:

$$
\dot{x} = J(q)\,\dot{q}
$$

It also maps forces the other way: $\tau = J^T F$.

## 6. Workspace and singularities

- **Workspace:** all positions the robot can reach.
- **Singularity:** a pose where the robot loses a direction of motion, for example an arm fully stretched out. $J$ loses rank, and small hand motions can need huge joint speeds. Limit joint speeds near singularities.

## 7. Small robots

For a free-swimming small robot, the main question is **pose estimation**: where is the robot in the tank, from video or an IMU.

## Check yourself

- How many DOF does a free body have in 3D?
- What is the difference between FK and IK?

## Next

- [[Robotics Basics - Embedded Systems]]
