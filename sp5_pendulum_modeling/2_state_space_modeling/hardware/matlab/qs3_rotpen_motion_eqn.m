% Define symbolic variables
syms theta_ddot alpha_ddot theta_dot alpha_dot alpha tau ...
     Jr Jp mp l r g br bp  real

% Linearized equations of motion (downward configuration)
eq1 = Jr*theta_ddot + mp*l*r*alpha_ddot == tau - br*theta_dot;
eq2 = Jp*alpha_ddot + mp*l*r*theta_ddot + mp*g*l*alpha == -bp*alpha_dot;

% Solve simultaneously for theta_ddot and alpha_ddot
sol = solve([eq1, eq2], [theta_ddot, alpha_ddot]);

% Display simplified expressions
disp('theta_ddot:');
pretty(simplify(sol.theta_ddot))

disp('alpha_ddot:');
pretty(simplify(sol.alpha_ddot))