
%% PLANAR 3-DOF HUMAN ARM
% Inverse Kinematics

clc;
clear;
close all;

%% Link lengths
L1 = 0.30;
L2 = 0.25;
L3 = 0.10;

%% Desired hand position
x_target = 0.40;
y_target = 0.35;

%% Fix wrist joint angle
q3 = deg2rad(-20);

%% Calculate wrist position target
xw = x_target - L3*cos(0 + q3);
yw = y_target - L3*sin(0 + q3);

% Note: wrist target depends on the final arm
% orientation. We use a chosen end-effector
% orientation below.

%% Choose desired hand orientation
phi = deg2rad(30);

xw = x_target - L3*cos(phi);
yw = y_target - L3*sin(phi);

%% Calculate elbow angle
D = (xw^2 + yw^2 - L1^2 - L2^2) ...
    /(2*L1*L2);

if abs(D) > 1
    error('Target position is unreachable!');
end

% Elbow-down solution
q2 = atan2(sqrt(1-D^2), D);

%% Calculate shoulder angle
q1 = atan2(yw,xw) ...
   - atan2(L2*sin(q2),L1+L2*cos(q2));

%% Calculate wrist angle
q3 = phi - q1 - q2;

%% Display joint angles
fprintf('Shoulder angle = %.2f degrees\n',rad2deg(q1));
fprintf('Elbow angle = %.2f degrees\n',rad2deg(q2));
fprintf('Wrist angle = %.2f degrees\n',rad2deg(q3));

%% Verify using forward kinematics
x_actual = L1*cos(q1) ...
         + L2*cos(q1+q2) ...
         + L3*cos(q1+q2+q3);

y_actual = L1*sin(q1) ...
         + L2*sin(q1+q2) ...
         + L3*sin(q1+q2+q3);

fprintf('\nTarget position: (%.4f, %.4f)\n', ...
    x_target,y_target);

fprintf('Actual position: (%.4f, %.4f)\n', ...
    x_actual,y_actual);

fprintf('Position error = %.10f m\n', ...
    hypot(x_target-x_actual,y_target-y_actual));

%% Plot arm
P0 = [0;0];
P1 = [L1*cos(q1); L1*sin(q1)];
P2 = P1 + [L2*cos(q1+q2); L2*sin(q1+q2)];
P3 = P2 + [L3*cos(phi); L3*sin(phi)];

points = [P0 P1 P2 P3];

figure;
plot(points(1,:),points(2,:),'-o','LineWidth',3);
hold on;
plot(x_target,y_target,'rx','MarkerSize',12,'LineWidth',3);

grid on;
axis equal;
xlabel('X Position (m)');
ylabel('Y Position (m)');
title('Inverse Kinematics - Planar 3-DOF Human Arm');
legend('Arm','Target');