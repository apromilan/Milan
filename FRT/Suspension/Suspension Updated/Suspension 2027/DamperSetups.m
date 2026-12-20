% =========================================================================
% Negyedjármű modell - Első és Hátsó Tengely Teljes Analízise (Kiterjesztett)
% 1. Tengelyenkénti sarki tömegek és Flat-Ride célfrekvenciák (f_ride)
% 2. Fix Motion Ratio (MR_F, MR_R) számítása a választott rugókból
% 3. Target Motion Ratio görbe MR(x_wheel) kiszámítása progresszív kerékmerevségre
% 4. Tengelyenkénti csillapítási mátrix, target xi és A_RMS heatmap analízis
% 5. Optimális beállítások az egyéni target és az A_RMS minimum alapján
% =========================================================================
clear; clc; close all;

%% 1. Baseline Jármű Paraméterek és Tengelyenkénti Bontás
valtoszam = 175.128;         % [N/m / lbs/in] Átváltószám
m_SM      = 208;             % [kg] Teljes rugózott tömeg
x_front   = 0.5;             % [-] Első tengelyre jutó tömegarány (46% első, 54% hátsó)

% Sarki tömegek kiszámítása [kg]
m1_F      = (m_SM * x_front) / 2;          % Első sarki rugózott tömeg
m1_R      = (m_SM * (1 - x_front)) / 2;    % Hátsó sarki rugózott tömeg

m2_F      = 41.8 / 4;        % [kg] Első rugózatlan tömeg
m2_R      = 41.8 / 4;        % [kg] Hátsó rugózatlan tömeg

K_Tire    = 588 * valtoszam; % [N/m] Gumiabroncs merevsége
f_vec     = linspace(0, 50, 500); % Frekvencia tartomány [Hz]

%% 2. A) Flat-Ride Célfrekvenciák és Szükséges Kerékmerevségek
% Flat-ride elv: f_ride_R kb. 10-20%-kal nagyobb, mint f_ride_F
f_ride_F_target = 3.5;      % [Hz] Első tengely cél sajátfrekvenciája
f_ride_R_target = 4;        % [Hz] Hátsó tengely cél sajátfrekvenciája

% Kívánt statikus kerékmerevségek [N/m]
K_wheel_F_target = (2 * pi * f_ride_F_target)^2 * m1_F;
K_wheel_R_target = (2 * pi * f_ride_R_target)^2 * m1_R;

%% 2. B) Fix Motion Ratio (MR) Meghatározása Kiválasztott Rugókkal
% Választott teszt rugómerevségek az első és hátsó tengelyre [lbs/in]
K_spring_F_chosen = 250;     % [lbs/in] Első rugó
K_spring_R_chosen = 200;     % [lbs/in] Hátsó rugó

% Fix MR kiszámítása a kívánt kerékmerevség és a választott rugó alapján:
MR_F_fix = sqrt((K_spring_F_chosen * valtoszam) / K_wheel_F_target);
MR_R_fix = sqrt((K_spring_R_chosen * valtoszam) / K_wheel_R_target);

fprintf('=========================================================================\n');
fprintf('  1. TENGELYENKÉNTI STRUKTURÁLIS ÉS FLAT-RIDE PARAMÉTEREK\n');
fprintf('=========================================================================\n');
fprintf('Első sarki tömeg (m1_F) : %5.3f kg | Cél f_ride: %.3f Hz | K_wheel: %6.3f N/m\n', ...
    m1_F, f_ride_F_target, K_wheel_F_target);
fprintf('Hátsó sarki tömeg (m1_R): %5.3f kg | Cél f_ride: %.3f Hz | K_wheel: %6.3f N/m\n', ...
    m1_R, f_ride_R_target, K_wheel_R_target);
fprintf('-------------------------------------------------------------------------\n');
fprintf('Választott Rugók: Első = %d lbs/in | Hátsó = %d lbs/in\n', K_spring_F_chosen, K_spring_R_chosen);
fprintf('Kiszámított Fix Motion Ratio-k: MR_F = %.3f | MR_R = %.3f\n', MR_F_fix, MR_R_fix);
fprintf('=========================================================================\n\n');

%% 3. Target Motion Ratio Görbe: MR(x_wheel) Előállítása
x_wheel_mm = linspace(-30, 30, 100); 
x_wheel_m  = x_wheel_mm / 1000; % [m]
prog_factor = 150; % Progresszivitás mértéke

