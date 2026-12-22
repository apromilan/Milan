% VERIFY_V2_CH07_ROLL_CENTER  Clean-room first-principles numerical verification
% for Volume II, Chapter 7 (Roll Center, Migration & Roll Axis Optimization).
% Uses generic Formula Student reference parameters (strictly clean-room).

function verify_v2_ch07_roll_center()
    fprintf('=== V2 CH07 NUMERICAL VERIFICATION ===\n\n');

    % Generic FS reference vehicle (clean-room, consistent with Ch04-Ch06)
    m_tot = 250.0;        % kg
    m_nsm_c = 10.0;       % kg/corner
    m_sm  = m_tot - 4*m_nsm_c; % 210 kg
    wF    = 0.48;         % front static weight share
    L     = 1.55;         % m
    T_F   = 1.20;         % m
    T_R   = 1.18;         % m
    h_SM  = 0.290;        % m
    h_NSM = 0.200;        % m
    ay    = 1.7 * 9.81;   % 16.677 m/s^2 (high-g cornering)
    K_heave_F = 65.0;     % N/mm (front axle)
    K_heave_R = 75.0;     % N/mm (rear axle)
    K_phi_tot = 850.0;    % Nm/deg (series axle roll stiffness, F+R)

    % 1. GEO SHARE & JACKING vs h_RC (symmetric sweep h_RC_F = h_RC_R = h_RC, and inclined RA)
    fprintf('1. GEO SHARE, ROLL ANGLE & JACKING RISE vs h_RC (ay = 1.7g, T = 1.20 m)\n');
    % Guiggiani (2014, Eq. 3.106): z_jack = Delta_Fy * (2*h_RC/T) / K_heave
    % where Delta_Fy = Fy_out - Fy_in. At 1.7g with load transfer, outer tire generates ~75% of axle Fy,
    % inner generates ~25% -> Delta_Fy = (0.75 - 0.25)*Fy_ax = 0.50 * Fy_ax!
    Fy_ax_F = m_sm * wF * ay;        % N (sprung mass lateral force at front)
    Fy_ax_R = m_sm * (1 - wF) * ay;  % N
    dFy_ratio = 0.50; % (Fy_out - Fy_in) / Fy_ax at 1.7g due to load transfer

    dFz_NSM_F = 2 * m_nsm_c * ay * h_NSM / T_F;
    dFz_NSM_R = 2 * m_nsm_c * ay * h_NSM / T_R;

    h_rc_list = [-30, 0, 20, 35, 50, 80, 120]; % mm
    fprintf('   h_RC [mm] | GeoShare [%%] | M_roll [Nm] | phi [deg] | F_jack_F [N] | dh_jack_F [mm] | dh_jack_R [mm]\n');
    for h_mm = h_rc_list
        h = h_mm / 1000;
        dFz_geom_F = Fy_ax_F * h / T_F;
        dFz_geom_R = Fy_ax_R * h / T_R;
        M_roll = m_sm * ay * (h_SM - h);
        phi_deg = M_roll / K_phi_tot;
        dFz_elas_tot = M_roll / (0.5*(T_F + T_R));
        dFz_tot = dFz_NSM_F + dFz_NSM_R + dFz_geom_F + dFz_geom_R + dFz_elas_tot;
        geo_share = 100 * (dFz_NSM_F + dFz_NSM_R + dFz_geom_F + dFz_geom_R) / dFz_tot;
        % Net jacking force = (Fy_out - Fy_in) * (h_RC / (T/2)) = dFy_ratio * Fy_ax * 2*h_RC/T
        F_jack_F = dFy_ratio * Fy_ax_F * (2*h / T_F);
        F_jack_R = dFy_ratio * Fy_ax_R * (2*h / T_R);
        dh_jack_F = F_jack_F / K_heave_F; % mm
        dh_jack_R = F_jack_R / K_heave_R; % mm
        fprintf('   %+6.0f    |    %5.1f%%    |   %7.1f   |   %5.2f   |   %+7.1f    |     %+6.2f     |     %+6.2f\n', ...
            h_mm, geo_share, M_roll, phi_deg, F_jack_F, dh_jack_F, dh_jack_R);
    end

    % 2. ROLL AXIS INCLINATION (h_RC_F = 25 mm, h_RC_R = 55 mm)
    hF = 0.025; hR = 0.055;
    theta_RA = rad2deg(atan((hR - hF) / L));
    h_RA_CG = hF + (hR - hF) * (1 - wF); % Wait: distance from front is a = (1-wF)*L -> h_RA at CG = hF + (hR-hF)*a/L
    fprintf('\n2. INCLINED ROLL AXIS (h_RC_F = 25 mm, h_RC_R = 55 mm, L = 1.55 m)\n');
    fprintf('   theta_RA = %.2f deg (nose-down), h_RA at CG = %.1f mm, roll arm (h_SM - h_RA) = %.1f mm\n', ...
        theta_RA, h_RA_CG*1000, (h_SM - h_RA_CG)*1000);
    F_jF = dFy_ratio * Fy_ax_F * (2*hF / T_F);
    F_jR = dFy_ratio * Fy_ax_R * (2*hR / T_R);
    fprintf('   Front jacking: %.1f N -> %+.2f mm | Rear jacking: %.1f N -> %+.2f mm\n', ...
        F_jF, F_jF/K_heave_F, F_jR, F_jR/K_heave_R);

    % 3. FVSA - CAMBER GAIN - ROLL CENTER COUPLING
    fprintf('\n3. FVSA vs CAMBER GAIN & ROLL COMPENSATION (T_F = 1200 mm, h_RC_F = 25 mm)\n');
    for fvsa = [800, 1200, 1800, 2500, 4000] % mm
        camber_gain_deg_per_mm = -rad2deg(1 / fvsa); % deg/mm
        roll_comp_pct = 100 * (T_F*1000 / 2) / fvsa;
        % IC height z_IC = h_RC * (fvsa / (T/2))
        z_IC = 25.0 * (fvsa / (T_F*1000 / 2));
        track_scrub = z_IC / fvsa; % mm/mm
        fprintf('   FVSA = %4d mm -> dgamma/dz = %+.3f deg/mm | Roll comp = %5.1f%% | z_IC = %6.1f mm | scrub = %.3f mm/mm\n', ...
            fvsa, camber_gain_deg_per_mm, roll_comp_pct, z_IC, track_scrub);
    end

    % 4. VERTICAL RC MIGRATION UNDER AERO SQUAT (TLLTD DRIFT)
    fprintf('\n4. VERTICAL RC MIGRATION UNDER AERO SQUAT (dz_aero = -12 mm, k_RC_F = 1.8 vs 1.0)\n');
    for k_rc = [1.0, 1.8, 2.8]
        dh_rc_F = -12.0 * k_rc; % mm drop in front RC
        h_rc_dyn = 25.0 + dh_rc_F;
        dGeo_F = Fy_ax_F * (dh_rc_F/1000) / T_F;
        fprintf('   k_RC_F = %.1f -> dh_RC_F = %+.1f mm (h_RC_dyn = %+.1f mm) -> dFz_geom_F change = %+.1f N\n', ...
            k_rc, dh_rc_F, h_rc_dyn, dGeo_F);
    end
end
