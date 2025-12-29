clc;
clear;

disp("INTELLIGENT TIME SERIES FORECASTING SYSTEM");
disp("------------------------------------------");

% --- USER INPUT ---
n = input("How many data points do you want to enter? ");

ts = zeros(1, n);
for i = 1:n
    ts(i) = input(["Enter value ", num2str(i), ": "]);
end

disp("All data points entered successfully.");

futureSteps = input("How many future steps do you want to forecast? ");

% --- FORECAST ---
forecastedValues = forecastData(ts, futureSteps);

% --- FORCE GRAPH WINDOW ---
figure(1);
clf;
plot(1:length(ts), ts, 'b-o', 'LineWidth', 2);
hold on;
plot(length(ts)+1:length(ts)+futureSteps, forecastedValues, 'r-o', 'LineWidth', 2);
legend("Original Data", "Forecast");
title("Student Performance Forecast");
xlabel("Time");
ylabel("Score");
grid on;

drawnow;   % <<< ÇOK ÖNEMLİ
pause(0.1);

disp("GRAPH DISPLAYED SUCCESSFULLY");
