# Aircraft Lateral and Longitudinal Flight Control System

**Course:** Control Engineering — IES Madrid  
**Authors:** Colin Lewis, Erica Liberman, Amanda Miller  
**Date:** April 2026

---

## Overview

This project designs, simulates, and evaluates closed-loop feedback controllers
for the lateral (bank angle) and longitudinal (pitch angle) dynamics of a Boeing
aircraft. Using linearized state-space equations derived from real Boeing aircraft
data, transfer functions were developed for each subsystem and simulated in MATLAB.
PD and PID controllers were designed using root locus and frequency response
techniques to meet specified performance criteria.

---

## System Description

Aircraft dynamics are modeled as two decoupled subsystems:

- **Lateral (Roll):** Controls bank angle via aileron deflection. Dominated by
  Roll Subsidence mode at low altitude, simplifying the transfer function to a
  first-order system.
- **Longitudinal (Pitch):** Controls pitch angle via elevator deflection. Captures
  short-period and phugoid behavior through a third-order transfer function derived
  from Boeing state-space matrices.

---

## Transfer Functions

**Lateral (aileron-to-bank-angle):**

$$G_{\phi\delta_a}(s) = \frac{k}{s(\tau s + 1)}, \quad \tau = 0.7 \text{ s}, \quad k = 11.2 \text{ 1/s}$$

**Longitudinal (elevator-to-pitch-angle):**

$$G_{\theta\delta}(s) = \frac{1.151s + 0.1774}{s^3 + 0.739s^2 + 0.921s}$$

---

## Controller Design

| Subsystem | Controller Type | Design Method |
|---|---|---|
| Lateral | PD | Root Locus |
| Longitudinal | PID | Root Locus |

**Lateral PD Gains:** Kp = 1.1971, Kd = 0.35602  
**Longitudinal PID Gains:** Kp = 2.5, Ki = 0.8, Kd = 1.2

---

## Results

### Lateral Controller Performance

| Metric | Design Goal | Simulated Result | Status |
|---|---|---|---|
| Settling Time (Ts) | < 4 seconds | 1.14 seconds | ✅ Met |
| Maximum Overshoot | < 20% | 9.68% | ✅ Met |
| Steady-State Error | 0 | 0 | ✅ Met |

### Longitudinal Controller Performance

| Metric | Design Goal | Simulated Result | Status |
|---|---|---|---|
| Settling Time (Ts) | < 3 seconds | 17.57 seconds | ❌ Failed |
| Maximum Overshoot | < 10% | 7.80% | ✅ Met |
| Steady-State Error | 0 | 0 | ✅ Met |

The longitudinal settling time exceeded the design goal due to the slow phugoid
mode inherent in pitch dynamics. Overshoot and steady-state error requirements
were both met. Higher proportional or derivative gains could improve settling time
in future iterations.

---

## Sensitivity Analysis

Both controllers were evaluated for robustness under ±10% perturbations in key
aerodynamic parameters:

- **Longitudinal:** Elevator control effectiveness perturbed ±10% — system
  remained stable with minimal change in overshoot
- **Lateral:** Roll damping derivative (τ) perturbed ±10% — both perturbed
  responses tracked the nominal response closely, confirming robust bank angle
  control

---

## Figures

### Lateral System
**Open-Loop Step Response**
![Lateral Open Loop](figures/lateral_openloop_response.png)

**Closed-Loop Step Response with PD Controller**
![Lateral Closed Loop](figures/lateral_closed_loop_pd.png)

**Sensitivity Analysis**
![Lateral Sensitivity](figures/lateral_sensitivity.png)

### Longitudinal System
**Open-Loop Step Response**
![Longitudinal Open Loop](figures/longitudinal_openloop_response.png)

**Closed-Loop Step Response with PID Controller**
![Longitudinal Closed Loop](figures/longitudinal_closed_loop_pid.png)

**Sensitivity Analysis**
![Longitudinal Sensitivity](figures/longitudinal_sensitivity.png)

---

## Repository Structure
boeing-flight-control-matlab/
├── README.md
├── code/
│   ├── root_locus.m
│   └── open_loop_response.m
├── simulink/
│   └── PID_tuning.slx
├── figures/
│   ├── open_loop_response.png
│   ├── closed_loop_step_response_no_controller.png
│   ├── real_response.png
│   ├── lateral_closed_loop_pd.png
│   ├── lateral_sensitivity.png
│   ├── longitudinal_closed_loop_pid.png
│   └── longitudinal_sensitivity.png
└── report/
    └── Controls_Final_Project.pdf

## Repository Contents

### Code (Lateral Subsystem)
- `code/open_loop_response.m` — Simulates open-loop step response of lateral aircraft system
- `code/root_locus.m` — Root locus analysis for lateral PD controller design

### Simulink
- `simulink/PID_tuning.slx` — Simulink block diagram for PID controller tuning

### Figures
- `figures/open_loop_response.png` — Open-loop step response showing unstable bank angle
- `figures/closed_loop_step_response_no_controller.png` — Closed-loop response prior to controller tuning
- `figures/real_response.png` — Tuned closed-loop step response
- Additional figures extracted from project report for lateral and longitudinal subsystems

### Report
- `report/Controls_Final_Project.pdf` — Full project report including complete methodology,
  longitudinal analysis, sensitivity analysis, and results for both subsystems

## Notes on Repository Contents
Lateral subsystem MATLAB code and Simulink model are fully included. Longitudinal 
MATLAB scripts are not available in this repository; however, complete methodology, 
equations, and simulation results for both subsystems are documented in the included 
project report.
