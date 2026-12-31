
# PWM Generator Using Verilog HDL

## Project Overview

This project implements an 8-bit Pulse Width Modulation (PWM) Generator using Verilog HDL.

The design utilizes a counter-based architecture to generate a periodic PWM waveform. A predefined duty cycle threshold is compared against the counter value to control the HIGH and LOW states of the output signal.

The project demonstrates sequential logic, comparator-based output generation, counter implementation, and RTL simulation.

## Design Architecture

The PWM Generator consists of two main functional blocks:

- **8-bit Counter:** Increments on every rising edge of the clock and resets to zero when the active-high reset is asserted.
- **Comparator:** Compares the current counter value with the predefined duty cycle threshold to determine the PWM output.

### RTL Schematic

![PWM RTL Schematic](Simulation/pwm_schematic.jpeg)

## Design Specifications

| Parameter | Description |
|---|---|
| Counter Width | 8-bit |
| Counter Range | 0–255 |
| Duty Threshold | 69 |
| PWM Period | 256 clock cycles |
| Duty Cycle | 26.95% |
| Clock Period (Testbench) | 10 ns |
| Reset | Synchronous Active-High |
| PWM Output | 1-bit Digital Signal |

## Working Principle

The counter continuously increments from 0 to 255 on every positive clock edge and automatically wraps around to zero.

The PWM output is generated using the following comparator condition:

`assign pwm_out = (counter < DUTY);`

- When the counter value is less than 69, the PWM output remains HIGH.
- When the counter value reaches 69 or above, the PWM output becomes LOW.
- The process repeats after every 256 clock cycles.

## Duty Cycle Calculation

\[
Duty\ Cycle = \frac{69}{256}\times100
\]

**Calculated Duty Cycle = 26.95%**

## Simulation and Verification

The design was verified using a Verilog testbench in AMD Vivado Simulator.

The testbench performs the following operations:

- Generates a clock signal with a 10 ns period.
- Applies an active-high reset.
- Monitors the PWM output over 256 clock cycles.
- Counts the number of HIGH output cycles.
- Calculates the resulting duty cycle.
- Observes the PWM waveform over multiple periods.

## Simulation Results

### 1. Overall PWM Waveform

The waveform demonstrates periodic PWM signal generation with consistent HIGH and LOW intervals across multiple cycles.

![Overall PWM Waveform](Simulation/pwm_overall_transition.png)

### 2. Duty Cycle Transition

The zoomed waveform demonstrates the comparator operation around the duty threshold. The output transitions from HIGH to LOW when the counter reaches 69.

![Duty Cycle Transition](Simulation/pwm_duty_transition.png)

## Verification Results

| Parameter | Expected Result |
|---|---|
| HIGH Count | 69 |
| LOW Count | 187 |
| Total Count | 256 |
| Duty Cycle | 26.95% |
| PWM Generation | Successful |

## Tools and Technologies

- Verilog HDL
- AMD Vivado
- RTL Simulation
- Waveform Analysis

## Key Learning Outcomes

- Understanding Pulse Width Modulation.
- Implementing counter-based waveform generation.
- Designing comparator-based output logic.
- Understanding sequential and combinational logic.
- Developing Verilog testbenches.
- Performing functional simulation and waveform verification.

## Author

**Saran Rajasekhar**

Electronics and Computer Science Engineering

Interested in RTL Design, VLSI and Embedded Systems.
