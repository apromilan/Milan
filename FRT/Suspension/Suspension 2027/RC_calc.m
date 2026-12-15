%% FORMULA STUDENT - GEOMETRIC LOAD TRANSFER & ROLL AXIS SWEEP (Frissített - RC Szűrővel)
clear; clc; close all;

%% 1. JÁRMŰ ÉS GEOMETRIAI PARAMÉTEREK
m_total = 254.0;            % Teljes tömeg (autó + pilóta) [kg]
distrF  = 0.5;              % Első tengelyre eső tömegarány (50%) [-]
m_SM    = 212.67;           % Rugózott tömeg [kg]

L       = 1.54;             % Tengelytáv [m]
a       = L * (1 - distrF); % CoG távolsága az első tengelytől [m]
b       = L * distrF;       % CoG távolsága a hátsó tengelytől [m]
T_F     = 1.20;             % Első nyomtáv [m]
T_R     = 1.20;             % Hátsó nyomtáv [m]

a_lat_g = 2.5;              % Cél oldalgyorsulás [G]
g       = 9.81;             % Gravitációs gyorsulás [m/s^2]
a_lat   = a_lat_g * g; 

% --- FIX SÚLYPONT MAGASSÁGOK ---
h_CG_SM = 0.29058;            % Rugózott tömeg CoG magassága [m] (Fix paraméter, nem módosul)
h_CG_total = 0.273;         % Teljes autó CoG magassága [m] (Ebből számoljuk az erőkart)

%% 2. SWEEP VEKTOROK ÉS ERŐKAR TARTOMÁNY
% Roll Center tartományok
h_RC_F_vec = linspace(-0.010, 0.150, 50); % [m] - Első RC magasságok
h_RC_R_vec = linspace(0.030, 0.150, 50);  % [m] - Hátsó RC magasságok

% --- ERŐKAR (Moment Arm) ELFOGADHATÓ TARTOMÁNYA [m] (Globális szűrő a plothoz) ---
d_perp_min = 0.050; % Alsó határ
d_perp_max = 0.250; % Felső határ

[h_RC_F_grid, h_RC_R_grid] = meshgrid(h_RC_F_vec, h_RC_R_vec);

%% 3. SZÁMÍTÁSOK
% Roll axis dőlésszög
theta_RA_rad = atan((h_RC_F_grid - h_RC_R_grid) / L);
theta_RA_deg = rad2deg(theta_RA_rad);

% Roll Axis Z magassága a CoG vonalában (hátsó tengelytől 'b' távolságra)
h_RA_at_CG = h_RC_R_grid + (h_RC_F_grid - h_RC_R_grid) * (b / L);

% Erőkar (merőleges távolság) számítása a TELJES autó CoG-jára
dz = h_CG_total - h_RA_at_CG;
d_perp_calc = dz .* cos(theta_RA_rad);

% Érvényességi maszk (Ami kiesik a tartományból, azt NaN-ra állítjuk a plot miatt)
valid_mask = (d_perp_calc >= d_perp_min) & (d_perp_calc <= d_perp_max);
d_perp_valid = d_perp_calc;
d_perp_valid(~valid_mask) = NaN; % A NaN-t a MATLAB kihagyja hiba nélkül

% Geometriai átterhelődés számítása
delta_Fz_geom_F = (m_SM * a_lat * distrF .* h_RC_F_grid) / T_F;
delta_Fz_geom_R = (m_SM * a_lat * (1 - distrF) .* h_RC_R_grid) / T_R;
delta_Fz_geom_total = delta_Fz_geom_F + delta_Fz_geom_R;

% Geometriai átterhelődés aránya (Első / Teljes) [%]
geom_load_transfer_ratio = (delta_Fz_geom_F ./ delta_Fz_geom_total) * 100;

% Szűrt GLT mátrix, ami csak a valid erőkarnál tartalmaz értéket
geom_load_transfer_ratio_filtered = geom_load_transfer_ratio;
geom_load_transfer_ratio_filtered(~valid_mask) = NaN; 

%% 4. ADATOK LEKÉRDEZÉSE (DESIGN INPUT KERESŐ) - ÚJ, BŐVÍTETT SZŰRŐKKEL
% Ide írd be, milyen eredményeket keresel konkrétan:

% 1. GLT Feltétel
keresett_GLT_min = 4.0; % [%]
keresett_GLT_max = 95.0; % [%]

