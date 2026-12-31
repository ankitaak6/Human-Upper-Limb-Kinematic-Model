# Kinematic Modelling and MATLAB Simulation of a Planar 3-DOF Human Upper Limb

A MATLAB-based academic project that models simplified human upper-limb movement using a **3-link, 3-revolute-joint planar kinematic model**.

## Overview

The upper limb is represented by three connected links corresponding to the upper arm, forearm and hand. The model studies how shoulder, elbow and wrist rotations affect the position and orientation of the hand.

The project focuses on mathematical kinematic modelling and MATLAB visualisation.

## Model Description

| Component | Representation |
|---|---|
| Link 1 | Upper arm |
| Link 2 | Forearm |
| Link 3 | Hand / palm |
| Joint 1 | Shoulder |
| Joint 2 | Elbow |
| Joint 3 | Wrist |

**Link lengths:** 0.25 m, 0.20 m and 0.10 m (model parameters).

## Key Implementations

- **Forward Kinematics:** Calculates joint positions, hand coordinates and orientation.
- **DH Modelling:** Uses Denavit–Hartenberg parameters and validates the kinematic model.
- **Workspace Analysis:** Visualises reachable hand positions for selected joint limits.
- **MATLAB Animation:** Demonstrates arm movement through changing joint angles.
- **Configuration Analysis:** Compares different joint-angle configurations.

## Tools and Technologies

- MATLAB R2023a
- MATLAB scripting and numerical computation
- Robotics kinematics
- Denavit–Hartenberg convention

## Repository Structure

```text
Human-Upper-Limb-Kinematic-Model/
├── matlab/
│   ├── forward_kinematics.m
│   ├── dh_forward_kinematics.m
│   ├── workspace_analysis.m
│   ├── arm_animation.m
│   ├── configuration_tests.m
│   └── main_simulation.m
├── docs/
├── figures/
├── results/
└── README.md
```

## How to Run

1. Clone or download this repository.
2. Open the project in MATLAB.
3. Navigate to the `matlab` folder.
4. Run `main_simulation.m` to view the integrated simulation.
5. Run individual scripts to explore the different kinematic implementations.

## Project Scope

This is a simplified **2D kinematic representation** of the human upper limb. It focuses on link geometry, joint rotations, forward kinematics and visualisation. It does not model complete human anatomy, muscle forces or joint dynamics.

---

**Academic Project | Electrical Engineering | Robotics and Kinematics**