# Digital Control Lab — MATLAB

Seven MATLAB lab exercises covering classical and modern control theory.  
Implemented as part of the Computerized Control Lab course (EE, Ariel University).

---

## Lab 4 — Simulink-Based Experiments

| File | Topic | Key Concepts |
|---|---|---|
| `exercise4_1.m` | Gain sweep + noise rejection | `K = 2:5:19`, SNR comparison, `sin(0.1t)` signal + `0.1·sin(5t)` noise |
| `exercise4_2.m` | State observer estimation error | `‖dy - dy_est‖`, norm validation against Simulink output |
| `exercise4_3.m` | PD controller — DC motor | `Kp=100, Kd=50`, motor model `Km=0.196 / (2s+1)`, `stepinfo` |
| `exercise4_4.m` | Actuator saturation effect | `SL=∞` vs `SL=20`, error/velocity/control signal comparison |

> Requires: MATLAB + Simulink (`lab4_1`, `lab4_2`, `lab4_3`, `lab4_4` models)

---

## Lab 5 — Frequency-Domain Design

| File | Topic | Key Concepts |
|---|---|---|
| `exercise5_1.m` | Root Locus — 4 transfer functions | Asymptote angles, centroid, `zpk/minreal`, step responses at critical gains |
| `exercise5_2.m` | Lead compensator design | `τ ∈ {0.4, 1, 2}`, rlocus sweep, closed-loop step + error |
| `exercise5_3.m` | State-space PID — ramp tracking | `A,B,C` matrices, `Kd ∈ [32, 33]`, `lsim` ramp response |

### exercise5_1 Transfer Functions

| System | Poles | Zeros | n−m |
|---|---|---|---|
| W1 | `0, −1, −2, −4` | — | 4 |
| W2 | `0, −2, −4` | `−1` | 2 |
| W3 | `0, −1, −2, −4` (scaled) | — | 4 |
| W4 | `−1±2j, −2, −4` | `−1, −1` | 2 |

### exercise5_3 Plant (State-Space)

```
A = [0   0.036    5  ]     B = [0  ]     C = [1 0 0]
    [0  −0.2   −250  ]         [0  ]
    [0   0      −20  ]         [0.4]
```

PID: `Ki = 2.145`, `Kp = 7.1`, `Kd ∈ [32, 33]`

---

## Tech Stack

![MATLAB](https://img.shields.io/badge/MATLAB-R2023+-orange?style=flat-square)
![Simulink](https://img.shields.io/badge/Simulink-required%20for%20Lab4-blue?style=flat-square)

---

## Topics

`control-systems` · `root-locus` · `pid-controller` · `state-space` · `lead-compensator` · `simulink` · `matlab`
