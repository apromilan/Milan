clc
clear all
close all



MR = linspace(0.5, 2, 12);
MR_length = length(MR);
valtoszam = 175.127;
K_s_original = [125, 150, 175, 200, 225, 250, 275, 300, 325, 350, 375, 400, 425, 450, 475, 500]; % Eredeti értékek megtartása a legendhez
K_s = valtoszam * K_s_original;
K_t = 588 * valtoszam;
sm_mass = 208;

K_s_length = length(K_s);
K_wheel_s = zeros(MR_length, K_s_length);

% f_ride mátrix előzetes lefoglalása a memóriában (sor: K_s, oszlop: MR)
f_ride = zeros(K_s_length, MR_length); 

% ARB esetén
for i = 1:MR_length
    for j = 1:K_s_length
        K_wheel_s(i, j) = K_s(j) / MR(i)^2;
        K_ride = (K_t*K_wheel_s(i, j)) / (K_t+K_wheel_s(i, j)); % ez lesz a totál merevsége a tengelynek

        % Frequencies (indexelés és zárójel javítva)
        f_ride(j, i) = (1/(2*pi)) * sqrt(K_ride*4/sm_mass);
    end
end

%% Target Frequency

% Ábrázolás
figure('Position', [100, 100, 900, 600], 'WindowState','maximized');
set(gca, 'FontSize', 14);
hold on;
for j = 1:K_s_length
    plot(MR, f_ride(j, :), 'LineWidth', 1.5, 'DisplayName', ['K_s = ', num2str(K_s_original(j)), ' lbs/in']); % K_s_original használata
end

xlabel('Motion Ratio (MR)', 'FontSize',18);
ylabel('Ride Frequency (Hz)', 'FontSize',18);
title('Ride Frequency vs Motion Ratio with Different Spring Stiffnesses', 'FontSize',26);
legend('Location', 'eastoutside');
grid on;
hold off;

%% Damping Coefficient On The Wheel

% c = 
