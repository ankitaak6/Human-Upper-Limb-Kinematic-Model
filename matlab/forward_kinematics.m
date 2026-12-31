
%% PLANAR 3-DOF HUMAN UPPER-LIMB MODEL
% Project: Kinematic Modelling and MATLAB Simulation
% Description: Forward kinematics of a simplified human arm

clc;
clear;
close all;

%% 1. Define link lengths (metres)

L1 = 0.30;  % Upper arm
L2 = 0.25;  % Forearm
L3 = 0.10;  % Hand

%% 2. Define joint angles (degrees)

q1_deg = 30; 
q2_deg = 45;
q3_deg = -20;

%% 3. Convert degrees into radians

q1 = deg2rad(q1_deg);
q2 = deg2rad(q2_deg);
q3 = deg2rad(q3_deg);

%% 4. Calculate joint positions using FK

% Shoulder (origin)
x0 = 0;
y0 = 0;

% Elbow
x1 = L1*cos(q1);
y1 = L1*sin(q1);

% Wrist
x2 = x1 + L2*cos(q1 + q2);
y2 = y1 + L2*sin(q1 + q2);

% Hand endpoint
x3 = x2 + L3*cos(q1 + q2 + q3);
y3 = y2 + L3*sin(q1 + q2 + q3);

%% 5. Display results

fprintf('PLANAR 3-DOF HUMAN ARM\n');

fprintf('Shoulder: X = %.4f, Y = %.4f m\n', x0, y0);
fprintf('Elbow:    X = %.4f, Y = %.4f m\n', x1, y1);
fprintf('Wrist:    X = %.4f, Y = %.4f m\n', x2, y2);
fprintf('Hand:     X = %.4f, Y = %.4f m\n', x3, y3);

%% 6. Plot the robotic arm

figure;

plot([x0 x1 x2 x3], ...
     [y0 y1 y2 y3], ...
     '-o', 'LineWidth', 3, 'MarkerSize', 8);

grid on;
axis equal;

xlabel('X Position (m)');
ylabel('Y Position (m)');

title('Planar 3-DOF Human Upper-Limb Model');

legend('Arm Links', 'Location', 'best');

xlim([-0.8 0.8]);
ylim([-0.8 0.8]);
