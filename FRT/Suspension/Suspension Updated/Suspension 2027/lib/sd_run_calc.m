function res = sd_run_calc(cfg, C_mat, mr_curves, model_type, note_str, save_outputs)
%SD_RUN_CALC Teljes jarmu kezi analitikai szamitas (SpringDamper_Calc motor).
%   Minden eredeti SpringDamper_Calc.m adatot es abrat eloallit (16 ful).

    if nargin < 4 || isempty(model_type), model_type = 'DAA'; end
    if nargin < 5, note_str = ''; end
    if nargin < 6, save_outputs = true; end

    t0 = tic;
    core = sd_core_model();
    pio  = sd_params_io();
    mio  = sd_mr_io();
    p    = sd_paths();

    [P, O] = pio.build_P_O(cfg, C_mat);
    O.F_VEC   = linspace(0, 50, 300);
    O.XI_GRID = linspace(0.1, 1.5, 60);

    % Stabilizator modok
    valid_types = {'none', 'roll', 'heave'};
    stab_types  = strsplit(lower(strtrim(cfg.STAB_SETUP)), '-');
    if numel(stab_types) ~= 2 || ~all(ismember(stab_types, valid_types))
        stab_types = {'roll', 'roll'};
    end
    K_ARB_F_act   = strcmp(stab_types{1}, 'roll')  * cfg.K_ARB_F;
    K_ARB_R_act   = strcmp(stab_types{2}, 'roll')  * cfg.K_ARB_R;
    K_HEAVE_F_act = strcmp(stab_types{1}, 'heave') * cfg.K_HEAVE_F;
    K_HEAVE_R_act = strcmp(stab_types{2}, 'heave') * cfg.K_HEAVE_R;

    modeF = find(strcmp(stab_types{1}, valid_types)) - 1;
    modeR = find(strcmp(stab_types{2}, valid_types)) - 1;
    if modeF == 1 && K_ARB_F_act   <= 0, modeF = 0; end
    if modeF == 2 && K_HEAVE_F_act <= 0, modeF = 0; end
    if modeR == 1 && K_ARB_R_act   <= 0, modeR = 0; end
    if modeR == 2 && K_HEAVE_R_act <= 0, modeR = 0; end

    clickF = parse_clicks(cfg.CLICK_F);
    clickR = parse_clicks(cfg.CLICK_R);

    c_sel_F = zeros(1, 4); c_sel_R = zeros(1, 4);
    for r = 1:4
        c_sel_F(r) = C_mat(r, clickF(r));
        c_sel_R(r) = C_mat(r, clickR(r));
    end

    % MR interpolatorok (x [m] -> x*1000 [mm])
    x_mm = mr_curves.x(:)';
    MR_F_func     = @(x) interp1(x_mm, mr_curves.Spring_F(:)', x * 1000, 'pchip', 'extrap');
    MR_R_func     = @(x) interp1(x_mm, mr_curves.Spring_R(:)', x * 1000, 'pchip', 'extrap');
    MR_ARB_F_func = @(x) interp1(x_mm, mr_curves.ARB_F(:)',    x * 1000, 'pchip', 'extrap');
    MR_ARB_R_func = @(x) interp1(x_mm, mr_curves.ARB_R(:)',    x * 1000, 'pchip', 'extrap');

    S = struct('kF', cfg.K_spring_F, 'kR', cfg.K_spring_R, ...
        'modeF', modeF, 'modeR', modeR, ...
        'KarbF', K_ARB_F_act, 'KarbR', K_ARB_R_act, ...
        'KhvF', K_HEAVE_F_act, 'KhvR', K_HEAVE_R_act, ...
        'hRC_F', cfg.h_RC_F, 'hRC_R', cfg.h_RC_R, ...
        'clickF', clickF, 'clickR', clickR, ...
        'fSpF', MR_F_func, 'fSpR', MR_R_func, 'fAbF', MR_ARB_F_func, 'fAbR', MR_ARB_R_func);

    % 1. Egyensulyi allapot + korlatok + celfuggveny
    E = core.evaluate(S, P, O, false);
    M = E.M;
    X = core.solution_extras(S, P, O);
    [st_hdr, st_rows] = core.handover_table(1, S, P, O);

    % 2. Dolesszog-lefolyas (0 .. max(1.5*phi_eq, 1.5 deg))
    phi_max_deg = max(1.5, min(6.0, 1.5 * max(M.phiF_deg, 0.5)));
    phi_vec_deg = linspace(0, phi_max_deg, 250);
    phi_vec_rad = deg2rad(phi_vec_deg);
    nPhi = numel(phi_vec_rad);
    phi_R_rad   = zeros(1, nPhi);
    MN_vec      = zeros(1, nPhi);
    MD_vec      = zeros(1, nPhi);
    TLTD_vec    = zeros(1, nPhi);
    K_roll_F_v  = zeros(1, nPhi);
    K_roll_R_v  = zeros(1, nPhi);
    Kw_F_v      = zeros(1, nPhi);
    Kw_R_v      = zeros(1, nPhi);
    f_ride_F_v  = zeros(1, nPhi);
    f_ride_R_v  = zeros(1, nPhi);
    f_roll_v    = zeros(1, nPhi);
    M_F_res_v   = zeros(1, nPhi);
    M_R_res_v   = zeros(1, nPhi);
    M_sum_v     = zeros(1, nPhi);

    S0 = M.S0;
    G  = M.G;
    for k = 1:nPhi
        [r_k, Q] = core.roll_state(phi_vec_rad(k), S0);
        phi_R_rad(k)  = Q.phR;
        M_sum_v(k)    = r_k + S0.M_roll;
        K_roll_F_v(k) = Q.KrF;
        K_roll_R_v(k) = Q.KrR;
        M_F_res_v(k)  = Q.KrF * phi_vec_rad(k);
        M_R_res_v(k)  = Q.KrR * Q.phR;
        Kw_F_v(k)     = Q.KwF;
        Kw_R_v(k)     = Q.KwR;
        Khv_F_w       = Q.KwF + 0.5 * S.KhvF / core.mrv(S.fAbF, S0.xaF)^2;
        Khv_R_w       = Q.KwR + 0.5 * S.KhvR / core.mrv(S.fAbR, S0.xaR)^2;
        Kr_f = (Khv_F_w * P.K_Tire) / (Khv_F_w + P.K_Tire);
        Kr_r = (Khv_R_w * P.K_Tire) / (Khv_R_w + P.K_Tire);
        f_ride_F_v(k) = (1 / (2 * pi)) * sqrt(Kr_f / P.m1_F);
        f_ride_R_v(k) = (1 / (2 * pi)) * sqrt(Kr_r / P.m1_R);
        MN_vec(k)     = 100 * Q.KrF / (Q.KrF + Q.KrR);
        Tch_l = (S0.M_roll_F_in / Q.KrF - S0.M_roll_R_in / Q.KrR) / (1 / P.K_chassis + 1 / Q.KrF + 1 / Q.KrR);
        MD_vec(k)     = (S0.M_roll_F_in - Tch_l) / S0.M_roll * 100;
        dFz_eF = (P.m_SM * P.a_lat * M.dz_dyn / P.T_F) * (MD_vec(k) / 100);
        dFz_eR = (P.m_SM * P.a_lat * M.dz_dyn / P.T_R) * ((100 - MD_vec(k)) / 100);
        tF = G.dFz_geom_F + dFz_eF + P.dFz_NSM_F;
        tR = G.dFz_geom_R + dFz_eR + P.dFz_NSM_R;
        TLTD_vec(k) = 100 * tF / (tF + tR);
        f_roll_v(k) = sqrt((Q.KrF + Q.KrR) / M.theta_x_RC) / (2 * pi);
    end
    [~, eq_idx] = min(abs(phi_vec_deg - M.phiF_deg));
    K_roll_tot_v = K_roll_F_v + K_roll_R_v;

    % 2B. Csillapitas a dolesszog fuggvenyeben (Tab 4: Csillapitas Dolesnel)
    x_F_vec = (P.T_F / 2) * sin(phi_vec_rad);
    x_R_vec = (P.T_R / 2) * sin(phi_R_rad);
    inv_MR2_F = 0.5 * (1 ./ core.mrv(S.fSpF, S0.xaF + x_F_vec).^2 + 1 ./ core.mrv(S.fSpF, S0.xaF - x_F_vec).^2);
    inv_MR2_R = 0.5 * (1 ./ core.mrv(S.fSpR, S0.xaR + x_R_vec).^2 + 1 ./ core.mrv(S.fSpR, S0.xaR - x_R_vec).^2);
    c_wh_F = c_sel_F(:) * inv_MR2_F;
    c_wh_R = c_sel_R(:) * inv_MR2_R;
    xi_F_roll = c_wh_F ./ (2 * sqrt(Kw_F_v * P.m1_F));
    xi_R_roll = c_wh_R ./ (2 * sqrt(Kw_R_v * P.m1_R));

    c_wh_LS_F = 0.5 * (c_wh_F(1, :) + c_wh_F(2, :));
    c_wh_HS_F = 0.5 * (c_wh_F(3, :) + c_wh_F(4, :));
    c_wh_LS_R = 0.5 * (c_wh_R(1, :) + c_wh_R(2, :));
    c_wh_HS_R = 0.5 * (c_wh_R(3, :) + c_wh_R(4, :));

    C_heave_LS_F = 2 * c_wh_LS_F; C_heave_HS_F = 2 * c_wh_HS_F;
    C_heave_LS_R = 2 * c_wh_LS_R; C_heave_HS_R = 2 * c_wh_HS_R;

    C_roll_LS_F = c_wh_LS_F * P.T_F^2 / 2; C_roll_HS_F = c_wh_HS_F * P.T_F^2 / 2;
    C_roll_LS_R = c_wh_LS_R * P.T_R^2 / 2; C_roll_HS_R = c_wh_HS_R * P.T_R^2 / 2;
    C_roll_LS_tot = C_roll_LS_F + C_roll_LS_R;
    C_roll_HS_tot = C_roll_HS_F + C_roll_HS_R;
    zeta_roll_LS  = C_roll_LS_tot ./ (2 * sqrt(K_roll_tot_v * M.theta_x_RC));
    zeta_roll_HS  = C_roll_HS_tot ./ (2 * sqrt(K_roll_tot_v * M.theta_x_RC));

    % 3. Aero hasmagassag sebesseg fuggvenyeben (Tab 3: Aerodinamika)
    v_aero_kmh = 0:2:max(60, P.v_max_kmh);
    F_down_tot = 0.5 * P.rho_air * P.CLA * (v_aero_kmh / 3.6).^2;
    F_down_F   = F_down_tot * P.aero_distr_F;
    F_down_R   = F_down_tot * (1 - P.aero_distr_F);

    K_heave_F_func = @(x) 2 * (S.kF * P.valtoszam) ./ core.mrv(S.fSpF, x).^2 + S.KhvF ./ core.mrv(S.fAbF, x).^2;
    K_heave_R_func = @(x) 2 * (S.kR * P.valtoszam) ./ core.mrv(S.fSpR, x).^2 + S.KhvR ./ core.mrv(S.fAbR, x).^2;
    x_grid = linspace(0, 0.060, 401);
    F_ax_F = cumtrapz(x_grid, K_heave_F_func(x_grid));
    F_ax_R = cumtrapz(x_grid, K_heave_R_func(x_grid));
    x_aero_F = interp1(F_ax_F, x_grid, F_down_F, 'pchip', 'extrap');
    x_aero_R = interp1(F_ax_R, x_grid, F_down_R, 'pchip', 'extrap');
    xt_aero_F = F_down_F / (2 * P.K_Tire);
    xt_aero_R = F_down_R / (2 * P.K_Tire);
    dh_F_mm  = -1000 * (x_aero_F + xt_aero_F);
    dh_R_mm  = -1000 * (x_aero_R + xt_aero_R);
    h_F_mm   = P.h_static_F_mm + dh_F_mm;
    h_R_mm   = P.h_static_R_mm + dh_R_mm;
    K_heave_F_v = K_heave_F_func(x_aero_F);
    K_heave_R_v = K_heave_R_func(x_aero_R);

    % 4. Jacking parametrikus lefolyas a_lat = 0..a_lat_g (Tab 1: Jacking Hatas)
    KhF0_jack = 2 * (S.kF * P.valtoszam) / core.mrv(S.fSpF, 0)^2 + S.KhvF / core.mrv(S.fAbF, 0)^2;
    KhR0_jack = 2 * (S.kR * P.valtoszam) / core.mrv(S.fSpR, 0)^2 + S.KhvR / core.mrv(S.fAbR, 0)^2;
    alat_sweep_g = linspace(0, max(2.5, P.a_lat_g), 60);
    dh_jack_sweep_mm = zeros(size(alat_sweep_g));
    h_CG_dyn_mm      = zeros(size(alat_sweep_g));
    for k = 1:numel(alat_sweep_g)
        Fy_k = P.m_SM * alat_sweep_g(k) * P.g;
        dhF_c = 0; dhR_c = 0;
        for it = 1:6
            hF_c = S.hRC_F + P.k_RC_F * P.DYN_HEIGHT * (dhF_c - (M.xaero_cor_F - M.xt_cor_F)) - P.DYN_HEIGHT * M.xt_cor_F;
            hR_c = S.hRC_R + P.k_RC_R * P.DYN_HEIGHT * (dhR_c - (M.xaero_cor_R - M.xt_cor_R)) - P.DYN_HEIGHT * M.xt_cor_R;
            dhF_c = (Fy_k * P.distrF       * (hF_c / (P.T_F / 2))) / KhF0_jack;
            dhR_c = (Fy_k * (1 - P.distrF) * (hR_c / (P.T_R / 2))) / KhR0_jack;
        end
        dh_c = P.distrF * dhF_c + (1 - P.distrF) * dhR_c;
        dh_jack_sweep_mm(k) = 1000 * dh_c;
        h_CG_dyn_mm(k)      = 1000 * (P.h_CG_total + dh_c);
    end

    % 5. Kerekut menti damper & A_RMS analizis (Tab 7..16)
    eval_pts_mm = -30:2:30;
    x_m = eval_pts_mm / 1000;
    Kwh_F_fn = @(x) (S.kF * P.valtoszam) ./ core.mrv(S.fSpF, x).^2 + S.KhvF ./ (2 * core.mrv(S.fAbF, x).^2);
    Kwh_R_fn = @(x) (S.kR * P.valtoszam) ./ core.mrv(S.fSpR, x).^2 + S.KhvR ./ (2 * core.mrv(S.fAbR, x).^2);
    RF = core.analyze_axle_travel(P.m1_F, P.m2_F, S.fSpF, Kwh_F_fn, P.C, O.XI_TARGET(:, 1), P.K_Tire, O.F_VEC, x_m);
    RR = core.analyze_axle_travel(P.m1_R, P.m2_R, S.fSpR, Kwh_R_fn, P.C, O.XI_TARGET(:, 2), P.K_Tire, O.F_VEC, x_m);

    % 6. Tranziens (idobeli) atterhelodes modell (Tab 5: Tranziens Atterhelodes)
    t_tr = linspace(0, 1.0, 201);
    tau  = max(1e-3, O.TAU_STEER);
    a_lat_t = P.a_lat * (1 - exp(-t_tr / tau));
    K_roll_eq = K_roll_tot_v(eq_idx);
    I_xx_RC   = M.theta_x_RC;
    C_roll_tr = C_roll_LS_tot(eq_idx);
    zeta_tr   = C_roll_tr / (2 * sqrt(K_roll_eq * I_xx_RC));

    phi_t = zeros(size(t_tr)); phi_dot_t = zeros(size(t_tr));
    dt = t_tr(2) - t_tr(1);
    for k = 1:numel(t_tr)-1
        M_t1 = P.m_SM * a_lat_t(k) * M.dz_dyn;
        M_t2 = P.m_SM * a_lat_t(k+1) * M.dz_dyn;
        M_tm = 0.5 * (M_t1 + M_t2);
        f2 = @(a, b, Mt) (Mt - C_roll_tr * b - K_roll_eq * a) / I_xx_RC;
        k1a = phi_dot_t(k);                        k1b = f2(phi_t(k), phi_dot_t(k), M_t1);
        k2a = phi_dot_t(k) + 0.5*dt*k1b;           k2b = f2(phi_t(k)+0.5*dt*k1a, k2a, M_tm);
        k3a = phi_dot_t(k) + 0.5*dt*k2b;           k3b = f2(phi_t(k)+0.5*dt*k2a, k3a, M_tm);
        k4a = phi_dot_t(k) + dt*k3b;               k4b = f2(phi_t(k)+dt*k3a, k4a, M_t2);
        phi_t(k+1)     = phi_t(k)     + dt/6 * (k1a + 2*k2a + 2*k3a + k4a);
        phi_dot_t(k+1) = phi_dot_t(k) + dt/6 * (k1b + 2*k2b + 2*k3b + k4b);
    end

    dFz_geom_F_t  = (P.m_SM * a_lat_t * P.distrF * M.hRC_F_dyn) / P.T_F;
    dFz_geom_R_t  = (P.m_SM * a_lat_t * (1 - P.distrF) * M.hRC_R_dyn) / P.T_R;
    dFz_NSM_F_t   = (2 * P.m_NSM_F * a_lat_t * P.h_CG_NSM) / P.T_F;
    dFz_NSM_R_t   = (2 * P.m_NSM_R * a_lat_t * P.h_CG_NSM) / P.T_R;
    M_elast_tot_t = K_roll_eq * phi_t + C_roll_tr * phi_dot_t;
    dFz_elast_F_t = (M_elast_tot_t / P.T_F) * (M.MD / 100);
    dFz_elast_R_t = (M_elast_tot_t / P.T_R) * ((100 - M.MD) / 100);
    dFz_tot_F_t   = dFz_geom_F_t + dFz_elast_F_t + dFz_NSM_F_t;
    dFz_tot_R_t   = dFz_geom_R_t + dFz_elast_R_t + dFz_NSM_R_t;
    TLTD_t = zeros(size(t_tr));
    MN_t   = zeros(size(t_tr));
    for k = 1:numel(t_tr)
        if (dFz_tot_F_t(k) + dFz_tot_R_t(k)) > 0.1
            TLTD_t(k) = 100 * dFz_tot_F_t(k) / (dFz_tot_F_t(k) + dFz_tot_R_t(k));
        else
            TLTD_t(k) = TLTD_vec(1);
        end
        dMF = dFz_elast_F_t(k) * P.T_F;
        dMR = dFz_elast_R_t(k) * P.T_R;
        if (dMF + dMR) > 0.1
            MN_t(k) = 100 * dMF / (dMF + dMR);
        else
            MN_t(k) = M.MD;
        end
    end

    % Eredmeny osszeallitasa (function handle-ok nelkul a tiszta .mat menteshez)
    S_save = rmfield(S, {'fSpF', 'fSpR', 'fAbF', 'fAbR'});
    M_save = rmfield(M, {'S0'});

    res = struct();
    res.kind         = 'Calc';
    res.model_type   = model_type;
    res.note         = note_str;
    res.timestamp    = datestr(now, 'yyyy-mm-dd HH:MM:SS'); %#ok<TNOW1,DATST>
    res.elapsed      = toc(t0);
    res.cfg          = cfg;
    res.C_mat        = C_mat;
    res.mr_curves    = mr_curves;
    res.S            = S_save;
    res.E            = E;
    res.E.M          = M_save;
    res.M            = M_save;
    res.X            = X;
    res.handover_hdr  = st_hdr;
    res.handover_rows = st_rows;
    res.XI_TARGET    = O.XI_TARGET;
    res.regime_names = P.regime_names;
    res.regime_short = P.regime_short;
    res.c_sel_F      = c_sel_F;
    res.c_sel_R      = c_sel_R;
    res.m1_F         = P.m1_F;
    res.m1_R         = P.m1_R;

    res.roll = struct('phi_deg', phi_vec_deg, 'eq_idx', eq_idx, ...
        'MN', MN_vec, 'MD', MD_vec, 'TLTD', TLTD_vec, ...
        'K_roll_F', K_roll_F_v, 'K_roll_R', K_roll_R_v, 'K_roll_tot', K_roll_tot_v, ...
        'Kw_F', Kw_F_v, 'Kw_R', Kw_R_v, 'f_ride_F', f_ride_F_v, 'f_ride_R', f_ride_R_v, ...
        'f_roll', f_roll_v, 'M_sum', M_sum_v, 'M_roll_target', S0.M_roll, ...
        'xi_F', xi_F_roll, 'xi_R', xi_R_roll, ...
        'C_heave_LS_F', C_heave_LS_F, 'C_heave_HS_F', C_heave_HS_F, ...
        'C_heave_LS_R', C_heave_LS_R, 'C_heave_HS_R', C_heave_HS_R, ...
        'C_roll_LS_F', C_roll_LS_F, 'C_roll_HS_F', C_roll_HS_F, ...
        'C_roll_LS_R', C_roll_LS_R, 'C_roll_HS_R', C_roll_HS_R, ...
        'C_roll_LS_tot', C_roll_LS_tot, 'C_roll_HS_tot', C_roll_HS_tot, ...
        'zeta_roll_LS', zeta_roll_LS, 'zeta_roll_HS', zeta_roll_HS);

    res.aero = struct('v_kmh', v_aero_kmh, 'F_down_tot', F_down_tot, 'F_down_F', F_down_F, 'F_down_R', F_down_R, ...
        'h_F_mm', h_F_mm, 'h_R_mm', h_R_mm, 'dh_F_mm', dh_F_mm, 'dh_R_mm', dh_R_mm, ...
        'K_heave_F_v', K_heave_F_v, 'K_heave_R_v', K_heave_R_v);

    res.jack = struct('alat_g', alat_sweep_g, 'dh_mm', dh_jack_sweep_mm, 'h_CG_dyn_mm', h_CG_dyn_mm);
    res.travel = struct('x_mm', eval_pts_mm, 'RF', RF, 'RR', RR);
    res.transient = struct('t', t_tr, 'alat_g', a_lat_t / P.g, 'phi_deg', rad2deg(phi_t), ...
        'zeta_roll', zeta_tr, 'dFz_geom_F', dFz_geom_F_t, 'dFz_geom_R', dFz_geom_R_t, ...
        'dFz_elast_F', dFz_elast_F_t, 'dFz_elast_R', dFz_elast_R_t, ...
        'TLTD_t', TLTD_t, 'MN_t', MN_t);

    res.out_files = struct();
    if save_outputs
        stamp = datestr(now, 'yyyymmdd_HHMMSS'); %#ok<TNOW1,DATST>
        base_nm = sprintf('Calc_%s', model_type);
        mat_name = mio.next_version_name(p.output, base_nm, '.mat');
        [~, stem, ~] = fileparts(mat_name);
        mat_path = fullfile(p.output, mat_name);
        xlsx_path = fullfile(p.output, [stem '.xlsx']);

        summary_tbl = {
            'Paraméter', 'Érték', 'Mértékegység';
            'Futómű típus', model_type, '-';
            'Megjegyzés', note_str, '-';
            'Megfelel minden korlátnak', core.ternary(E.maxviol <= O.FEAS_TOL, 'IGEN', 'NEM'), '-';
            'Célfüggvény J', E.J, '-';
            'Max korlátsértés', E.maxviol, '-';
            'Egyensúlyi dőlés (F / R)', sprintf('%.3f / %.3f', M.phiF_deg, M.phiR_deg), 'deg';
            'Magic Number (MN / MD)', sprintf('%.3f / %.3f', M.MN, M.MD), '%';
            'TLTD (Első arány)', M.TLTD, '%';
            'Ride frekvencia (F / R)', sprintf('%.3f / %.3f', M.fF, M.fR), 'Hz';
            'Roll frekvencia', M.f_roll, 'Hz';
            'Dőlésgradiens', M.roll_grad, 'deg/g';
            'Jacking', 1000 * M.dh_jack, 'mm';
            'Geometriai terhelésátadás', M.GEO_SHARE, '%';
            'Szlalom fáziskésés', E.Rd.lag_deg, 'deg';
            'Min hasmagasság (F / R)', sprintf('%.3f / %.3f', X.h_min_F, X.h_min_R), 'mm';
            'Damper löket (F / R)', sprintf('%.3f / %.3f', X.S_F, X.S_R), 'mm';
            'Statikus damper hossz (F / R)', sprintf('%.3f / %.3f', X.L_stat_F, X.L_stat_R), 'mm';
        };
        try
            writecell(summary_tbl, xlsx_path, 'Sheet', 'Osszefoglalo');
            writecell([st_hdr; st_rows], xlsx_path, 'Sheet', 'Strukturalis_atadas');
        catch
        end

        mr_files = mio.write_all_four(p.output, model_type, x_mm, ...
            mr_curves.Spring_F, mr_curves.Spring_R, mr_curves.ARB_F, mr_curves.ARB_R, true);
        core.write_handover_txt(fullfile(p.output, [stem '_Handover.txt']), 1, S, E, X, P, O, stamp);

        res.out_files.mat  = mat_path;
        res.out_files.xlsx = xlsx_path;
        res.out_files.mr   = mr_files;
        save(mat_path, 'res');
    end
end

function c = parse_clicks(val)
    if isnumeric(val)
        c = round(val(:)');
    else
        c = round(str2num(char(string(val)))); %#ok<ST2NM>
    end
    if numel(c) ~= 4 || any(~isfinite(c))
        c = [4 4 3 3];
    end
    c = max(1, min(6, c));
end
