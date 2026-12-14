# DC Motor and Rotary Inverted Pendulum Control

Modeling, system identification, stability analysis, and real-time control of a **DC motor** and **rotary inverted pendulum** implemented in **MATLAB/Simulink** and deployed on physical **Quanser QUBE-Servo 3** hardware via **QUARC**.

## Overview & Key Highlights

- **Mathematical Modeling:** Developed transfer-function and state-space models for both the DC motor (`K`, `tau` electro-mechanical dynamics) and the rotary inverted pendulum (nonlinear equations of motion and linearized state-space representations around downward and upright equilibria).
- **System Identification & Dynamic Response Analysis:** Characterized DC motor behavior and estimated model parameters experimentally using step-response modeling, parameter estimation, and frequency-response modeling (experimental Bode magnitude analysis and -3 dB cutoff frequency estimation).
- **Classical Feedback Control (P, PI, PD, PID):** Designed and evaluated P, PI, PD, and PID controllers for DC motor speed and position control, analyzing their effects on transient response (overshoot, peak time, settling), steady-state error, bandwidth, and closed-loop stability.
- **Stability Analysis:** Conducted analytical and experimental stability evaluations using Routh–Hurwitz criteria, Bounded-Input Bounded-Output (BIBO) stability, and frequency-response techniques.
- **Energy-Based Swing-Up Control:** Implemented an energy-based swing-up controller to drive the rotary inverted pendulum from its hanging downward position into its linearized upright operating region (using reference energy `Er = 2 * mp * g * l` and motor torque/pivot acceleration limits).
- **State-Space LQR Balance Control:** Applied optimal state-space feedback control using a Linear Quadratic Regulator (LQR) to stabilize and balance the rotary inverted pendulum around its upright equilibrium.
- **Hardware-in-the-Loop Integration:** Integrated MATLAB/Simulink models directly with physical **Quanser QUBE-Servo 3** hardware through **QUARC** for sensor interfacing, signal filtering, real-time controller execution, and closed-loop performance evaluation.

## Hardware Demonstrations

