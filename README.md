# 📐 Control Systems Lab

**`MATLAB`** &nbsp;|&nbsp; **`Simulink`** &nbsp;|&nbsp; **`Control System Toolbox`**

Lab exercises in classical control: time-domain response, PD/PID tuning, root locus, lead compensation and Nyquist stability. Every script below is in this repository and is described from its code.

---

## 🗂️ Lab Overview

| Lab | Topic | Files |
|-----|-------|-------|
| Lab 2 | Second-order step response | `exercise2_2.m` · `exercise2_4.m` · `exercise2_6.m` · `exercise2_8.m` |
| Lab 3 | Added zeros and poles · PD and PID tuning | `exercise3_1.m` · `exercise3_2.m` · `exercise3_3.m` · `exercise3_5.m` |
| Lab 4 | Simulink: noisy input, derivative estimate, PD motor control, saturation | `exercise4_1.m` – `exercise4_4.m` |
| Lab 5 | Root locus · lead compensator · PID on a DC-motor model | `exercise5_1.m` · `exercise5_2.m` · `exercise5_3.m` |
| Lab 6 | Nyquist and Bode stability · PD vs. lead for ramp tracking | `exercise6_1.m` – `exercise6_6.m` |

---

## 🔬 Lab 2 — Second-Order Step Response

- Overdamped systems from two time constants: T₂ = 0.1 vs. T₂ = 0.99 (T₁ = 1), with the 99% line
- Underdamped response in closed form: ξ = 0.5 vs. ξ = 0.707, with the ±1% band
- The same responses from `tf` products, and a damping sweep ξ ∈ {0.2, 0.5, 0.7, 1}

## 🔬 Lab 3 — Added Zeros and Poles · PD and PID

- **Added zero** (τ_N ∈ {0, 0.1, 0.5, 0.707, 1, 1.2}) and **added pole** (τ_A ∈ {0, 0.5, 1, 2}): step, sine and ramp responses
- **PD** on a second-order plant (T₁ = 25, T₂ = 5, gain 1.6): Kp = 11.875, Kd swept 8.2–8.6
- **PID** on a 3-state state-space plant: Kp = 7.1, Ki = 2.145, Kd swept 32–33

## 🔬 Lab 4 — Simulink Experiments

- Gain sweep K ∈ {2, 7, 12, 17} on a slow sine with added sine noise
- Derivative estimate of a noisy signal, with its RMS error
- PD control of a DC motor (Km = 0.196, Tm = 2, Kp = 100, Kd = 50): error and tracking
- The same loop with an actuator limit: no saturation vs. SL = 20

> The scripts call Simulink models (`lab4_1` … `lab4_4`) that are not included in this repository.

## 🔬 Lab 5 — Root Locus and Lead Compensation

- Root locus of four plants (W1–W4): asymptote angles and centroid, closed-loop steps at selected gains
- Lead compensator on a third-order plant: τ ∈ {0.4, 1, 2} compared on the root locus; τ ≈ 1 selected
- PID on a DC-motor state-space model (Quanser SRV02): Kp = 7.1, Ki = 2.145, Kd swept 32–33

## 🔬 Lab 6 — Nyquist Stability and Ramp Tracking

- Nyquist and Bode for four plants: three stable poles, an integrator, an unstable (RHP) pole, and complex poles with an RHP pair
- For each: the critical gain Kc (34.67, 14.96, 6.38, 2.37) and closed-loop steps at 0.5·Kc, 0.8·Kc and 1.5·Kc
- Ramp tracking on a 3-state plant: PD (Kp = 12.64, Td = 0.11) vs. lead (K = 12.65, τ = 0.115, N = 35), error via `lsim`

---

## 🛠️ How to Run

```matlab
% From the repository root, for example:
run('Lab5/exercise5_1.m')
run('Lab6/exercise6_1.m')
```

Requires MATLAB with the Control System Toolbox. Lab 4 also needs Simulink and its models.
