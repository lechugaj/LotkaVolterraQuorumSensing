%% LV and LVQS scatter plot
% This file plots Fig. 6 of the manuscript.
% Takes data from Figure 2a which is contained in 'figure2a_data.csv'
% Number of survivors are labeled with -S and Shannon Index with -D
% LV dynamics and LVQS dynamics are labeled with LV and LVQS
% Identifies points of S and D that are above, in and below the identity in
% the scatter plot

% Read data
csvFile='figure2a_data.csv';
d = readtable(csvFile);
identifiers = d(:,{'Identifiers'});
identifiers = table2cell(identifiers);
data = d(:,{'Values'});
data = table2array(data);

% Identify S in the LV and LVQS models
mask = ismember(identifiers,{'LV-S'});
LV = data(mask);

mask = ismember(identifiers,{'LVQS-S'});
LVQS = data(mask);

% Classify points above, in and below the diagonal
S_data = [LV, LVQS];
above = LVQS>LV;
below = LVQS<LV;
equal = LVQS == LV;

% Count the number of points in each position 
num_above_S = sum(above);
num_below_S = sum(below);
num_equal_S = sum(equal);

% Plot
figure;
scatter(LV(above),LVQS(above), 'k', 'DisplayName', ...
    sprintf('%.1f%% points above',num_above_S/50)); hold on;
scatter(LV(equal),LVQS(equal), 'square', 'DisplayName', ...
    sprintf('%.1f%% equal points',num_equal_S/50)); hold on;
scatter(LV(below),LVQS(below), 'diamond', 'b', 'DisplayName', ...
    sprintf('%.1f%% points below',num_below_S/50)); hold on;
plot(LV,LV,'r-', 'DisplayName', 'Identity', 'LineWidth', 1.5);
hold off;

legend('show')
legend boxoff
xlabel('S-LV')
ylabel('S-LVQS')

% Identify D in the LV and LVQS models
mask = ismember(identifiers,{'LV-D'});
LV = data(mask);

mask = ismember(identifiers,{'LVQS-D'});
LVQS = data(mask);

D_data = [LV, LVQS];

% Classify points above, in and below the diagonal
above = LVQS>LV;
below = LVQS<LV;
equal = LVQS == LV;

% Count the number of points in each position 
num_above_D = sum(above);
num_below_D = sum(below);
num_equal_D = sum(equal);

% Plot
figure;
scatter(LV(above),LVQS(above), 'k', 'DisplayName', ...
    sprintf('%.1f%% points above',num_above_D/50)); hold on;
scatter(LV(equal),LVQS(equal), 'square', 'DisplayName', ...
    sprintf('%.1f%% equal points',num_equal_D/50)); hold on;
scatter(LV(below),LVQS(below), 'diamond', 'b', 'DisplayName', ...
    sprintf('%.1f%% points below',num_below_D/50)); hold on;
plot(LV,LV,'r-', 'DisplayName', 'Identity', 'LineWidth', 1.5);
hold off;

xlabel('D-LV')
ylabel('D-LVQS')
legend('show')
legend boxoff
xlabel('D-LV')
ylabel('D-LVQS')
