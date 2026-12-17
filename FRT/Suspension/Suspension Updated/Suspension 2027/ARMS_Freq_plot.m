% =========================================================================
% Negyedjármű modell normálerő fluktuáció vizsgálata (Kép alapján)
% =========================================================================
clear; clc; close all;

%% 1. Paraméterek megadása (Cseréld ki a saját valós értékeidre!)
valtoszam = 175.128;
m_SM = 208;                % [kg] Teljes rugózott tömeg
m_NSM =41.8/4;                 % [kg] Rugózatlan tömeg (kerék + felfüggesztés része)
% m_SM = 232;                % [kg] Teljes rugózott tömeg
% m_NSM =14;                 % [kg] Rugózatlan tömeg (kerék + felfüggesztés része)
MR = 1.1016;
K_wheel_s = 188.02*valtoszam/MR^2;         % [N/m] Felfüggesztés rugómerevsége
K_Tire = 588*valtoszam;            % [N/m] Gumiabroncs merevsége
% K_wheel_s = 175*valtoszam/MR^2;         % [N/m] Felfüggesztés rugómerevsége
% K_Tire = 105000;            % [N/m] Gumiabroncs merevsége

% Negyedjármű tömege (Eq. 67 alapján)
m1 = m_SM / 4;              
m2 = m_NSM;                 

% Kritikus csillapítás (Eq. 65)
c_crit = 2 * sqrt(K_wheel_s * m1); 

%% 2. Szimulációs tartomány beállítása
f = linspace(0, 50, 1000);  % [Hz] Frekvencia vektor 0-tól 50 Hz-ig
w = 2 * pi * f;             % [rad/s] Körfrekvencia vektor

% Csillapítási tényezők a 153. ábra legendája alapján [Ns/m]
c_vec = 300:300:4000;       
A_RMS_vec = zeros(size(c_vec));
xi_vec = zeros(size(c_vec));

%% 3. Rendszermátrixok (Állandó részek)
% Tömegmátrix
M = [m1, 0; 
     0, m2];
 
% Merevségi mátrix (Eq. 67 / 68 alapján)
K_mat = [K_wheel_s, -K_wheel_s; 
        -K_wheel_s, K_wheel_s + K_Tire];

%% 4. Számítás és Ábrázolás (153. ábra)
figure('Name', 'Atviteli fuggveny (153. abra)', 'Position', [100, 100, 800, 600]);
hold on; grid on;
colors = lines(length(c_vec));

for i = 1:length(c_vec)
    c_wheel = c_vec(i)/MR^2;
    xi_vec(i) = c_wheel / c_crit % Relatív csillapítás (Eq. 66)
    
    % Csillapítási mátrix
    C_mat = [c_wheel, -c_wheel; 
            -c_wheel, c_wheel];
        
    A_f = zeros(size(f)); % Amplitúdó erősítés tárolója
    
    for j = 1:length(f)
        omega = w(j);
        
        % Frekvencia-átviteli mátrix inverze (s = j*omega behelyettesítése)
        % (-w^2*M + j*w*C + K) * Z = F
        H_inv = -omega^2 * M + 1i * omega * C_mat + K_mat;
        
        % Gerjesztő erővektor (Egységnyi R(s) = 1 útgerjesztés esetén)
        % A 68.2 egyenlet jobb oldala K_Tire * R(s)
        F_vec = [0; K_Tire];
        
        % Elmozdulások kiszámítása komplex tartományban: Z = [Z_SM; Z_NSM]
        % (Szingularitás elkerülése w=0 esetén apró numerikus trükkel, vagy figyelmen kívül hagyva, 
        % a MATLAB linsolve megoldja)
        if omega == 0
            Z = K_mat \ F_vec;
        else
            Z = H_inv \ F_vec;
        end
        
        Z_NSM_val = Z(2);
        
        % Normálerő és útgerjesztés átviteli függvénye (Eq. 69 és 70)
        % G(s) = K_Tire * (Z_NSM(s) - R(s)) / R(s). Mivel R(s) = 1 gerjesztést feltételeztünk:
        G_jw = K_Tire * (Z_NSM_val - 1);
        
        % Erősítés: A komplex szám abszolút értéke megegyezik a (71) egyenlettel
        A_f(j) = abs(G_jw);
    end
    
    % RMS érték számítása (Eq. 72) - Numerikus integrálás trapézszabállyal
    integral_val = trapz(f, A_f.^2);
    A_RMS_vec(i) = sqrt((1/50) * integral_val);
    
    % Görbe rajzolása
    plot(f, A_f, 'Color', colors(i,:), 'LineWidth', 1.5, ...
        'DisplayName', sprintf('\\xi = %.4f   c = %d [Ns/m]', xi_vec(i), c_vec(i)));
end

xlabel('f [Hz]', 'FontWeight', 'bold');
ylabel('A(f)', 'FontWeight', 'bold');
title('A normálerő és az útgerjesztés közötti átviteli függvény (153. ábra)');
legend('show', 'Location', 'northeast');
xlim([0 20]); % A képen kb eddig tart az érdemi rész

[V, D] = eig(K_mat, M);
f_sajat = sqrt(diag(D)) / (2*pi); % [Hz]
disp('Sajátfrekvenciák [Hz]:');
disp(f_sajat);

%% 5. RMS értékek ábrázolása (154. ábra)
figure('Name', 'RMS ertekek (154. abra)', 'Position', [150, 150, 800, 400]);

% RMS vs. Csillapítási tényező (c)
subplot(1, 2, 1);
plot(c_vec, A_RMS_vec, '-kx', 'LineWidth', 1.5, 'MarkerSize', 8);
grid on;
xlabel('c_{wheel} [Ns/m]', 'FontWeight', 'bold');
ylabel('A_{RMS}', 'FontWeight', 'bold');
title('A_{RMS} erősítés a csillapító elem függvényében');

% RMS vs. Relatív csillapítás (\xi)
subplot(1, 2, 2);
plot(xi_vec, A_RMS_vec, '-bx', 'LineWidth', 1.5, 'MarkerSize', 8);
grid on;
xlabel('\xi [-]', 'FontWeight', 'bold');
ylabel('A_{RMS}', 'FontWeight', 'bold');
title('A_{RMS} erősítés a relatív csillapítás függvényében');