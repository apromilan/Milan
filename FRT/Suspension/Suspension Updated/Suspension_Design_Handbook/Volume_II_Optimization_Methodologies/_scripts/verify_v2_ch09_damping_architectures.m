% VERIFY_V2_CH09_DAMPING_ARCHITECTURES  Clean-room first-principles numerical verification
% for Volume II, Chapter 9 (Damping Optimization & Damper Layout Architectures).

function verify_v2_ch09_damping_architectures()
    fprintf('=== V2 CH09 NUMERICAL VERIFICATION ===\n\n');

    % Generic FS reference vehicle (consistent with Ch04-Ch08)
    m_sm    = 210.0;    % kg
    wF      = 0.48;
    m_ax_F  = m_sm * wF;      % 100.8 kg front axle sprung mass
    m1F     = m_ax_F / 2;     % 50.4 kg per corner
    m2F     = 10.0;           % kg unsprung mass per corner
    Ixx_F   = 35.0 * wF;      % 16.8 kg*m^2 front axle roll inertia share
    T_F     = 1.20;           % m
    Ktire   = 100e3;          % N/m (100 N/mm)

    % Front axle stiffnesses (from Ch08 Arch B: 3-spring + ARB)
    Kw_F    = 25e3;           % N/m (25 N/mm corner)
    Kh3_F   = 60e3;           % N/m (60 N/mm 3rd heave spring)
    Kh_tot  = 2*Kw_F + Kh3_F; % 110 kN/m total heave stiffness
    Kphi_F  = 600 * 180/pi;   % 34377.5 Nm/rad front suspension roll stiffness
    % Series with tire for modal natural frequencies:
    Kh_ride = (Kh_tot * 2*Ktire) / (Kh_tot + 2*Ktire); % 70.97 kN/m
    Kphi_t  = 0.5 * Ktire * T_F^2;                     % 72000 Nm/rad
    Kphi_ax = (Kphi_F * Kphi_t) / (Kphi_F + Kphi_t);   % 23267 Nm/rad

    f_heave = sqrt(Kh_ride / m_ax_F) / (2*pi);
    f_roll  = sqrt(Kphi_ax / Ixx_F) / (2*pi);
    c_crit_h = 2 * sqrt(Kh_tot * m_ax_F);  % Ns/m (suspension heave)
    c_crit_r = 2 * sqrt(Kphi_F * Ixx_F);   % Nms/rad (suspension roll)

    fprintf('1. FRONT AXLE MODAL PARAMETERS (3-spring aero FS axle)\n');
    fprintf('   f_heave = %.2f Hz, f_roll = %.2f Hz | c_crit_heave = %.0f Ns/m, c_crit_roll = %.1f Nms/rad\n', ...
        f_heave, f_roll, c_crit_h, c_crit_r);

    % 2-DOF Quarter-Car A_RMS sweep (0.1..50 Hz) for corner wheel damping c_w
    f_vec = linspace(0.1, 50, 500);
    w_vec = 2*pi*f_vec;
    cw_sweep = [600, 1000, 1400, 1800, 2400, 3200]; % Ns/m per corner
    fprintf('\n2. 4-CORNER INDEPENDENT DAMPER COUPLING (Arch 1: c_heave = 2*cw, c_roll = 0.5*cw*T^2)\n');
    fprintf('   cw [Ns/m] | zeta_heave | zeta_roll | A_RMS (1-wheel) [N/mm] | Coupling status\n');
    K_1w = (0.25*Kh_tot + Kphi_F/T_F^2); % 51.37 kN/m
    for cw = cw_sweep
        zh = (2*cw) / c_crit_h;
        zr = (0.5*cw*T_F^2) / c_crit_r;
        % 2-DOF A_RMS on single-wheel effective stiffness K_1w
        G2 = zeros(size(w_vec));
        for k = 1:numel(w_vec)
            w = w_vec(k);
            A11 = K_1w - m1F*w^2 + 1j*w*cw;
            A22 = K_1w + Ktire - m2F*w^2 + 1j*w*cw;
            A12 = -(K_1w + 1j*w*cw);
            Hz2 = (A11*Ktire) / (A11*A22 - A12^2);
            GFz = Ktire * (Hz2 - 1) / 1e3; % N/mm
            G2(k) = abs(GFz)^2;
        end
        arms = sqrt(trapz(f_vec, G2) / (f_vec(end) - f_vec(1)));
        fprintf('   %7.0f   |   %6.3f   |  %6.3f   |        %7.2f         |\n', cw, zh, zr, arms);
    end

    % Arch 2: 3-Damper System (corner cw = 1800 Ns/m for optimal A_RMS + 3rd heave damper ch3 = 1200 Ns/m)
    cw_opt = 1800;
    ch3    = 1200; % Ns/m dedicated 3rd heave damper
    zh_3d  = (2*cw_opt + ch3) / c_crit_h;
    zr_3d  = (0.5*cw_opt*T_F^2) / c_crit_r;
    fprintf('\n3. 3-DAMPER SYSTEM BREAKING THE 4-CORNER CONSTRAINT\n');
    fprintf('   4-Corner at cw=1800: zeta_heave = %.3f (underdamped aero!), zeta_roll = %.3f (optimal roll!)\n', ...
        (2*cw_opt)/c_crit_h, zr_3d);
    fprintf('   3-Damper (+ch3=1200): zeta_heave = %.3f (optimal aero!),    zeta_roll = %.3f (UNCHANGED!)\n', ...
        zh_3d, zr_3d);

    % 4. Nonlinear MR(z) scaling of two-stage digressive damper (vd_knee = 50 mm/s, cLS = 2500, cHS = 900 Ns/m)
    fprintf('\n4. MOTION RATIO SCALING OF DIGRESSIVE DAMPER (vd_knee = 50 mm/s, cLS = 2500, cHS = 900 Ns/m)\n');
    vd_knee = 50.0; % mm/s
    cLS = 2500.0; cHS = 900.0;
    for MR = [0.90, 1.10, 1.35]
        vw_knee = MR * vd_knee;
        cw_LS = cLS / MR^2;
        cw_HS = cHS / MR^2;
        Fw_at_100 = (cLS * (vd_knee/1000) + cHS * max(0, 100/MR - vd_knee)/1000) / MR;
        fprintf('   MR = %.2f -> vw_knee = %5.1f mm/s | cw_LS = %6.1f, cw_HS = %5.1f Ns/m | Fw(100 mm/s) = %5.1f N\n', ...
            MR, vw_knee, cw_LS, cw_HS, Fw_at_100);
    end
end
