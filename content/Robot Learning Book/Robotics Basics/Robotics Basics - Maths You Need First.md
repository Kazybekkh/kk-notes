---
title: Robotics Basics - Maths You Need First
tags: [robotics, theory, maths]
---
# Robotics Basics - Maths You Need First

[[Robotics Basics - Start Here]]

Only a few ideas are used again and again. Each one has a tiny example.

## 1. Ratios and percentages

A ratio is one number divided by another.

**Tiny example.** A signal is on for 3 ms out of every 10 ms. The ratio is $3/10 = 0.3$, which is 30%.

Used in: duty cycle (PWM), gear ratios, damping ratio.

## 2. Squares and square roots

Squaring multiplies a number by itself: $3^2 = 9$. A square root undoes it: $\sqrt{9} = 3$.

**Tiny example.** $\sqrt{100} = 10$, because $10 \times 10 = 100$.

Used in: natural frequency $\omega_n = \sqrt{k/m}$.

## 3. Squares that grow fast

If something depends on $v^2$, doubling $v$ makes it 4 times bigger.

**Tiny example.** Speed $v = 2$ gives $v^2 = 4$. Speed $v = 4$ gives $v^2 = 16$.

Used in: drag in water.

## 4. Rate of change (derivative)

The derivative $\frac{dx}{dt}$ is how fast $x$ changes with time. On a graph, it is the slope.

**Tiny example.** A robot moves from 0 cm to 6 cm in 3 s. Its speed is $\frac{6 - 0}{3} = 2$ cm/s.

- If the slope is flat, the derivative is 0.
- If it goes down, the derivative is negative.

Used in: the D term in PID, velocity, acceleration.

## 5. Accumulated total (integral)

The integral adds up a quantity over time. On a graph, it is the area under the curve.

**Tiny example.** An error stays at 2 for 5 s. The accumulated error is $2 \times 5 = 10$.

Used in: the I term in PID, turning gyroscope speed into angle.

## 6. Sine waves, frequency and period

A sine wave repeats. The **period** $T$ is the time for one repeat. The **frequency** $f$ is how many repeats per second.

$$
f = \frac{1}{T}
$$

**Tiny example.** One repeat takes 0.1 s, so $f = 1/0.1 = 10$ Hz.

There are two ways to write frequency:

- $f$ in hertz (Hz), cycles per second.
- $\omega$ in radians per second. One cycle is $2\pi$ radians, so $\omega = 2\pi f$.

**Tiny example.** $f = 10$ Hz gives $\omega = 2\pi \times 10 \approx 62.8$ rad/s.

Used in: vibration, resonance, PWM.

## 7. Averages

The mean is the sum divided by the count.

**Tiny example.** Three runs give speeds 4, 5, 6 cm/s. The mean is $(4+5+6)/3 = 5$ cm/s.

The **standard deviation** tells you how spread out the values are. A small spread means repeatable results.

Used in: analysing experiments, moving-average filters.

## 8. Vectors and dot products (optional)

A vector is a list of numbers with a direction, like a force $(F_x, F_y)$.

Used in: coordinate frames, torques.

## Next

- [[Robotics Basics - Control and PID]]
