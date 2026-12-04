# Smart-Traffic-Light-Controller
FSM-Based Smart Traffic Light Controller using Verilog HDL
# Smart Traffic Light Controller using Verilog HDL

## Project Overview

The **Smart Traffic Light Controller using Verilog HDL** is a digital design project that implements an automated traffic signal control system for two intersecting roads using a Finite State Machine (FSM).

The controller manages traffic signals for Road A and Road B, switching between Green, Yellow, and Red lights based on predefined clock-cycle timing conditions.

The project is designed, simulated, and verified using Verilog HDL and EDA Playground.

## Objectives

- Design a digital traffic light controller.
- Implement the control logic using Verilog HDL.
- Develop a four-state Finite State Machine.
- Control signal transitions using clock-cycle timing.
- Verify functionality using a Verilog testbench.
- Analyse simulation waveforms using EPWave.

## Technologies and Tools Used

- **Hardware Description Language:** Verilog HDL
- **Simulation Platform:** EDA Playground
- **Simulator:** Icarus Verilog 12.0
- **Waveform Viewer:** EPWave

## System Architecture

The system consists of:

1. Clock and Reset Unit
2. FSM State Controller
3. Timer / Counter
4. Output Decoder
5. Traffic Signal Outputs

## FSM State Description

| State | Road A | Road B | Duration |
|---|---|---|---|
| S0 | Green | Red | 10 clock cycles |
| S1 | Yellow | Red | 3 clock cycles |
| S2 | Red | Green | 10 clock cycles |
| S3 | Red | Yellow | 3 clock cycles |

**State Transition Sequence:**

`S0 → S1 → S2 → S3 → S0`

The sequence repeats continuously until reset is applied.

## Project Screenshots

### FSM Diagram

![FSM Diagram](fsm_diagram.png)

### Simulation Output

![Simulation Output](simulation_output.png)

### EPWave Simulation Waveform

![EPWave Waveform](waveform.png)

## Verilog Implementation

The design is implemented using:

- Two-bit state register
- Four-bit timer
- Synchronous reset
- Sequential state transition logic
- Combinational output logic

The controller ensures that both roads do not receive Green signals simultaneously.

## Testbench Verification

The testbench performs the following operations:

- Generates a clock signal.
- Applies reset to initialize the FSM.
- Simulates the traffic signal transitions.
- Displays output values using `$monitor`.
- Generates a VCD waveform file using `$dumpfile` and `$dumpvars`.

## Simulation Results

The simulation successfully demonstrates the expected traffic signal sequence:

- Road A Green, Road B Red
- Road A Yellow, Road B Red
- Road A Red, Road B Green
- Road A Red, Road B Yellow

The controller completes the sequence and repeats the operation.

## Applications

- Basic traffic signal control systems
- Digital electronics learning
- FSM-based control applications
- VLSI design and simulation practice

## Future Enhancements

- Adaptive traffic signal timing based on vehicle density.
- Emergency vehicle priority.
- Pedestrian crossing control.
- Extension to multiple intersections.
- FPGA implementation and hardware testing.

## Internship Details

**Organization:** Wyntrix Innovation OPC Private Limited

**Domain:** VLSI and Semiconductor Design

**Project Title:** Smart Traffic Light Controller using Verilog HDL

**Student Name:** Tamilselvam C

**Register Number:** 2503412510521107

**Department:** B.E. Electrical and Electronics Engineering

**College:** Sri Sairam Engineering College

**Academic Year:** 2025–2029

**Internship Duration:** 25 November 2026 – 9 December 2026

## Author

**Tamilselvam C**

