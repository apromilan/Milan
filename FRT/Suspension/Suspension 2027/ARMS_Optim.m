% =========================================================================
% Negyedjármű modell fmincon Optimalizáló (Kombinált 10 & 11)
% Cél: Ride Frequency (f_ride) MAXIMÁLÁSA
% Kényszer: min(A_RMS) helye = 0.7 ÉS az aktuális xi = 0.7
% Optimalizált változók: [MR, K_spring_lbs, c_damper_Ns_m]
% =========================================================================
clear; clc; close all;

%% 1. Globális / Fix paraméterek
params.valtoszam = 175.128;
params.m_SM      = 208;             % [kg] Teljes rugózott tömeg
params.m_NSM     = 41.8 / 4;        % [kg] Rugózatlan tömeg
params.m1        = params.m_SM / 4; % [kg] Negyedjármű rugózott tömeg
params.m2        = params.m_NSM;    % [kg] Rugózatlan tömeg
params.K_Tire    = 588 * params.valtoszam; % [N/m] Gumiabroncs merevsége
params.f         = linspace(0, 50, 500);    % [Hz]

%% 2. Optimalizálási beállítások
% Kezdőértékek x0 = [MR, K_spring_lbs, c_damper]
x0 = [1.0, 300, 2000]; 

% Alsó és felső korlátok (LB, UB)
lb = [0.5, 100, 500];     % MR min, K_spring min, c_damper min [Ns/m]
ub = [1.5, 2000, 10000];  % MR max, K_spring max, c_damper max [Ns/m]

A = []; b = []; Aeq = []; beq = [];
options = optimoptions('fmincon', ...
    'Display', 'iter-detailed', ...
    'Algorithm', 'sqp', ...
    'StepTolerance', 1e-6, ...
    'OptimalityTolerance', 1e-5, ...
    'ConstraintTolerance', 1e-3);

fprintf('--- Optimalizálás indítása (MR, K_spring, c_damper iterálása) ---\n');

[x_opt, fval, exitflag, output] = fmincon(...
    @(x) objectiveFun(x, params), ...
    x0, A, b, Aeq, beq, lb, ub, ...
    @(x) nonLinearConstraint(x, params), ...
    options);

%% 3. Eredmények kiértékelése
MR_opt = x_opt(1);
K_spring_opt = x_opt(2);
c_damper_opt = x_opt(3);

K_wheel_s_opt = (K_spring_opt * params.valtoszam) / (MR_opt^2);
c_wheel_opt = c_damper_opt / (MR_opt^2);
c_crit_opt = 2 * sqrt(K_wheel_s_opt * params.m1);
xi_actual_opt = c_wheel_opt / c_crit_opt;

f_ride_opt = (1 / (2 * pi)) * sqrt(K_wheel_s_opt / params.m1);

fprintf('\n=== OPTIMÁLIS EREDMÉNYEK ===\n');
fprintf('Maximális Ride Frequency:  %.3f Hz\n', f_ride_opt);
fprintf('Optimum Motion Ratio (MR): %.4f\n', MR_opt);
fprintf('Optimum Rugómerevség:      %.2f lbs/in (%.2f N/m)\n', K_spring_opt, K_spring_opt * params.valtoszam);
fprintf('Optimum Csillapítás (c):   %.2f Ns/m\n', c_damper_opt);
fprintf('Tényleges xi érték:        %.4f\n', xi_actual_opt);

%% 4. Ellenőrző ábrázolás
xi_grid = linspace(0.1, 1.2, 100);
[A_RMS_vec, xi_opt_curve_min] = calculate_ARMS_curve(K_wheel_s_opt, params, xi_grid);

fprintf('A görbe minimumhelye (xi): %.4f (Cél: 0.7000)\n', xi_opt_curve_min);

