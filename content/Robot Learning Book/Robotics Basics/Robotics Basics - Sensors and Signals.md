---
title: Robotics Basics - Sensors and Signals
tags: [robotics, theory, sensors]
---
# Robotics Basics - Sensors and Signals

[[Robotics Basics - Start Here]] | See also [[Robotics Basics - Embedded Systems]]

## 1. Common sensors

| Sensor | Measures | Notes |
|---|---|---|
| **Encoder** | Motor shaft angle or speed | Quadrature encoders also give direction |
| **Accelerometer** | Acceleration, including gravity | Can estimate tilt when still |
| **Gyroscope** | Angular velocity | Integrate to get angle, but it drifts |
| **IMU** | Accelerometer + gyroscope, sometimes magnetometer | 6-axis or 9-axis |
| **Magnetometer** | Magnetic field direction | Disturbed by nearby motors, coils and magnets |
| **Pressure sensor** | Fluid or air pressure | In water, pressure gives depth |
| **Force sensor** | Load or contact force | Useful for contact |
| **Camera** | Images, depth (RGB-D) | Position and velocity can be tracked from video |

**Depth from pressure.**

$$
p = \rho g h
$$

**Tiny example.** Fresh water, $\rho = 1000$ kg/m³, $h = 0.5$ m. $p = 1000 \times 9.81 \times 0.5 \approx 4900$ Pa above the surface pressure.

## 2. Sampling rate and Nyquist

- **Sampling rate** $f_s$: readings per second.
- **Nyquist rule:** to capture a signal up to frequency $f_{max}$, sample faster than $2 f_{max}$.

$$
f_s > 2 f_{max}
$$

**Tiny example.** A vibration at 40 Hz needs more than 80 samples per second.

- Sampling too slowly causes **aliasing**: a fast vibration shows up as a slow, fake oscillation.
- In practice, sample several times faster than the highest frequency you care about, and filter out higher frequencies before sampling.

## 3. Noise, bias, drift

- **Noise:** random jitter around the true value.
- **Bias (offset):** a constant error. Often removed by calibration.
- **Drift:** an error that slowly grows, for example when integrating gyroscope noise.

## 4. Filters

| Filter | Idea | Trade-off |
|---|---|---|
| **Moving average** | Average the last $N$ samples | Simple, but adds lag |
| **Low-pass** | Keep slow changes, remove fast noise | Too strong makes the signal sluggish |
| **High-pass** | Keep fast changes, remove slow drift | Loses slow real motion |
| **Complementary** | Blend gyro (good short term) with accelerometer (good long term) | Light and good for IMUs |
| **Kalman** | Combine a motion model with noisy measurements, weighted by uncertainty | More accurate, needs a model and tuning |

A simple complementary filter for angle:

$$
\theta_k = \alpha\,(\theta_{k-1} + \omega_k \Delta t) + (1 - \alpha)\,\theta_{acc,k}
$$

- $\alpha$ close to 1 trusts the gyro more. Typical values are around 0.95 to 0.99.

## 5. Analysing experiment data

1. Log with **timestamps**, and record the settings.
2. **Plot the raw signal first.** Look for spikes, dropouts, clipping, drift.
3. Check sampling rate and units.
4. Filter only if needed, and write down what you did.
5. **Repeat runs**, then report the mean and spread (for example standard deviation).
6. Compare conditions on the same axes.

```python
import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("run01.csv")          # columns: t, ax, ay, az
df["ax_smooth"] = df["ax"].rolling(5, center=True).mean()
plt.plot(df["t"], df["ax"], alpha=0.4, label="raw")
plt.plot(df["t"], df["ax_smooth"], label="moving average")
plt.xlabel("time (s)"); plt.ylabel("acceleration"); plt.legend(); plt.show()
```

> [!tip] In 2 sentences
> Sensors always add noise, and some drift over time, so log with timestamps, plot the raw data, and filter only as much as needed. To trust a result, repeat runs and report the average and spread.

## Check yourself

- What sampling rate is needed for a 25 Hz signal, at minimum?
- What is aliasing?
- Why does a gyroscope angle drift?
- What does a large $\alpha$ do in the complementary filter?

## Next

- [[Robotics Basics - CAD and 3D Printing]]