K_wheel_F_x = K_wheel_F_target * (1 + prog_factor * (x_wheel_m).^2);
K_wheel_R_x = K_wheel_R_target * (1 + prog_factor * (x_wheel_m).^2);

MR_target_F_x = sqrt((K_spring_F_chosen * valtoszam) ./ K_wheel_F_x);
MR_target_R_x = sqrt((K_spring_R_chosen * valtoszam) ./ K_wheel_R_x);

%% 4. Bemeneti Damper Mátrix és EGYÉNI TARGET XI
K_spring_vec = [150, 175, 200, 225, 250, 270, 300, 325, 350, 375, 400]; % [lbs/in]
num_springs  = length(K_spring_vec);

C_damper_matrix = [
    51081.6, 9940.1, 3916, 1962.9, 1129.1, 601.9;    % Low Speed Rebound (LSR)
    61889.8, 11165.6, 5319.1, 2375.7, 960.1, 944.1;  % Low Speed Compression (LSC)
    2040.3, 1402.4, 1457.8, 1212.2, 569.6, 386.4;    % High Speed Rebound (HSR)
    2253.6, 1929.4, 1659.3, 1029.9, 621.4, 445.1     % High Speed Compression (HSC)
];

regime_names = {
    'Low Speed Rebound (LSR)', ...
    'Low Speed Compression (LSC)', ...
    'High Speed Rebound (HSR)', ...
    'High Speed Compression (HSC)'
};

% Felhasználói Target relatív csillapítások
xi_target = [0.70; 0.50; 0.35; 0.25];

%% 5. Csillapítási Analízis az Első és Hátsó Tengelyre
[xi_act_F, xi_opt_F, f_ride_F_vec, best_click_F_t, best_click_F_a, ARMS_F] = analyze_axle(...
    m1_F, m2_F, MR_F_fix, K_spring_vec, C_damper_matrix, xi_target, K_Tire, f_vec, valtoszam);

[xi_act_R, xi_opt_R, f_ride_R_vec, best_click_R_t, best_click_R_a, ARMS_R] = analyze_axle(...
    m1_R, m2_R, MR_R_fix, K_spring_vec, C_damper_matrix, xi_target, K_Tire, f_vec, valtoszam);

% Eredmények kiíratása
print_axle_results('ELSŐ TENGELY (Front Axle)', m1_F, MR_F_fix, K_spring_vec, f_ride_F_vec, best_click_F_t, best_click_F_a, xi_target, regime_names);
print_axle_results('HÁTSÓ TENGELY (Rear Axle)', m1_R, MR_R_fix, K_spring_vec, f_ride_R_vec, best_click_R_t, best_click_R_a, xi_target, regime_names);

%% 6. ÁBRÁK ELŐÁLLÍTÁSA

% -- PLOT 1: TARGET MOTION RATIO GÖRBÉK --
figure('Name', 'Target Motion Ratio Görbék', 'Position', [100, 100, 900, 450]);
plot(x_wheel_mm, MR_target_F_x, 'b-', 'LineWidth', 2.2, 'DisplayName', sprintf('Első Tengely Target MR (K_{spring}=%d lb/in)', K_spring_F_chosen));
hold on; grid on;
plot(x_wheel_mm, MR_target_R_x, 'r--', 'LineWidth', 2.2, 'DisplayName', sprintf('Hátsó Tengely Target MR (K_{spring}=%d lb/in)', K_spring_R_chosen));
yline(MR_F_fix, 'b:', 'LineWidth', 1.2, 'DisplayName', sprintf('Első Statikus MR = %.3f', MR_F_fix));
yline(MR_R_fix, 'r:', 'LineWidth', 1.2, 'DisplayName', sprintf('Hátsó Statikus MR = %.3f', MR_R_fix));
xlabel('Kerék elmozdulás x_{wheel} [mm]', 'FontWeight', 'bold');
ylabel('Motion Ratio MR(x) [-]', 'FontWeight', 'bold');
title('Cél Motion Ratio Görbék a Progresszív Kerékmerevség Eléréséhez', 'FontWeight', 'bold');
legend('Location', 'northeast');

% -- PLOT 2 & 3: ELSŐ ÉS HÁTSÓ TENGELY CSILLAPÍTÁSI KATTINTÁSOK VS TARGET XI --
plot_damping_comparison('ELSŐ TENGELY Csillapítási Mátrix (MR_F = %.3f)', MR_F_fix, K_spring_vec, f_ride_F_vec, xi_act_F, xi_opt_F, xi_target, regime_names);
plot_damping_comparison('HÁTSÓ TENGELY Csillapítási Mátrix (MR_R = %.3f)', MR_R_fix, K_spring_vec, f_ride_R_vec, xi_act_R, xi_opt_R, xi_target, regime_names);

