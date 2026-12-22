% VERIFY_V2_CH08_ARB_HEAVE  Clean-room first-principles numerical verification
% for Volume II, Chapter 8 (ARB & Decoupled Heave Element Optimization).

function verify_v2_ch08_arb_heave()
    fprintf('=== V2 CH08 NUMERICAL VERIFICATION ===\n\n');

    % Generic FS reference vehicle (consistent with Ch04-Ch07)
    m_tot = 250.0;      % kg
    m_sm  = 210.0;      % kg
    wF    = 0.48;
    T_F   = 1.20;       % m
    T_R   = 1.18;       % m
    h_SM  = 0.290;      % m
    h_RCF = 0.025;      % m
    h_RCR = 0.055;      % m
    Ktire = 100.0;      % N/mm
    CLA   = 4.2;        % m^2
    CoP   = 0.48;
    v_max = 30.0;       % m/s
    ay    = 1.7 * 9.81; % m/s^2

    % Target front axle heave stiffness for aero platform (h0=32, h_stall=12, z_tire=5.44, 3sigma=4.5 -> z_susp <= 10.0 mm)
    Fz_aero_F = 0.5 * 1.2 * v_max^2 * CLA * CoP; % 1088.6 N
    K_heave_req = 110.0; % N/mm (gives z_aero_susp = 9.90 mm)
    % Target front suspension roll stiffness (before tire series) for TLLTD ~ 52% and phi ~ 0.9 deg
    K_phi_req_deg = 600.0; % Nm/deg
    K_phi_req_rad = K_phi_req_deg * 180 / pi; % Nm/rad = 34377.5 Nm/rad

    % 1. Compare 3 architectures on Front Axle (T_F = 1.20 m)
    fprintf('1. FRONT AXLE ARCHITECTURE COMPARISON (T_F = 1.20 m, Target K_heave = %.1f N/mm, K_phi = %.1f Nm/deg)\n', ...
        K_heave_req, K_phi_req_deg);

    % Arch A1: 2-spring + ARB sized for mechanical grip (Kw = 32 N/mm -> K_heave = 64 N/mm, fails aero!)
    Kw_A1 = 32.0; % N/mm
    K_h_A1 = 2 * Kw_A1;
    K_phi_spr_A1 = 0.5 * (Kw_A1*1e3) * T_F^2 * pi/180; % Nm/deg = 402.1 Nm/deg
    K_phi_arb_A1 = K_phi_req_deg - K_phi_spr_A1;        % 197.9 Nm/deg (ARB share = 33.0%)
    K_arb_w_A1   = (K_phi_arb_A1 * 180/pi) / (T_F^2 * 1e3); % N/mm
    K_1w_A1      = Kw_A1 + K_arb_w_A1;
    K_LR_A1      = -K_arb_w_A1;
    z_aero_A1    = Fz_aero_F / K_h_A1;

    % Arch A2: 2-spring + ARB stiffened to meet K_heave_req = 110 N/mm (Kw = 55 N/mm!)
    Kw_A2 = K_heave_req / 2; % 55.0 N/mm
    K_h_A2 = 2 * Kw_A2;
    K_phi_spr_A2 = 0.5 * (Kw_A2*1e3) * T_F^2 * pi/180; % Nm/deg = 691.2 Nm/deg > 600 Nm/deg!
    K_phi_arb_A2 = 0.0; % Already exceeds target roll stiffness!
    K_1w_A2      = Kw_A2;
    K_LR_A2      = 0.0;
    z_aero_A2    = Fz_aero_F / K_h_A2;

    % Arch B: 3-spring (soft corner Kw = 25 N/mm + Heave 3rd spring K_h3 = 60 N/mm + ARB to hit 600 Nm/deg)
    Kw_B  = 25.0; % N/mm
    K_h3_B = K_heave_req - 2*Kw_B; % 60.0 N/mm
    K_phi_spr_B = 0.5 * (Kw_B*1e3) * T_F^2 * pi/180; % 314.2 Nm/deg
    K_phi_arb_B = K_phi_req_deg - K_phi_spr_B;        % 285.8 Nm/deg (ARB share = 47.6%)
    K_arb_w_B   = (K_phi_arb_B * 180/pi) / (T_F^2 * 1e3); % N/mm
    K_1w_B      = Kw_B + 0.25*K_h3_B + K_arb_w_B;
    K_LR_B      = 0.25*K_h3_B - K_arb_w_B;
    z_aero_B    = Fz_aero_F / K_heave_req;

    % Arch C: Fully Decoupled (Kw = 0, K_h3 = 110 N/mm, K_phi_roll = 600 Nm/deg)
    Kw_C   = 0.0;
    K_h3_C = K_heave_req;
    K_arb_w_C = (K_phi_req_deg * 180/pi) / (T_F^2 * 1e3);
    K_1w_C = 0.25*K_h3_C + K_arb_w_C;
    K_LR_C = 0.25*K_h3_C - K_arb_w_C;
    z_aero_C = Fz_aero_F / K_heave_req;

    fprintf('   A1 (2-spr soft+ARB):  Kw=%.1f, Kh=%.1f, Kphi=%.1f (ARB=%.1f%%) | K_1w=%.2f, K_LR=%+.2f N/mm | z_aero=%.2f mm\n', ...
        Kw_A1, K_h_A1, K_phi_req_deg, 100*K_phi_arb_A1/K_phi_req_deg, K_1w_A1, K_LR_A1, z_aero_A1);
    fprintf('   A2 (2-spr stiff):     Kw=%.1f, Kh=%.1f, Kphi=%.1f (OVER!)    | K_1w=%.2f, K_LR=%+.2f N/mm | z_aero=%.2f mm\n', ...
        Kw_A2, K_h_A2, K_phi_spr_A2, K_1w_A2, K_LR_A2, z_aero_A2);
    fprintf('   B  (3-spr + ARB):     Kw=%.1f, Kh3=%.1f, Kphi=%.1f (ARB=%.1f%%) | K_1w=%.2f, K_LR=%+.2f N/mm | z_aero=%.2f mm\n', ...
        Kw_B, K_h3_B, K_phi_req_deg, 100*K_phi_arb_B/K_phi_req_deg, K_1w_B, K_LR_B, z_aero_B);
    fprintf('   C  (Fully Decoupled): Kw=%.1f, Kh3=%.1f, Kphi=%.1f (100%%)     | K_1w=%.2f, K_LR=%+.2f N/mm | z_aero=%.2f mm\n', ...
        Kw_C, K_h3_C, K_phi_req_deg, K_1w_C, K_LR_C, z_aero_C);

    % 2. Inside wheel normal load check (Inside Wheel Lift) at ay = 1.7g, low speed (v = 12 m/s)
    fprintf('\n2. INSIDE WHEEL LOAD & LIFT THRESHOLD (v = 12 m/s, ay = 1.7g)\n');
    Fz_aero_low = 0.5 * 1.2 * 12^2 * CLA; % 362.9 N total
    Fz_stat_F = m_tot * 9.81 * wF + Fz_aero_low * CoP;
    Fz_stat_R = m_tot * 9.81 * (1-wF) + Fz_aero_low * (1-CoP);
    dFz_tot_low = m_tot * ay * 0.28 / 1.19; % ~980.9 N total lateral load transfer
    for tlltd = [0.45, 0.52, 0.60, 0.70]
        dFz_F = tlltd * dFz_tot_low;
        dFz_R = (1 - tlltd) * dFz_tot_low;
        Fz_in_F = Fz_stat_F/2 - dFz_F;
        Fz_in_R = Fz_stat_R/2 - dFz_R;
        fprintf('   TLLTD = %4.1f%% -> Fz_in_F = %+6.1f N, Fz_in_R = %+6.1f N\n', 100*tlltd, Fz_in_F, Fz_in_R);
    end

    % 3. Blade-ARB tuning range for +/-15% TLLTD shift (assuming K_ch = 3000 Nm/deg)
    fprintf('\n3. BLADE-ARB TUNING AUTHORITY (K_phi_F_spr = 314 Nm/deg, K_phi_R_tot = 550 Nm/deg)\n');
    K_phi_tire_F = 0.5 * (Ktire*1e3) * T_F^2 * pi/180; % 1256.6 Nm/deg
    K_phi_tire_R = 0.5 * (Ktire*1e3) * T_R^2 * pi/180; % 1215.1 Nm/deg
    K_phi_R_ax = (550 * K_phi_tire_R) / (550 + K_phi_tire_R);
    for k_arb_f = [100, 286, 600, 1000] % Nm/deg
        K_phi_F_susp = 314.2 + k_arb_f;
        K_phi_F_ax = (K_phi_F_susp * K_phi_tire_F) / (K_phi_F_susp + K_phi_tire_F);
        lltd_rigid = 100 * K_phi_F_ax / (K_phi_F_ax + K_phi_R_ax);
        fprintf('   K_phi_ARB_F = %4.0f Nm/deg -> K_phi_F_ax = %5.1f Nm/deg -> LLTD_elas(rigid) = %4.1f%%\n', ...
            k_arb_f, K_phi_F_ax, lltd_rigid);
    end
end
