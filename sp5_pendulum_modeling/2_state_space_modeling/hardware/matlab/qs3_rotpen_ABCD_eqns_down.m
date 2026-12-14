% Find Total Inertia
Jt = Jr*Jp - mp^2*l^2*r^2;

% State Space Representation -- TO BE COMPLETED
A = [0,                  0,                 1,            0;
     0,                  0,                 0,            1;
     0,     (mp^2*l^2*r*g)/Jt,    -(Jp*br)/Jt,   (mp*l*r*bp)/Jt;
     0,       -(Jr*mp*g*l)/Jt,    (mp*l*r*br)/Jt,  -(Jr*bp)/Jt];

B = [0;
     0;
     Jp / Jt;
     -(mp*l*r) / Jt];

C = [1, 0, 0, 0;
     0, 1, 0, 0];

D = [0;
     0];

% Convert torque input to voltage input
A(3,3) = A(3,3) - km*km/Rm*B(3);
A(4,3) = A(4,3) - km*km/Rm*B(4);
B = km * B / Rm;