% 2. Erőkar Feltétel (Lehet szigorúbb, mint a globális d_perp tartomány)
keresett_erokar_min = 0.000; % [m] 
keresett_erokar_max = 0.200; % [m]

% 3. ÚJ: Roll Center Feltételek [m]
keresett_RC_F_min = 0.123; % Első RC min
keresett_RC_F_max = 0.124; % Első RC max

keresett_RC_R_min = 0.125; % Hátsó RC min
keresett_RC_R_max = 0.126; % Hátsó RC max


fprintf('\n=================================================================================\n');
fprintf('   KERESÉSI EREDMÉNYEK: MEGFELELŐ ROLL CENTER PÁROSOK\n');
fprintf('   Feltételek:\n');
fprintf('     - GLT:       %.1f%% - %.1f%%\n', keresett_GLT_min, keresett_GLT_max);
fprintf('     - Erőkar:    %d mm - %d mm\n', keresett_erokar_min*1000, keresett_erokar_max*1000);
fprintf('     - Front RC:  %d mm - %d mm\n', keresett_RC_F_min*1000, keresett_RC_F_max*1000);
fprintf('     - Rear RC:   %d mm - %d mm\n', keresett_RC_R_min*1000, keresett_RC_R_max*1000);
fprintf('=================================================================================\n');

% Megkeressük az indexeket, amik MINDEN feltételnek megfelelnek
match_idx = find(...
    (geom_load_transfer_ratio_filtered >= keresett_GLT_min) & (geom_load_transfer_ratio_filtered <= keresett_GLT_max) & ...
    (d_perp_valid >= keresett_erokar_min) & (d_perp_valid <= keresett_erokar_max) & ...
    (h_RC_F_grid >= keresett_RC_F_min) & (h_RC_F_grid <= keresett_RC_F_max) & ...
    (h_RC_R_grid >= keresett_RC_R_min) & (h_RC_R_grid <= keresett_RC_R_max) ...
);

if isempty(match_idx)
    fprintf('  Nincs a megadott feltételeknek maradéktalanul megfelelő RC páros!\n');
else
    fprintf(' %-12s | %-12s | %-10s | %-15s\n', 'Front RC [mm]', 'Rear RC [mm]', 'GLT [%]', 'Erőkar [mm]');
    fprintf('---------------------------------------------------------------------------------\n');
    for k = 1:length(match_idx)
        idx = match_idx(k);
        fprintf(' %-12.1f | %-12.1f | %-10.2f | %-15.1f\n', ...
            h_RC_F_grid(idx)*1000, h_RC_R_grid(idx)*1000, ...
            geom_load_transfer_ratio(idx), d_perp_calc(idx)*1000);
    end
end
fprintf('=================================================================================\n\n');

%% 5. VIZUALIZÁCIÓ (3D PLOT)
figure('Name', 'Filtered Geometric Load Transfer', 'Position', [100 100 900 700], 'WindowState','maximized');

% Itt a szűrt mátrixot rajzoljuk ki, a NaN értékek miatt "kilyukad" a felület ott, ahol érvénytelen az erőkar
surf(h_RC_F_grid * 1000, h_RC_R_grid * 1000, geom_load_transfer_ratio_filtered, ...
    'FaceAlpha', 0.85, 'EdgeColor', 'interp');
colormap jet;
cb = colorbar;
cb.Label.String = 'Geometriai Átterhelődés Arány (Első) [%]';
cb.Label.FontWeight = 'bold';

hold on; grid on;
xlabel('Front Roll Center magasság, h_{RC,F} [mm]', 'FontWeight', 'bold');
ylabel('Rear Roll Center magasság, h_{RC,R} [mm]', 'FontWeight', 'bold');
zlabel('Geometric Load Transfer Ratio [%]', 'FontWeight', 'bold');
% title(sprintf('Érvényes Geometriai Load Transfer Ratio\n(Globális Erőkar feltétel: %d mm - %d mm)', ...
%     d_perp_min*1000, d_perp_max*1000), 'FontSize', 12);
title(sprintf('Geometriai Átterhelődés Arányok\n(Erőkar tartomány: %d mm - %d mm)', ...
    d_perp_min*1000, d_perp_max*1000), 'FontSize', 12);
view(45, 30);
hold off;