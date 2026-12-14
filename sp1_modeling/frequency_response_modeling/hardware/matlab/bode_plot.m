%% Experimental Data

% Frequency (Hz)
f = [0.4 0.8 1.2 1.6 2.0 2.4 2.8];

% Gain (dB)
gain_dB = [27.35 26.44 25.58 24.70 23.85 23.00 22.16];


%% Linear interpolation

% Generate additional frequency points
f_interp = linspace(min(f), max(f), 200);

% Linearly interpolate gain values
gain_interp = interp1(f, gain_dB, f_interp, 'linear');

%% Determine Cutoff Frequency (-3 dB)

% DC gain (using the first measured point)
DC_gain = gain_dB(1);

% -3 dB level
cutoff_gain = DC_gain - 3;

% Estimate cutoff frequency from interpolated data
fc = interp1(gain_interp, f_interp, cutoff_gain);

%% Bode Magnitude Plot

figure;

% Plot interpolated curve
semilogx(f_interp, gain_interp, 'b-', 'LineWidth', 2);
hold on;

% Plot measured experimental points
semilogx(f, gain_dB, 'ro', ...
    'MarkerFaceColor','r', ...
    'MarkerSize',7);

% Plot the -3 dB line
yline(cutoff_gain, 'k--', '-3 dB', ...
    'LineWidth', 1.5, ...
    'LabelHorizontalAlignment', 'left');

% Mark the cutoff frequency
plot(fc, cutoff_gain, 'ks', ...
    'MarkerFaceColor', 'y', ...
    'MarkerSize', 8);

% Label the cutoff frequency
text(fc, cutoff_gain, sprintf('  f_c = %.2f Hz', fc), ...
    'VerticalAlignment', 'bottom');

grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('Experimental Bode Magnitude Plot of the Qube-Servo 3');

legend('Linear Interpolation', ...
       'Measured Data', ...
       '-3 dB Level', ...
       'Cutoff Frequency', ...
       'Location', 'southwest');

% Display cutoff frequency in the Command Window
fprintf('Cutoff frequency (f_c) = %.2f Hz\n', fc);