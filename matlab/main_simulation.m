
%% PLANAR 3-DOF HUMAN UPPER LIMB
% Final Integrated MATLAB Simulation
% Forward Kinematics, Visualisation and Animation

clc;
clear;
close all;

%% 1. Link lengths (metres)
L1 = 0.25;   % Upper arm
L2 = 0.20;   % Forearm
L3 = 0.10;   % Hand / palm

%% 2. Initial and final joint angles (degrees)
initial_angles = [45 45 -90];
final_angles   = [30 45 60];

%% 3. Calculate initial configuration
theta1 = initial_angles(1);
theta2 = initial_angles(2);
theta3 = initial_angles(3);

phi1 = theta1;
phi2 = theta1 + theta2;
phi3 = theta1 + theta2 + theta3;

% Initial joint positions
x0 = 0;
y0 = 0;

x1 = L1*cosd(phi1);
y1 = L1*sind(phi1);

x2 = x1 + L2*cosd(phi2);
y2 = y1 + L2*sind(phi2);

x3 = x2 + L3*cosd(phi3);
y3 = y2 + L3*sind(phi3);

%% 4. Display initial forward kinematics
fprintf('INITIAL CONFIGURATION\n');

fprintf('Hand X = %.4f m\n', x3);
fprintf('Hand Y = %.4f m\n', y3);
fprintf('Hand Orientation = %.2f degrees\n', phi3);

%% 5. Animation setup
steps = 100;

figure('Color','w');

hold on;
grid on;
axis equal;

xlim([-0.7 0.7]);
ylim([-0.7 0.7]);

xlabel('X Position (m)');
ylabel('Y Position (m)');

title('Planar 3-DOF Human Upper Limb Simulation');

% Create arm plot
hArm = plot(nan,nan,'-o', ...
    'LineWidth',3,'MarkerSize',8);

% Create hand trajectory plot
hTrajectory = plot(nan,nan,'--', ...
    'LineWidth',1.2);

% Create joint labels
hShoulder = text(0,0,' Shoulder');
hElbow = text(0,0,' Elbow');
hWrist = text(0,0,' Wrist');
hHand = text(0,0,' Hand');

%% 6. Store hand trajectory
hand_x = zeros(1,steps);
hand_y = zeros(1,steps);

%% 7. Animate the arm
for i = 1:steps

    % Interpolate joint angles
    angles = initial_angles + ...
        (final_angles-initial_angles)*(i-1)/(steps-1);

    theta1 = angles(1);
    theta2 = angles(2);
    theta3 = angles(3);

    % Cumulative joint angles
    phi1 = theta1;
    phi2 = theta1 + theta2;
    phi3 = theta1 + theta2 + theta3;

    % Calculate joint positions
    x0 = 0;
    y0 = 0;

    x1 = L1*cosd(phi1);
    y1 = L1*sind(phi1);

    x2 = x1 + L2*cosd(phi2);
    y2 = y1 + L2*sind(phi2);

    x3 = x2 + L3*cosd(phi3);
    y3 = y2 + L3*sind(phi3);

    % Store hand position
    hand_x(i) = x3;
    hand_y(i) = y3;

    % Update arm
    set(hArm, ...
        'XData',[x0 x1 x2 x3], ...
        'YData',[y0 y1 y2 y3]);

    % Update hand trajectory
    set(hTrajectory, ...
        'XData',hand_x(1:i), ...
        'YData',hand_y(1:i));

    % Update joint labels
    set(hShoulder,'Position',[x0+0.01 y0+0.01 0]);
    set(hElbow,'Position',[x1+0.01 y1+0.01 0]);
    set(hWrist,'Position',[x2+0.01 y2+0.01 0]);
    set(hHand,'Position',[x3+0.01 y3+0.01 0]);

    % Display current angles
    title(sprintf( ...
        '3-DOF Human Upper Limb | q1=%.1f, q2=%.1f, q3=%.1f deg', ...
        theta1,theta2,theta3));

    drawnow;
    pause(0.02);

end

%% 8. Display final forward kinematics
fprintf('\nFINAL CONFIGURATION\n');

fprintf('Hand X = %.4f m\n',hand_x(end));
fprintf('Hand Y = %.4f m\n',hand_y(end));
fprintf('Hand Orientation = %.2f degrees\n', ...
    sum(final_angles));

fprintf('\nSimulation completed successfully.\n');
