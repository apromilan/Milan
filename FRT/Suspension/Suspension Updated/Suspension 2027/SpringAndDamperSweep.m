% =========================================================================
% Negyedjármű modell - Futómű hangolási térkép (Tuning Map)
% Fix Motion Ratio (MR) mellett iterálja a rugót és a csillapítást.
% Cél: Látni a beállítások hatását a Ride Frequency-re és a Relatív csillapításra.
% =========================================================================
clear; clc; close all;

%% 1. Fixált Baseline Paraméterek
% Itt add meg az optimalizálóból kapott értékeket!
MR_baseline = 1.1016;                % FIX: Baseline Motion Ratio
params.valtoszam = 175.128;
params.m_SM      = 208;             % [kg] Teljes rugózott tömeg
params.m1        = params.m_SM / 4; % [kg] Negyedjármű rugózott tömeg (52 kg)

fprintf('--- Futómű Hangolási Térkép Generálása ---\n');
fprintf('Fixált Motion Ratio: %.3f\n\n', MR_baseline);

%% 2. Változtatható paraméterek tartománya (Iterációs rács)
% Állítsd be a vizsgálni kívánt tartományokat!
K_spring_min = 100;  K_spring_max = 600;  % [lbs/in] (Rugómerevség)
c_damper_min = 1000; c_damper_max = 5000; % [Ns/m]   (Csillapítási tényező)

% Háló (grid) létrehozása a 3D ábrázoláshoz és mátrixos számításhoz
grid_res = 100; % Felbontás
K_vec = linspace(K_spring_min, K_spring_max, grid_res);
c_vec = linspace(c_damper_min, c_damper_max, grid_res);

[K_grid, c_grid] = meshgrid(K_vec, c_vec);

%% 3. Számítások a teljes iterációs rácsra
% A. Kerékoldali paraméterek kiszámítása a fix MR-rel
K_wheel_s_grid = (K_grid .* params.valtoszam) ./ (MR_baseline^2);
c_wheel_grid   = c_grid ./ (MR_baseline^2);

% B. Ride Frequency [Hz] számítása
% (Figyelem: az f_ride csak a rugótól függ, a csillapítástól nem, 
% így az egyik tengely mentén állandó lesz)
f_ride_grid = (1 / (2 * pi)) .* sqrt(K_wheel_s_grid ./ params.m1);

% C. Kritikus csillapítás és Relatív csillapítás (xi) számítása
c_crit_grid = 2 .* sqrt(K_wheel_s_grid .* params.m1);
xi_grid     = c_wheel_grid ./ c_crit_grid;

%% 4. Eredmények Vizualizációja

% --- 1. Ábra: Relatív csillapítás (\xi) térkép ---
figure('Name', 'Relativ Csillapitas (xi) Terkep', 'Position', [100, 100, 700, 500]);
contourf(K_grid, c_grid, xi_grid, 20, 'LineColor', 'none'); % 20 szintvonal
colorbar;
hold on;
% Cél érték (xi = 0.7) kiemelése piros vonallal
[C, h] = contour(K_grid, c_grid, xi_grid, [0.7 0.7], 'r', 'LineWidth', 3);
clabel(C, h, 'FontSize', 12, 'FontWeight', 'bold', 'Color', 'r');

xlabel('Rugómerevség (K_{spring}) [lbs/in]', 'FontWeight', 'bold');
ylabel('Csillapítás (c_{damper}) [Ns/m]', 'FontWeight', 'bold');
title(sprintf('\\xi (Relatív csillapítás) Térkép (MR = %.3f)', MR_baseline));

% --- 2. Ábra: Ride Frequency térkép ---
figure('Name', 'Ride Frequency Terkep', 'Position', [150, 150, 700, 500]);
% Mivel az f_ride csak K-tól függ, egy 2D-s ábra is elég, de így látványosabb a viszonya a többivel
contourf(K_grid, c_grid, f_ride_grid, 20, 'LineColor', 'none');
colorbar;

xlabel('Rugómerevség (K_{spring}) [lbs/in]', 'FontWeight', 'bold');
ylabel('Csillapítás (c_{damper}) [Ns/m]', 'FontWeight', 'bold');
title(sprintf('Ride Frequency (f_{ride}) [Hz] Térkép (MR = %.3f)', MR_baseline));

% --- 3. Ábra: Kombinált 3D felület ---
figure('Name', '3D Kombinalt Nezet', 'Position', [200, 200, 800, 600]);
surf(K_grid, c_grid, xi_grid, 'EdgeColor', 'none', 'FaceAlpha', 0.8);
colorbar;
hold on; grid on;
% Berajzoljuk az f_ride színezését a másik tengelyre vetítve
xlabel('Rugómerevség (K_{spring}) [lbs/in]', 'FontWeight', 'bold');
ylabel('Csillapítás (c_{damper}) [Ns/m]', 'FontWeight', 'bold');
zlabel('\xi [-]', 'FontWeight', 'bold');
title('Relatív csillapítás 3D felülete a beállítások függvényében');

%% 5. Egyedi "Mi lenne ha?" teszter (Egy konkrét beállítás lekérdezése)
% Ha le akarsz tesztelni egy specifikus beállítást a térképen:
test_K = 188.02;   % Próbaképp vett rugó [lbs/in]
test_c = 2018.06;  % Próbaképp vett csillapító kattintás [Ns/m]

test_K_wheel_s = (test_K * params.valtoszam) / (MR_baseline^2);
test_c_wheel   = test_c / (MR_baseline^2);
test_f_ride    = (1 / (2 * pi)) * sqrt(test_K_wheel_s / params.m1);
test_c_crit    = 2 * sqrt(test_K_wheel_s * params.m1);
test_xi        = test_c_wheel / test_c_crit;

fprintf('--- PRÓBA BEÁLLÍTÁS (Teszteset) ---\n');
fprintf('Teszt Rugó:         %.1f lbs/in\n', test_K);
fprintf('Teszt Csillapítás:  %.1f Ns/m\n', test_c);
fprintf('-----------------------------------\n');
fprintf('Eredmény -> f_ride: %.3f Hz\n', test_f_ride);
fprintf('Eredmény -> xi:     %.4f\n\n', test_xi);