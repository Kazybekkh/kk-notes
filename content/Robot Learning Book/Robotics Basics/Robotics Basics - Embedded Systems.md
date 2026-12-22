---
title: Robotics Basics - Embedded Systems
tags: [robotics, theory, embedded]
---
# Robotics Basics - Embedded Systems

[[Robotics Basics - Start Here]] | See also [[Robotics Basics - Actuators, PWM and H-Bridges]], [[Robotics Basics - Sensors and Signals]]

## 1. What is a microcontroller?

A small computer on one chip: CPU, memory and input/output pins, running one program (**firmware**). It is good at reading sensors and driving actuators in real time.

| Board | Notes |
|---|---|
| **Arduino** (e.g. Uno) | Easy to start, many libraries. Uno logic is usually 5 V |
| **ESP32** | Faster, built-in Wi-Fi and Bluetooth. 3.3 V logic |
| **STM32** | ARM Cortex-M family, capable timers, common in industry |

**Logic level mismatch:** do not feed 5 V signals into 3.3 V pins. Check first.

## 2. Pins and signals

- **Digital I/O:** HIGH or LOW.
- **Analogue input:** reads a voltage through an **ADC** (analogue-to-digital converter).
- ADC resolution is in bits. A 10-bit ADC gives 1024 levels (0 to 1023).

$$
\text{voltage} \approx \frac{\text{ADC reading}}{2^{n} - 1} \times V_{ref}
$$

**Tiny example.** 10-bit ADC, $V_{ref} = 5$ V, reading 512: voltage $\approx 512/1023 \times 5 \approx 2.5$ V.

- **PWM output:** many pins output PWM using hardware timers.
- **Interrupts:** code that runs straight away when an event happens, such as an encoder pulse.

## 3. Communication protocols

| Protocol | Wires | Speed | Typical use |
|---|---|---|---|
| **UART (serial)** | TX, RX, GND | Low to medium | Debug logs, simple modules |
| **I2C** | SDA, SCL, GND | Medium | IMUs and small sensors, several on one bus |
| **SPI** | MOSI, MISO, SCK, CS, GND | High | Fast sensors, SD cards, displays |

## 4. Control loop timing

- Firmware loop: read sensors, compute, write outputs.
- **Loop rate** matters for control and sampling.
- Avoid long blocking delays in a control loop. Use timers or non-blocking timing.
- Log data over serial with timestamps.

## 5. Safe wiring

1. Read the datasheet: voltage, current, pinout.
2. Power off while wiring.
3. Common ground for all boards and supplies.
4. Keep wiring tidy and labelled.
5. Check polarity. Reversed polarity can destroy parts.
6. Keep electronics dry near water.

## 6. Multimeter checks

- **Continuity:** beeps if two points are connected. Finds broken wires and bad joints.
- **Voltage:** power on, probes in parallel with the part.
- **Resistance:** power off.

## 7. Debug one thing at a time

```mermaid
flowchart TD
    A[Check power and ground] --> B[Minimal test sketch for one component]
    B --> C{"Signal makes sense?"}
    C -- No --> D[Check wiring, pin, voltage, settings]
    D --> B
    C -- Yes --> E[Add next component]
```

- Change one variable at a time.
- Note what you changed and what happened.

## Check yourself

- Which protocol uses SDA and SCL?
- Why avoid `delay()` in a control loop?

## Next

- [[Robotics Basics - Robot Learning]]
