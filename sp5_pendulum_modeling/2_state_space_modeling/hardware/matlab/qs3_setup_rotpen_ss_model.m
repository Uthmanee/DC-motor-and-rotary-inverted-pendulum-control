% Load QUBE-Servo 3 model parameters
qube3_rotpen_param_solved;
% Load state-space model for pendulum in downward configuration
qs3_rotpen_ABCD_eqns_down_solved;
% Create Matlab state-space object for analysis
A
B
C
sys = ss(A,B,C,D);
