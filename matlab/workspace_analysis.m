
%% PLANAR 3-DOF HUMAN ARM
% Workspace Analysis

clc;
clear;
close all;

%% Link lengths (metres)
L1 = 0.30;
L2 = 0.25;
L3 = 0.10;

%% Joint limits (degrees)
q1_range = -90:5:90;
q2_range = -120:5:120;
q3_range = -90:5:90;

%% Storage for hand positions
X = [];
Y = [];

%% Calculate workspace
for q1_deg = q1_range
    for q2_deg = q2_range
        for q3_deg = q3_range

            % Convert degrees to radians
            q1 = deg2rad(q1_deg);
            q2 = deg2rad(q2_deg);
            q3 = deg2rad(q3_deg);

            % Forward kinematics
            x = L1*cos(q1) ...
              + L2*cos(q1+q2) ...
              + L3*cos(q1+q2+q3);

            y = L1*sin(q1) ...
              + L2*sin(q1+q2) ...
              + L3*sin(q1+q2+q3);

            % Store endpoint
            X(end+1) = x;
            Y(end+1) = y;

        end
    end
end

%% Plot workspace
figure;

scatter(X, Y, 5, 'filled');

grid on;
axis equal;

xlabel('X Position (m)');
ylabel('Y Position (m)');

title('Workspace of Planar 3-DOF Human Arm');

%% Display workspace information
fprintf('Total workspace samples: %d\n', length(X));

fprintf('Minimum X: %.4f m\n', min(X));
fprintf('Maximum X: %.4f m\n', max(X));

fprintf('Minimum Y: %.4f m\n', min(Y));
fprintf('Maximum Y: %.4f m\n', max(Y));
