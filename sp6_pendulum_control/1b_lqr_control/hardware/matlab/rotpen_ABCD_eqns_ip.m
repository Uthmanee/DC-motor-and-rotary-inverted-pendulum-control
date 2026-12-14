% Find Total Inertia
Jt = Jr*Jp - mp^2*l^2*r^2;

% State Space Representation -- TO BE COMPLETED
A = [0,                  0,                 1,            0;
     0,                  0,                 0,            1;
     0,     (mp^2*l^2*r*g)/Jt,    -(Jp*br)/Jt,  -(mp*l*r*bp)/Jt;
     0,       (Jr*mp*g*l)/Jt,   -(mp*l*r*br)/Jt,  -(Jr*bp)/Jt];

B = [0;
     0;
     Jp / Jt;
     (mp*l*r) / Jt];

C = [1, 0, 0, 0;
     0, 1, 0, 0];

D = [0;
     0];

% Convert torque input to voltage input
A(3,3) = A(3,3) - km*km/Rm*B(3);
A(4,3) = A(4,3) - km*km/Rm*B(4);
B = km * B / Rm;

%----------------------------------------------------------
% Mt = Mc + mp;
% Jt = Mt * Jp - mp^2 * l^2;

%% State Space Representation (Force Input F [N])
% State vector: x = [cart_pos (m); pend_angle (rad); cart_vel (m/s); pend_ang_vel (rad/s)]
% Linearized around the upright equilibrium (alpha = 0 rad)
% A = [0,                    0,                  1,              0;
%    0,                    0,                  0,              1;
%    0,    -(mp^2*l^2*g)/Jt,       -(Jp*bc)/Jt,     (mp*l*bp)/Jt;
%    0,       (Mt*mp*g*l)/Jt,      (mp*l*bc)/Jt,      -(Mt*bp)/Jt];

% B = [0;
%      0;
%      Jp / Jt;
%      -(mp*l) / Jt];

% Outputs: [cart position; pendulum angle]
% C = [1, 0, 0, 0;
%      0, 1, 0, 0];

% D = [0;
%      0];

%% Convert Force Input (F) to Motor Voltage Input (Vm)
% DC Motor Relation: F = (km/(r*Rm))*Vm - (km^2/(r^2*Rm))*x_dot
% Back-EMF adds linear damping directly to velocity states (columns 3)
% A(3,3) = A(3,3) - (km^2 / (Rm * r^2)) * B(3);
% A(4,3) = A(4,3) - (km^2 / (Rm * r^2)) * B(4);
% B      = (km / (Rm * r)) * B;