% -- PLOT 4 & 5: OPTIMUM XI VS RIDE FREQUENCY (ELSŐ ÉS HÁTSÓ) --
plot_optimum_xi('ELSŐ TENGELY: Optimális Relatív Csillapítás vs Ride Frequency', f_ride_F_vec, xi_opt_F, K_spring_vec);
plot_optimum_xi('HÁTSÓ TENGELY: Optimális Relatív Csillapítás vs Ride Frequency', f_ride_R_vec, xi_opt_R, K_spring_vec);

% -- PLOT 6 & 7: A_RMS HEATMAPEK (ELSŐ ÉS HÁTSÓ) --
plot_arms_heatmap('ELSŐ TENGELY: Valós Dinamikus Kerékterhelés (A_{RMS}) Mátrix', ARMS_F, K_spring_vec, regime_names);
plot_arms_heatmap('HÁTSÓ TENGELY: Valós Dinamikus Kerékterhelés (A_{RMS}) Mátrix', ARMS_R, K_spring_vec, regime_names);


% =========================================================================
% FÜGGVÉNYEK A KÓD EGYSZERŰSÍTÉSÉRE ÉS TISZTASÁGÁRA
% =========================================================================

function [xi_actual, xi_opt_Arms, f_ride_vec, best_click_target, best_click_Arms, A_RMS_actual] = analyze_axle(m1, m2, MR, K_spring_vec, C_damper_matrix, xi_target, K_Tire, f_vec, valtoszam)
    num_springs = length(K_spring_vec);
    xi_actual   = zeros(4, 6, num_springs);
    A_RMS_actual= zeros(4, 6, num_springs);
    xi_opt_Arms = zeros(1, num_springs);
    f_ride_vec  = zeros(1, num_springs);
    best_click_target = zeros(4, num_springs);
    best_click_Arms   = zeros(4, num_springs);

    for k = 1:num_springs
        K_sp = K_spring_vec(k);
        K_wheel_s = (K_sp * valtoszam) / (MR^2);
        
        f_ride_vec(k)  = (1 / (2 * pi)) * sqrt(K_wheel_s / m1);
        xi_opt_Arms(k) = calculate_ARMS_optimum(K_wheel_s, m1, m2, K_Tire, f_vec);
        
        c_crit = 2 * sqrt(K_wheel_s * m1);
        
        % Valós xi és A_RMS kiszámítása minden kattintásra
        for row = 1:4
            for col = 1:6
                c_damp = C_damper_matrix(row, col);
                c_wheel = c_damp / (MR^2);
                xi_val = c_wheel / c_crit;
                xi_actual(row, col, k) = xi_val;
                
                A_RMS_actual(row, col, k) = get_ARMS_for_xi(xi_val, K_wheel_s, m1, m2, K_Tire, f_vec);
            end
        end
        
        % Legjobb kattintások keresése (Target alapján és A_RMS minimum alapján)
        for row = 1:4
            xi_row = squeeze(xi_actual(row, :, k));
            [~, col_idx_t] = min(abs(xi_row - xi_target(row)));
            best_click_target(row, k) = col_idx_t;
            
            arms_row = squeeze(A_RMS_actual(row, :, k));
            [~, col_idx_a] = min(arms_row);
            best_click_Arms(row, k) = col_idx_a;
        end
    end
end

function print_axle_results(axle_name, m1, MR, K_spring_vec, f_ride_vec, best_click_t, best_click_a, xi_target, regime_names)
    fprintf('=========================================================================\n');
    fprintf('  OPTIMÁLIS BEÁLLÍTÁSOK: %s (m1=%.3f kg, MR=%.3f)\n', axle_name, m1, MR);
    fprintf('=========================================================================\n');
    for k = 1:length(K_spring_vec)
        fprintf('Rugó: %3d lbs/in | f_ride = %.3f Hz\n', K_spring_vec(k), f_ride_vec(k));
        for row = 1:4
            fprintf('  %-28s -> Target xi: %.3f | Opt. Kattintás (Target): %d. | Opt. Kattintás (A_RMS min): %d.\n', ...
                regime_names{row}, xi_target(row), best_click_t(row, k), best_click_a(row, k));
        end
        fprintf('-------------------------------------------------------------------------\n');
    end
    fprintf('\n');
end

