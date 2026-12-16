% Assignment #3 (NS1001) - Applied Physics
% Simple Harmonic Motion (SHM) & Uniform Circular Motion (UCM) Simulation
clc;
clear;
close all;

%% 1. User Inputs
disp('--- SHM & Uniform Circular Motion Simulation ---');
A       = input('Enter Amplitude / Radius A (m) [e.g., 5]: ');
f       = input('Enter Frequency f (Hz) [e.g., 0.5]: ');
phi_deg = input('Enter Initial Phase Angle phi (degrees) [e.g., 0]: ');
cycles  = input('Enter Number of Cycles to plot [e.g., 2]: ');

%% 2. Derived Kinematic Parameters
omega = 2 * pi * f;                   % Angular frequency (rad/s)
T     = 1 / f;                        % Time period (s)
phi   = deg2rad(phi_deg);             % Phase angle in radians
t     = linspace(0, cycles * T, 1000); % Time vector

fprintf('\nAngular frequency  omega     = %.4f rad/s\n', omega);
fprintf('Time period        T         = %.4f s\n', T);
fprintf('Max speed          A*omega   = %.4f m/s\n', A * omega);
fprintf('Max acceleration   A*omega^2 = %.4f m/s^2\n\n', A * omega^2);

%% 3. SHM Functions (x and y components)
theta = omega * t + phi;              % Angle of the rotating point

% Displacement (m)
x = A * cos(theta);
y = A * sin(theta);

% Velocity (m/s) -> first derivative of displacement
vx = -A * omega * sin(theta);
vy =  A * omega * cos(theta);

% Acceleration (m/s^2) -> second derivative of displacement
ax = -A * omega^2 * cos(theta);
ay = -A * omega^2 * sin(theta);

% Axis limits so each x/y pair uses the same scale
dLim = 1.15 * A;
vLim = 1.15 * A * omega;
aLim = 1.15 * A * omega^2;

%% 4. Figure 1: Subplot Comparison of x and y Components
figure('Name', 'SHM x and y Components', 'NumberTitle', 'off', ...
       'Position', [100 80 1000 750]);

% Displacement
subplot(3, 2, 1);
plot(t, x, 'b', 'LineWidth', 1.5);
title({'x-Displacement', 'x = A cos(\omega t + \phi)'});
xlabel('Time t (s)'); ylabel('x (m)'); ylim([-dLim dLim]); grid on;

subplot(3, 2, 2);
plot(t, y, 'r', 'LineWidth', 1.5);
title({'y-Displacement', 'y = A sin(\omega t + \phi)'});
xlabel('Time t (s)'); ylabel('y (m)'); ylim([-dLim dLim]); grid on;

% Velocity
subplot(3, 2, 3);
plot(t, vx, 'b', 'LineWidth', 1.5);
title({'x-Velocity', 'v_x = -A\omega sin(\omega t + \phi)'});
xlabel('Time t (s)'); ylabel('v_x (m/s)'); ylim([-vLim vLim]); grid on;

subplot(3, 2, 4);
plot(t, vy, 'r', 'LineWidth', 1.5);
title({'y-Velocity', 'v_y = A\omega cos(\omega t + \phi)'});
xlabel('Time t (s)'); ylabel('v_y (m/s)'); ylim([-vLim vLim]); grid on;

% Acceleration
subplot(3, 2, 5);
plot(t, ax, 'b', 'LineWidth', 1.5);
title({'x-Acceleration', 'a_x = -A\omega^2 cos(\omega t + \phi)'});
xlabel('Time t (s)'); ylabel('a_x (m/s^2)'); ylim([-aLim aLim]); grid on;

subplot(3, 2, 6);
plot(t, ay, 'r', 'LineWidth', 1.5);
title({'y-Acceleration', 'a_y = -A\omega^2 sin(\omega t + \phi)'});
xlabel('Time t (s)'); ylabel('a_y (m/s^2)'); ylim([-aLim aLim]); grid on;

sgtitle(sprintf('x and y Components of SHM  (A = %g m, f = %g Hz, \\phi = %g^\\circ)', ...
        A, f, phi_deg));

%% 5. Figure 2: Relating SHM to Uniform Circular Motion
figure('Name', 'SHM as Projection of Uniform Circular Motion', 'NumberTitle', 'off', ...
       'Position', [80 60 1100 800]);
lim = 1.3 * A;

% (a) Circular path with radius and projections at t = 0
subplot(2, 2, 1);
plot(x, y, 'k', 'LineWidth', 1.8); hold on;
plot([0 x(1)], [0 y(1)], 'k--');                                % Radius
plot(x(1), y(1), 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g'); % Point P
plot(x(1), 0, 'bs', 'MarkerFaceColor', 'b');                     % x-projection
plot(0, y(1), 'rs', 'MarkerFaceColor', 'r');                     % y-projection
plot([x(1) x(1)], [0 y(1)], 'b:');                               % Drop to x-axis
plot([0 x(1)], [y(1) y(1)], 'r:');                               % Drop to y-axis
axis([-lim lim -lim lim]); axis square; grid on;
title({'Uniform Circular Motion', 'radius A, angular speed \omega'});
xlabel('x (m)'); ylabel('y (m)');
legend('Circular Path', 'Radius', 'P (t = 0)', 'x-projection', 'y-projection', ...
       'Location', 'southoutside', 'NumColumns', 3);

% (b) Horizontal projection is SHM
subplot(2, 2, 2);
plot(t, x, 'b', 'LineWidth', 1.5);
title({'x-Projection of P (Horizontal SHM)', 'x = A cos(\omega t + \phi)'});
xlabel('Time t (s)'); ylabel('x (m)'); ylim([-lim lim]); grid on;

% (c) Vertical projection is SHM
subplot(2, 2, 3);
plot(t, y, 'r', 'LineWidth', 1.5);
title({'y-Projection of P (Vertical SHM)', 'y = A sin(\omega t + \phi)'});
xlabel('Time t (s)'); ylabel('y (m)'); ylim([-lim lim]); grid on;

% (d) a = -omega^2 * x : the defining condition of SHM
subplot(2, 2, 4);
plot(x, ax, 'b', 'LineWidth', 2); hold on;
plot(y, ay, 'r--', 'LineWidth', 1.5);
title({'Acceleration vs Displacement', 'a = -\omega^2 x  (slope = -\omega^2)'});
xlabel('Displacement (m)'); ylabel('Acceleration (m/s^2)'); grid on;
legend('a_x vs x', 'a_y vs y', 'Location', 'northeast');

sgtitle('SHM is the Projection of Uniform Circular Motion');