figure('Name', 'Optimalizált A_RMS - Relatív csillapítás görbe', 'Position', [100, 100, 800, 500]);
plot(xi_grid, A_RMS_vec, '-b', 'LineWidth', 2); hold on; grid on;
xline(0.7, '--r', '\xi_{cél} = 0.7', 'LineWidth', 1.5);
plot(xi_opt_curve_min, min(A_RMS_vec), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');

% Tényleges aktuális csillapítás helyének bejelölése (a sikeres kényszer miatt fedi a minimumot)
y_actual = interp1(xi_grid, A_RMS_vec, xi_actual_opt, 'spline');
plot(xi_actual_opt, y_actual, 'g*', 'MarkerSize', 12, 'LineWidth', 2);

xlabel('\xi [-]', 'FontWeight', 'bold');
ylabel('A_{RMS}', 'FontWeight', 'bold');
title(sprintf('Optimalizált eredmény (f_{ride} = %.2f Hz, MR = %.3f, c = %.0f Ns/m)', f_ride_opt, MR_opt, c_damper_opt));
legend('A_{RMS}(\xi)', 'Cél (\xi=0.7)', 'Görbe minimuma', 'Ténylegesen beállított \xi', 'Location', 'northeast');

% =========================================================================
% HELPER FÜGGVÉNYEK
% =========================================================================

%% Célfüggvény: Ride Frequency MAXIMÁLÁSA
function cost = objectiveFun(x, params)
    MR = x(1);
    K_spring_lbs = x(2);
    
    K_wheel_s = (K_spring_lbs * params.valtoszam) / (MR^2);
    f_ride = (1 / (2 * pi)) * sqrt(K_wheel_s / params.m1);
    
    cost = -f_ride; % Maximalizálás = negatív érték minimalizálása
end

%% Nemlineáris Kényszerfüggvény
function [c, ceq] = nonLinearConstraint(x, params)
    c = []; 
    
    MR = x(1);
    K_spring_lbs = x(2);
    c_damper = x(3);
    
    K_wheel_s = (K_spring_lbs * params.valtoszam) / (MR^2);
    c_wheel = c_damper / (MR^2);
    c_crit = 2 * sqrt(K_wheel_s * params.m1);
    
    xi_actual = c_wheel / c_crit;
    
    % Rendszer-karakterisztika minimumának megkeresése
    xi_grid = linspace(0.2, 1.2, 80); 
    [~, xi_at_min] = calculate_ARMS_curve(K_wheel_s, params, xi_grid);
    
    % Egyenlőségi kényszerek
    ceq(1) = xi_actual - 0.7; % Az iterált 'c' alapján a rendszer fizikai csillapítása 0.7 legyen
    ceq(2) = xi_at_min - 0.7; % Az A_RMS görbe lokális minimuma pontosan a 0.7-es pontra essen
end

%% A_RMS(xi) görbe számítása az egyenletek validált felépítésével
function [A_RMS_vec, xi_at_min] = calculate_ARMS_curve(K_wheel_s, params, xi_grid)
    m1 = params.m1;
    m2 = params.m2;
    K_Tire = params.K_Tire;
    f = params.f;
    w = 2 * pi * f;
    
    c_crit = 2 * sqrt(K_wheel_s * m1);
    
    M = [m1, 0; 0, m2];
    K_mat = [K_wheel_s, -K_wheel_s; -K_wheel_s, K_wheel_s + K_Tire];
    F_vec = [0; K_Tire];
    
    A_RMS_vec = zeros(size(xi_grid));
    
    for i = 1:length(xi_grid)
        xi = xi_grid(i);
        c_wheel = xi * c_crit;
        
        C_mat = [c_wheel, -c_wheel; -c_wheel, c_wheel];
        A_f = zeros(size(f));
        
        for j = 1:length(f)
            omega = w(j);
            H_inv = -omega^2 * M + 1i * omega * C_mat + K_mat;
            
            if omega == 0
                Z = K_mat \ F_vec;
            else
                Z = H_inv \ F_vec;
            end
            
            Z_NSM_val = Z(2);
            G_jw = K_Tire * (Z_NSM_val - 1);
            A_f(j) = abs(G_jw);
        end
        
        integral_val = trapz(f, A_f.^2);
        A_RMS_vec(i) = sqrt((1/50) * integral_val);
    end
    
    [~, min_idx] = min(A_RMS_vec);
    
    if min_idx > 1 && min_idx < length(xi_grid)
        xi_sub = xi_grid(min_idx-1 : min_idx+1);
        y_sub  = A_RMS_vec(min_idx-1 : min_idx+1);
        p = polyfit(xi_sub, y_sub, 2);
        
        if p(1) > 0
            xi_at_min = -p(2) / (2 * p(1));
        else
            xi_at_min = xi_grid(min_idx);
        end
    else
        xi_at_min = xi_grid(min_idx);
    end
end