function plot_damping_comparison(title_str, MR_val, K_spring_vec, f_ride_vec, xi_actual, xi_opt_Arms, xi_target, regime_names)
    num_springs = length(K_spring_vec);
    figure('Name', sprintf(title_str, MR_val), 'Position', [50, 50, 1150, 800]);
    colors = lines(num_springs);
    setting_indices = 1:6;

    for row = 1:4
        subplot(2, 2, row);
        hold on; grid on;
        
        p_target = yline(xi_target(row), 'k:', 'LineWidth', 2);
        p_handles = gobjects(1, num_springs + 1);
        legend_entries = cell(1, num_springs + 1);

        for k = 1:num_springs
            xi_act_vec = squeeze(xi_actual(row, :, k));
            p_handles(k) = plot(setting_indices, xi_act_vec, '-o', 'Color', colors(k, :), 'LineWidth', 1.5, 'MarkerFaceColor', colors(k, :));
            yline(xi_opt_Arms(k), '--', 'Color', colors(k, :), 'LineWidth', 0.8, 'HandleVisibility', 'off');
            legend_entries{k} = sprintf('K = %.3f lbs/in (f_{ride} = %.3f Hz)', K_spring_vec(k), f_ride_vec(k));
        end

        p_handles(num_springs + 1) = p_target;
        legend_entries{num_springs + 1} = sprintf('Target \\xi = %.3f', xi_target(row));

        title(regime_names{row}, 'FontWeight', 'bold');
        xlabel('Damper Kattintási Fokozat (1 - 6)', 'FontWeight', 'bold');
        ylabel('Relatív Csillapítás \xi [-]', 'FontWeight', 'bold');
        xticks(1:6); xlim([0.8, 6.2]);

        if row == 1
            legend(p_handles, legend_entries, 'Location', 'northeast', 'FontSize', 7);
        end
    end
    sgtitle(sprintf(title_str, MR_val), 'FontWeight', 'bold', 'FontSize', 12);
end

function plot_optimum_xi(title_str, f_ride_vec, xi_opt_Arms, K_spring_vec)
    figure('Name', title_str, 'Position', [200, 150, 700, 500]);
    plot(f_ride_vec, xi_opt_Arms, '-o', 'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'b');
    grid on;
    xlabel('Ride Frequency f_{ride} [Hz]', 'FontWeight', 'bold', 'FontSize', 11);
    ylabel('Optimum \xi (Minimum A_{RMS}) [-]', 'FontWeight', 'bold', 'FontSize', 11);
    title(title_str, 'FontWeight', 'bold', 'FontSize', 12);
    for k = 1:length(K_spring_vec)
        text(f_ride_vec(k) + 0.05, xi_opt_Arms(k), sprintf('%.3f lb/in', K_spring_vec(k)), 'FontSize', 9);
    end
end

function plot_arms_heatmap(title_str, A_RMS_actual, K_spring_vec, regime_names)
    figure('Name', title_str, 'Position', [100, 100, 1200, 800]);
    for row = 1:4
        subplot(2, 2, row);
        matrix_to_plot = squeeze(A_RMS_actual(row, :, :))'; 
        h = heatmap(string(1:6), string(K_spring_vec), matrix_to_plot);
        h.Title = sprintf('%s A_{RMS} [N]', regime_names{row});
        h.XLabel = 'Damper Állítás (1-6 kattintás)';
        h.YLabel = 'Rugómerevség [lbs/in]';
        h.Colormap = parula;
    end
    sgtitle(title_str, 'FontWeight', 'bold', 'FontSize', 12);
end

function xi_at_min = calculate_ARMS_optimum(K_wheel_s, m1, m2, K_Tire, f)
    xi_grid = linspace(0.1, 1.5, 80);
    A_RMS_vec = zeros(size(xi_grid));
    for i = 1:length(xi_grid)
        A_RMS_vec(i) = get_ARMS_for_xi(xi_grid(i), K_wheel_s, m1, m2, K_Tire, f);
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

function Arms = get_ARMS_for_xi(xi, K_wheel_s, m1, m2, K_Tire, f)
    w = 2 * pi * f;
    c_crit = 2 * sqrt(K_wheel_s * m1);
    c_wheel = xi * c_crit;
    
    M = [m1, 0; 0, m2];
    C_mat = [c_wheel, -c_wheel; -c_wheel, c_wheel];
    K_mat = [K_wheel_s, -K_wheel_s; -K_wheel_s, K_wheel_s + K_Tire];
    F_vec = [0; K_Tire];
    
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
    Arms = sqrt((1/50) * integral_val);
end