| Energy-Based Swing-Up & LQR Balance | Rotary Inverted Pendulum LQR Balance |
| :---: | :---: |
| [![Inverted Pendulum Swing-Up and Balance: Energy-Based Controller + LQR](https://i.ytimg.com/vi/SYN6CNNMtn8/hq2.jpg)](https://youtube.com/shorts/SYN6CNNMtn8)<br>[Watch Demo](https://youtube.com/shorts/SYN6CNNMtn8) · [`sp6_pendulum_control/2_swingup_control/`](sp6_pendulum_control/2_swingup_control/) | [![Rotary Inverted Pendulum LQR Balance Control](https://i.ytimg.com/vi/umkD-vorch0/hq2.jpg)](https://youtube.com/shorts/umkD-vorch0)<br>[Watch Demo](https://youtube.com/shorts/umkD-vorch0) · [`sp6_pendulum_control/1b_lqr_control/`](sp6_pendulum_control/1b_lqr_control/) |

| Pendulum Balance Control (PD / PID) | Closed-Loop Disturbance Rejection |
| :---: | :---: |
| [![Rotary Inverted Pendulum Balance Control using PID](https://i.ytimg.com/vi/vJSvPw2MSWk/hq2.jpg)](https://youtube.com/shorts/vJSvPw2MSWk)<br>[Watch Demo](https://youtube.com/shorts/vJSvPw2MSWk) · [`sp6_pendulum_control/1a_balance_control/`](sp6_pendulum_control/1a_balance_control/) | [![Disturbance Rejection](https://i.ytimg.com/vi/eT9ebreHIT4/hq2.jpg)](https://youtube.com/shorts/eT9ebreHIT4)<br>[Watch Demo](https://youtube.com/shorts/eT9ebreHIT4) |

## Repository Structure

| Module | Directory | Focus & Key Files |
| --- | --- | --- |
| **Instrumentation** | [`sp0_instrumentation/`](sp0_instrumentation/) | Hardware interfacing (`qs3_interfacing.slx`) and signal filtering (`qs3_filtering.slx`) on the QUBE-Servo 3 via QUARC. |
| **DC Motor Modeling** | [`sp1_modeling/`](sp1_modeling/) | Block diagram modeling (`qs3_block_modeling_solved.slx`, `qs_system_parameter.mlx`), step response (`qs3_step_response.slx`, `plot_step_response.m`), frequency response (`qs3_frequency_response.slx`, `freq_rsp.m`, `bode_plot.m`), parameter estimation (`qs3_parameter_estimation.slx`), and state-space modeling (`qs3_ss_model.slx`, `qs3_ss_script.m`). |
| **Stability Analysis** | [`sp2_analysis/`](sp2_analysis/) | BIBO stability analysis (`qs3_stability.slx`) and Routh–Hurwitz stability criteria (`qs3_routh_hurwitz.slx`). |
| **Fundamental Control** | [`sp3_fundamental_control/`](sp3_fundamental_control/) | Proportional position & speed control (`qs3_proportional_position_solved.slx`, `qs3_proportional_speed_solved.slx`, `peak_time_and_overshoot.m`), PD control (`qs3_pd.slx`), and steady-state error analysis (`qs3_sse.slx`). |
| **Pendulum Modeling** | [`sp5_pendulum_modeling/`](sp5_pendulum_modeling/) | Rotary pendulum equations of motion and state-space modeling (`qs3_pen_ss_model.slx`, `qs3_setup_rotpen_ss_model.m`, `qs3_rotpen_motion_eqn.m`, `qs3_rotpen_ABCD_eqns_down.m`, `qube3_rotpen_param.m`). |
| **Pendulum Balance Control (PD/PID)** | [`sp6_pendulum_control/1a_balance_control/`](sp6_pendulum_control/1a_balance_control/) | Upright balance control (`qs3_balance.slx`) — [Demo Video](https://youtube.com/shorts/vJSvPw2MSWk). |
| **Pendulum LQR Balance Control** | [`sp6_pendulum_control/1b_lqr_control/`](sp6_pendulum_control/1b_lqr_control/) | LQR state-feedback balancing (`setup_qube3_lqr.m`, `rotpen_ABCD_eqns_ip.m`, `qs3_lqr_ctrl_solved.slx`) — [Demo Video](https://youtube.com/shorts/umkD-vorch0). |
| **Pendulum Swing-Up Control** | [`sp6_pendulum_control/2_swingup_control/`](sp6_pendulum_control/2_swingup_control/) | Energy-based swing-up with transition to LQR balance (`setup_swingup.m`, `qs3_swingup.slx`) — [Demo Video](https://youtube.com/shorts/SYN6CNNMtn8). |

Each lab folder includes its corresponding Quanser application guide (`application_guide_*.pdf`), lab procedure (`lab_procedure_*.pdf`), MATLAB scripts (`.m`/`.mlx`), and Simulink models (`.slx`).

## Hardware & Software Requirements

- **Hardware:** Quanser QUBE-Servo 3 (DC motor inertia disk & rotary inverted pendulum attachments)
- **Software:**
  - MATLAB & Simulink (with Control System Toolbox)
  - Quanser QUARC Real-Time Control Software

## Running the Experiments

1. Connect the **QUBE-Servo 3** hardware and verify the USB connection with QUARC.
2. Open MATLAB and navigate to the target lab's `hardware/matlab` directory.
3. Run the corresponding setup/parameter script first where applicable:
   - DC motor state-space model: `qs3_ss_script.m` (loads `qube3_param.m`)
   - Pendulum state-space model: `qs3_setup_rotpen_ss_model.m`
   - LQR balance control: `setup_qube3_lqr.m` (computes LQR gain `K` from `qube3_rotpen_param.m` and `rotpen_ABCD_eqns_ip.m`)
   - Energy-based swing-up + balance control: `setup_swingup.m`
4. Open the corresponding Simulink model (`.slx`), build with **QUARC**, and run in real time to observe closed-loop responses.
