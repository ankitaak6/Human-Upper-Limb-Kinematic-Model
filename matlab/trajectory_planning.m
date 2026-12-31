
%% PLANAR 3-DOF HUMAN ARM
% Cartesian Trajectory Planning using IK

clc;
clear;
close all;

%% Link lengths
L1 = 0.30;
L2 = 0.25;
L3 = 0.10;

%% Fixed hand orientation
phi = deg2rad(30);

%% Starting and ending hand positions
start_point = [0.40; 0.25];
end_point   = [0.35; 0.40];

%% Number of trajectory points
N = 100;

%% Generate straight-line trajectory
x_path = linspace(start_point(1),end_point(1),N);
y_path = linspace(start_point(2),end_point(2),N);

%% Storage
q1_all = zeros(1,N);
q2_all = zeros(1,N);
q3_all = zeros(1,N);

%% Inverse kinematics for every point
for k = 1:N

    xw = x_path(k) - L3*cos(phi);
    yw = y_path(k) - L3*sin(phi);

    D = (xw^2 + yw^2 - L1^2 - L2^2) ...
        /(2*L1*L2);

    if abs(D) > 1
        error('Trajectory contains an unreachable point');
    end

    % Elbow-down configuration
    q2 = atan2(sqrt(1-D^2),D);

    q1 = atan2(yw,xw) ...
        - atan2(L2*sin(q2),L1+L2*cos(q2));

    q3 = phi-q1-q2;

    q1_all(k) = q1;
    q2_all(k) = q2;
    q3_all(k) = q3;

end

%% Plot planned Cartesian trajectory
figure;

plot(x_path,y_path,'b--','LineWidth',2);
hold on;

plot(start_point(1),start_point(2),'go', ...
    'MarkerSize',9,'LineWidth',2);

plot(end_point(1),end_point(2),'ro', ...
    'MarkerSize',9,'LineWidth',2);

grid on;
axis equal;

xlabel('X Position (m)');
ylabel('Y Position (m)');
title('Cartesian Trajectory of Human Arm Hand');

legend('Planned path','Start','End');

%% Plot joint trajectories
figure;

plot(rad2deg(q1_all),'LineWidth',1.5);
hold on;
plot(rad2deg(q2_all),'LineWidth',1.5);
plot(rad2deg(q3_all),'LineWidth',1.5);

grid on;
xlabel('Trajectory Sample');
ylabel('Joint Angle (degrees)');
title('Joint Angle Trajectories');

legend('Shoulder','Elbow','Wrist');
