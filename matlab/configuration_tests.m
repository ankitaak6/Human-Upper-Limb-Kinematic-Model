
%% PLANAR 3-DOF HUMAN UPPER LIMB
% Joint Configuration Experiments

clc;
clear;
close all;

%% Link lengths (metres)
L1 = 0.30;
L2 = 0.25;
L3 = 0.10;

%% Define different joint configurations (degrees)
configurations = [
     45    45   -90;
     30    45    60;
      0     0     0;
     60   -30    15
];

number_of_cases = size(configurations, 1);

%% Storage for results
X = zeros(number_of_cases, 1);
Y = zeros(number_of_cases, 1);
Orientation = zeros(number_of_cases, 1);

%% Create figure
fig = figure('Color', 'w');

%% Test each configuration
for i = 1:number_of_cases

    % Read joint angles
    theta1 = configurations(i, 1);
    theta2 = configurations(i, 2);
    theta3 = configurations(i, 3);

    % Calculate cumulative angles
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

    % Store end-effector results
    X(i) = x3;
    Y(i) = y3;
    Orientation(i) = phi3;

    % Plot configuration
    subplot(2, 2, i);

    plot([x0 x1 x2 x3], [y0 y1 y2 y3], ...
        '-o', 'LineWidth', 3, 'MarkerSize', 7);

    hold on;

    plot(x3, y3, 'r*', 'MarkerSize', 10);

    grid on;
    axis equal;

    xlim([-0.7 0.7]);
    ylim([-0.7 0.7]);

    xlabel('X Position (m)');
    ylabel('Y Position (m)');

    title(sprintf('Configuration %d', i));

end

sgtitle('Joint Configuration Comparison');

%% Display results table
Configuration = (1:number_of_cases)';

Results = table(Configuration, ...
    configurations(:,1), ...
    configurations(:,2), ...
    configurations(:,3), ...
    X, Y, Orientation, ...
    'VariableNames', {'Case','Theta1_deg','Theta2_deg', ...
    'Theta3_deg','X_m','Y_m','Orientation_deg'});

disp('JOINT CONFIGURATION EXPERIMENT RESULTS');
disp(Results);

%% Save results and figure in project folders
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);

resultsFolder = fullfile(projectFolder, 'results');
figuresFolder = fullfile(projectFolder, 'figures');

if ~exist(resultsFolder, 'dir')
    mkdir(resultsFolder);
end

if ~exist(figuresFolder, 'dir')
    mkdir(figuresFolder);
end

writetable(Results, ...
    fullfile(resultsFolder, 'configuration_results.csv'));

exportgraphics(fig, ...
    fullfile(figuresFolder, 'configuration_comparison.png'), ...
    'Resolution', 300);

fprintf('\nConfiguration experiments completed.\n');
