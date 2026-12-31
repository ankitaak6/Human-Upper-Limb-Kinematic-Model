
%% PLANAR 3-DOF HUMAN ARM
% DH Parameter Based Forward Kinematics

clc;
clear;
close all;

%% 1. Link lengths

L1 = 0.30;
L2 = 0.25;
L3 = 0.10;

%% 2. Joint angles

q_deg = [30 45 -20];

q = deg2rad(q_deg);

%% 3. DH parameters

a = [L1 L2 L3];
alpha = [0 0 0];
d = [0 0 0];

%% 4. Construct individual DH matrices

A = cell(1,3);

for i = 1:3

    theta = q(i);

    A{i} = [cos(theta), -sin(theta)*cos(alpha(i)), ...
            sin(theta)*sin(alpha(i)), a(i)*cos(theta);

            sin(theta), cos(theta)*cos(alpha(i)), ...
            -cos(theta)*sin(alpha(i)), a(i)*sin(theta);

            0, sin(alpha(i)), cos(alpha(i)), d(i);

            0, 0, 0, 1];

end

%% 5. Calculate overall transformation

T01 = A{1};

T02 = A{1} * A{2};

T03 = A{1} * A{2} * A{3};

%% 6. Extract joint positions

P0 = [0; 0; 0];

P1 = T01(1:3,4);

P2 = T02(1:3,4);

P3 = T03(1:3,4);

%% 7. Display results

disp('Transformation T01:');
disp(T01);

disp('Transformation T02:');
disp(T02);

disp('Final transformation T03:');
disp(T03);

fprintf('Hand X = %.6f m\n', P3(1));
fprintf('Hand Y = %.6f m\n', P3(2));

%% 8. Plot the arm

points = [P0 P1 P2 P3];

figure;

plot(points(1,:), points(2,:), '-o', ...
    'LineWidth', 3, 'MarkerSize', 9);

grid on;
axis equal;

xlabel('X Position (m)');
ylabel('Y Position (m)');

title('Planar 3-DOF Human Arm - DH Model');

legend('Arm Links');

xlim([-0.8 0.8]);
ylim([-0.8 0.8]);


% Compare with geometric FK

x_geometric = L1*cos(q(1)) + ...
    L2*cos(q(1)+q(2)) + ...
    L3*cos(sum(q));

y_geometric = L1*sin(q(1)) + ...
    L2*sin(q(1)+q(2)) + ...
    L3*sin(sum(q));

error_position = norm( ...
    [P3(1); P3(2)] - ...
    [x_geometric; y_geometric]);

fprintf('FK validation error = %.12f m\n', ...
    error_position);