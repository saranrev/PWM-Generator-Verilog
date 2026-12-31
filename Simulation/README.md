# PWM Generator – Simulation Results

This folder contains the RTL schematic and simulation waveforms of the 8-bit PWM Generator implemented using Verilog HDL.

## 1. RTL Schematic

The RTL schematic represents the internal hardware structure of the PWM Generator, showing the counter and comparator logic.

![PWM RTL Schematic](pwm_schematic.png)

## 2. Overall PWM Waveform

The waveform demonstrates periodic PWM signal generation with consistent HIGH and LOW intervals over multiple clock cycles.

![Overall PWM Waveform](pwm_overall_transition.png)

## 3. Duty Cycle Transition

The zoomed waveform illustrates the duty cycle threshold comparison. The PWM output remains HIGH while the counter is below 69 and switches LOW when the counter reaches 69.

![Duty Cycle Transition](pwm_duty_transition.png)

## Simulation Parameters

| Parameter | Value |
|---|---|
| Counter Width | 8-bit |
| Counter Range | 0–255 |
| Duty Threshold | 69 |
| PWM Period | 256 clock cycles |
| HIGH Count | 69 |
| LOW Count | 187 |
| Duty Cycle | 26.95% |

## Verification

The simulation confirms the expected PWM output behaviour and verifies the counter-based duty cycle generation.
