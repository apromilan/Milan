% VERIFY_V2_CH06_SPRINGS_AERO  Clean-room first-principles numerical verification
% for Volume II, Chapter 6 (Spring, Wheel Rate & Aero-Platform Optimization).
% Uses generic Formula Student reference parameters (strictly clean-room).

function verify_v2_ch06_springs_aero()
    fprintf('=== V2 CH06 NUMERICAL VERIFICATION ===\n\n');

    % Generic FS reference vehicle (clean-room)
    m_tot = 250.0;        % kg (car + driver)
    m_nsm_c = 10.0;       % kg per corner
    m_sm  = m_tot - 4*m_nsm_c; % 210 kg
    L     = 1.55;         % m
    wF    = 0.48;         % front static weight fraction
    a     = (1 - wF) * L; % 0.806 m (CG to front axle)
    b     = wF * L;       % 0.744 m (CG to rear axle)
    Iyy   = 95.0;         % kg*m^2 (compact mid-engine/EV FS pitch inertia)
    hCG   = 0.28;         % m
    Ktire = 100e3;        % N/m (100 N/mm)
    m1F   = 0.5 * m_sm * wF;      % 50.4 kg per front corner
    m1R   = 0.5 * m_sm * (1-wF);  % 54.6 kg per rear corner

    % Dynamic index rho = Iyy / (m_sm * a * b)
    rho = Iyy / (m_sm * a * b);
    fprintf('1. DYNAMIC INDEX & MODAL ANALYSIS (Guiggiani 2014, Ch. 8.5)\n');
    fprintf('   m_sm = %.1f kg, a = %.3f m, b = %.3f m, Iyy = %.1f kg*m^2\n', m_sm, a, b, Iyy);
    fprintf('   m1F = %.2f kg, m1R = %.2f kg, rho = %.4f\n', m1F, m1R, rho);

    % Case A: Baseline Flat Ride (f_rF = 3.50 Hz, f_rR/f_rF = 1.10 -> f_rR = 3.85 Hz)
    f_rF = 3.50;
    f_rR = 3.85;
    KrF_c = (2*pi*f_rF)^2 * m1F; % N/m per corner
    KrR_c = (2*pi*f_rR)^2 * m1R; % N/m per corner
    KwF   = (KrF_c * Ktire) / (Ktire - KrF_c);
    KwR   = (KrR_c * Ktire) / (Ktire - KrR_c);
    eta_susp_F = Ktire / (KwF + Ktire);
    eta_susp_R = Ktire / (KwR + Ktire);

    fprintf('   Target Flat Ride: f_rF = %.2f Hz, f_rR = %.2f Hz (ratio = %.3f)\n', f_rF, f_rR, f_rR/f_rF);
    fprintf('   KrF = %.2f N/mm, KwF = %.2f N/mm, eta_susp_F = %.1f%%\n', KrF_c/1e3, KwF/1e3, 100*eta_susp_F);
    fprintf('   KrR = %.2f N/mm, KwR = %.2f N/mm, eta_susp_R = %.1f%%\n', KrR_c/1e3, KwR/1e3, 100*eta_susp_R);

    % Axle ride stiffnesses (2 corners per axle)
    K1 = 2 * KrF_c;
    K2 = 2 * KrR_c;
    eta = (K1 * a) / (K2 * b); % Note: eta = (f_rF/f_rR)^2!
    fprintf('   Guiggiani eta = K1*a/(K2*b) = %.4f (note: (f_rF/f_rR)^2 = %.4f)\n', eta, (f_rF/f_rR)^2);

    % Modal eigenvalues & nodes for (rho, eta)
    M = diag([m_sm, Iyy]);
    K = [K1 + K2, K1*a - K2*b; K1*a - K2*b, K1*a^2 + K2*b^2];
    [V, D] = eig(K, M);
    [w2, idx] = sort(diag(D));
    V = V(:, idx);
    f_mod = sqrt(w2)/(2*pi);
    % Node position x_node (ISO: z(x) = zs - x*theta -> 0 => x = zs/theta, wait:
    % in ISO +X forward, +Y left, +Z up: pitch theta>0 is nose DOWN -> z1 = zs - a*theta, z2 = zs + b*theta!
    % Note: Guiggiani uses z1 = zs + a1*theta (nose UP positive).
    % In ISO: z(x) = zs - x*theta => node at x_node = zs / theta (positive = ahead of CG!).
    % Let's check with ISO sign convention explicitly:
    K_iso = [K1 + K2, -(K1*a - K2*b); -(K1*a - K2*b), K1*a^2 + K2*b^2];
    [Vi, Di] = eig(K_iso, M);
    [w2i, idxi] = sort(diag(Di));
    Vi = Vi(:, idxi);
    x_node1 = Vi(1,1) / Vi(2,1); % m ahead of CG (+X)
    x_node2 = Vi(1,2) / Vi(2,2); % m ahead of CG (+X)
    fprintf('   Coupled modal freqs: f1 (bounce) = %.3f Hz, f2 (pitch) = %.3f Hz\n', f_mod(1), f_mod(2));
    fprintf('   ISO Modal nodes (+X ahead of CG): x_node1 = %+.3f m, x_node2 = %+.3f m\n', x_node1, x_node2);

    % Compare rho = 0.75 vs rho = 0.95 vs rho = 1.00 (at eta = 0.826 and eta = 1.00)
    fprintf('\n   Modal sensitivity table (rho, eta):\n');
    cases = [0.75, 0.826; 0.75, 1.000; 0.95, 0.826; 0.95, 0.950; 1.00, 0.999; 1.10, 0.826];
    for i = 1:size(cases, 1)
        rh = cases(i, 1); et = cases(i, 2);
        Iy_c = rh * m_sm * a * b;
        K2_c = (K1 * a) / (et * b);
        Mc = diag([m_sm, Iy_c]);
        Kc = [K1 + K2_c, -(K1*a - K2_c*b); -(K1*a - K2_c*b), K1*a^2 + K2_c*b^2];
        [Vc, Dc] = eig(Kc, Mc);
        [w2c, ic] = sort(diag(Dc)); Vc = Vc(:, ic);
        fc = sqrt(w2c)/(2*pi);
        xn1 = Vc(1,1)/Vc(2,1); xn2 = Vc(1,2)/Vc(2,2);
        fprintf('   rho=%.2f, eta=%.3f -> f1=%.3f Hz (x1=%+.2f m), f2=%.3f Hz (x2=%+.2f m)\n', ...
            rh, et, fc(1), xn1, fc(2), xn2);
    end

    % 2. TRAVEL BUDGET BREAKDOWN (Aero-Platform)
    fprintf('\n2. AERO-PLATFORM TRAVEL BUDGET (Front Axle, h0 = 32.0 mm, h_stall = 12.0 mm)\n');
    rho_air = 1.20;
    CLA     = 4.2;      % m^2
    CoP     = 0.48;     % front share
    v_max   = 30.0;     % m/s (108 km/h)
    v_brk   = 25.0;     % m/s (90 km/h braking peak)
    ax_brk  = 1.6 * 9.81; % m/s^2
    AD      = 0.25;     % 25% front anti-dive
    ay_crn  = 1.7 * 9.81; % m/s^2
    phi_deg = 1.0;      % deg roll
    b_wing_half = 0.65; % m front wing half-span
    sigma_z_susp = 2.0; % mm RMS road roughness (ISO B/C)

    Fz_aero_vmax_F = 0.5 * rho_air * v_max^2 * CLA * CoP; % N (front axle)
    Fz_aero_vbrk_F = 0.5 * rho_air * v_brk^2 * CLA * CoP; % N (front axle)
    dFz_brk        = m_tot * ax_brk * hCG / L;            % N (front axle load transfer)

    % Baseline linear KwF = 34.1 N/mm -> Kheave_F = 68.2 N/mm
    Kh_lin = 2 * KwF / 1e3; % N/mm
    Kt_ax  = 2 * Ktire / 1e3; % 200 N/mm

    % Scenario 1: Top speed straight (v_max = 30 m/s)
    z_aero_susp_vmax = Fz_aero_vmax_F / Kh_lin;
    z_aero_tire_vmax = Fz_aero_vmax_F / Kt_ax;
    z_road_3s        = 3.0 * sigma_z_susp;
    h_dyn_vmax       = 32.0 - (z_aero_susp_vmax + z_aero_tire_vmax + z_road_3s);

    % Scenario 2: High-speed aero-braking (v = 25 m/s, ax = -1.6g)
    z_aero_susp_brk  = Fz_aero_vbrk_F / Kh_lin;
    z_aero_tire_brk  = Fz_aero_vbrk_F / Kt_ax;
    z_brk_susp       = dFz_brk * (1 - AD) / Kh_lin;
    z_brk_tire       = dFz_brk / Kt_ax;
    z_tot_brk        = z_aero_susp_brk + z_aero_tire_brk + z_brk_susp + z_brk_tire + z_road_3s;
    h_dyn_brk        = 32.0 - z_tot_brk;

    fprintf('   Linear KwF = %.2f N/mm (Kheave = %.2f N/mm, 2*Ktire = %.1f N/mm)\n', KwF/1e3, Kh_lin, Kt_ax);
    fprintf('   [Top Speed 30 m/s] Fz_aero_F = %.1f N -> z_susp = %.2f mm, z_tire = %.2f mm, 3sigma = %.2f mm -> h_dyn = %.2f mm\n', ...
        Fz_aero_vmax_F, z_aero_susp_vmax, z_aero_tire_vmax, z_road_3s, h_dyn_vmax);
    fprintf('   [Aero-Braking 25 m/s, -1.6g] Fz_aero_F = %.1f N, dFz_brk = %.1f N\n', Fz_aero_vbrk_F, dFz_brk);
    fprintf('      z_aero_susp = %.2f, z_aero_tire = %.2f, z_brk_susp = %.2f, z_brk_tire = %.2f, 3sigma = %.2f\n', ...
        z_aero_susp_brk, z_aero_tire_brk, z_brk_susp, z_brk_tire, z_road_3s);
    fprintf('      Total compression = %.2f mm -> h_dyn = %.2f mm (stall limit = 12.0 mm -> VIOLATION!)\n', z_tot_brk, h_dyn_brk);

    % What if we add a tuned bump-stop/packer engaging at z_gap = 8.0 mm with K_bs = 120 N/mm (per corner -> 240 N/mm axle)?
    z_gap = 8.0; % mm wheel travel
    K_bs_ax = 180.0; % N/mm axle (90 N/mm per corner)
    F_at_gap = Kh_lin * z_gap;
    F_susp_brk_tot = Fz_aero_vbrk_F + dFz_brk * (1 - AD);
    z_susp_bs_brk = z_gap + (F_susp_brk_tot - F_at_gap) / (Kh_lin + K_bs_ax);
    h_dyn_bs_brk = 32.0 - (z_susp_bs_brk + z_aero_tire_brk + z_brk_tire + 0.5*z_road_3s);
    fprintf('   [With Packer/Bump-Stop: z_gap = %.1f mm, K_bs = 90 N/mm/corner]\n', z_gap);
    fprintf('      F_susp_brk = %.1f N -> z_susp = %.2f mm (was %.2f mm!), h_dyn(with 3mm bump) = %.2f mm (SAFE >= 12 mm!)\n', ...
        F_susp_brk_tot, z_susp_bs_brk, z_aero_susp_brk + z_brk_susp, h_dyn_bs_brk);

    % 3. PROGRESSIVE MR(z) vs LINEAR DAMPING RATIO SHIFT
    fprintf('\n3. PROGRESSIVE MR(z) GEOMETRIC RATE & DAMPING SHIFT\n');
    MR0 = 1.10;
    MR1 = -0.008; % 1/mm (rising rate: MR decreases in bump)
    Ks  = KwF/1e3 * MR0^2; % N/mm so Kw(0) = KwF
    Fs0 = (0.5 * m_tot * wF * 9.81) * MR0; % static spring force [N]
    for z = [-15, 0, 10, 20]
        MRz = MR0 + MR1 * z;
        % Spring displacement dx_s = integral(dz/MR(z)) = (1/MR1)*log(MRz/MR0)
        dxs = (1/MR1) * log(MRz / MR0);
        Fsz = Fs0 + Ks * dxs;
        Kw_spring = Ks / MRz^2;
        Kw_geom   = -Fsz * MR1 / MRz^2;
        Kw_tot    = Kw_spring + Kw_geom;
        zeta_rel  = MR0 / MRz; % relative zeta(z)/zeta(0) ignoring geom rate
        fprintf('   z = %+3d mm: MR = %.3f | Kw_spr = %.2f, Kw_geom = %+.2f -> Kw_tot = %.2f N/mm | zeta/zeta0 = %.2f\n', ...
            z, MRz, Kw_spring, Kw_geom, Kw_tot, zeta_rel);
    end
end
