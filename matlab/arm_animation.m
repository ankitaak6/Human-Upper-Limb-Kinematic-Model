
%% PLANAR 3-DOF HUMAN UPPER LIMB
% MATLAB Kinematic Animation
% Shoulder - Elbow - Wrist

clc;
clear;
close all;

%% 1. Link lengths (metres)
L1 = 0.30;   % Upper arm
L2 = 0.25;   % Forearm
L3 = 0.10;   % Hand / palm

%% 2. Animation time
t = linspace(0, 10, 200);

%% 3. Storage for hand trajectory
hand_x = zeros(1, length(t));
hand_y = zeros(1, length(t));

%% 4. Create figure and axes
figure('Color', 'w');

ax = axes;
hold(ax, 'on');

axis(ax, 'equal');
xlim(ax, [-0.8 0.8]);
ylim(ax, [-0.8 0.8]);

grid(ax, 'on');

xlabel(ax, 'X Position (m)');
ylabel(ax, 'Y Position (m)');

title(ax, 'Planar 3-DOF Human Upper Limb Animation');

%% 5. Create graphical objects only once

% Robotic arm: links and joints
hArm = plot(ax, nan, nan, '-o', ...
    'LineWidth', 4, ...
    'MarkerSize', 8);

% Hand endpoint trajectory
hTrajectory = plot(ax, nan, nan, '--', ...
    'LineWidth', 1.2);

% Joint labels
tShoulder = text(ax, 0, 0, ' Shoulder');
tElbow = text(ax, 0, 0, ' Elbow');
tWrist = text(ax, 0, 0, ' Wrist');
tHand = text(ax, 0, 0, ' Hand');

%% 6. Animation loop
for k = 1:length(t)

    % Joint angle profiles (degrees)
    q1_deg = 30 + 35*sin(0.6*t(k));
    q2_deg = 45 + 30*sin(0.8*t(k));
    q3_deg = -20 + 20*sin(1.0*t(k));

    % Convert degrees to radians
    q1 = deg2rad(q1_deg);
    q2 = deg2rad(q2_deg);
    q3 = deg2rad(q3_deg);

    %% 7. Calculate joint positions

    % Shoulder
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

    %% 8. Store hand trajectory
    hand_x(k) = x3;
    hand_y(k) = y3;

    %% 9. Update arm drawing
    set(hArm, ...
        'XData', [x0 x1 x2 x3], ...
        'YData', [y0 y1 y2 y3]);

    %% 10. Update hand trajectory
    set(hTrajectory, ...
        'XData', hand_x(1:k), ...
        'YData', hand_y(1:k));

    %% 11. Update joint labels
    set(tShoulder, 'Position', [x0+0.015 y0+0.015 0]);
    set(tElbow, 'Position', [x1+0.015 y1+0.015 0]);
    set(tWrist, 'Position', [x2+0.015 y2+0.015 0]);
    set(tHand, 'Position', [x3+0.015 y3+0.015 0]);

    %% 12. Display current joint angles
    title(ax, sprintf( ...
        '3-DOF Arm Animation | q1 = %.1f, q2 = %.1f, q3 = %.1f deg', ...
        q1_deg, q2_deg, q3_deg));

    %% 13. Update animation
    drawnow;
    pause(0.02);

end

%% 14. Display final hand position
fprintf('\nFinal Hand Position:\n');
fprintf('X = %.4f m\n', hand_x(end));
fprintf('Y = %.4f m\n', hand_y(end));

fprintf('\nAnimation completed successfully.\n');
