function tools = sd_run_quarter_tools()
%SD_RUN_QUARTER_TOOLS A Suspension 2027 negyedjarmu, damper, sweep es RC eszkozei.
%   Minden nem-optimalizalo szamolas kozvetlenul a fo bemenetekbol (cfg, C_mat, mr_curves)
%   indul ki, es a valos fizikai kepleteket hasznalja (tengelyenkenti sarki tomeg + gumi soros merevseg).

    tools.damper_setups = @run_damper_setups;
    tools.arms_freq     = @run_arms_freq;
    tools.arms_optim    = @run_arms_optim;
    tools.freq_sweep    = @run_freq_sweep;
    tools.rc_sweep      = @run_rc_sweep;
end

function mr0 = static_mr(x_mm, y_mr)
    mr0 = max(interp1(x_mm(:), y_mr(:), 0, 'pchip', 'extrap'), 0.05);
end

function c = parse_clicks(val)
    if isnumeric(val), c = round(val(:)'); else, c = round(str2num(char(string(val)))); end %#ok<ST2NM>
    if numel(c) ~= 4 || any(~isfinite(c)), c = [4 4 3 3]; end
    c = max(1, min(6, c));
end

function res = run_damper_setups(cfg, C_mat, mr_curves, opts)
%RUN_DAMPER_SETUPS DamperSetups.m — Kozvetlenul a fo bemenetekbol (cfg, C_mat, mr_curves).
    core = sd_core_model();
    pio  = sd_params_io();
    [P, O] = pio.build_P_O(cfg, C_mat);

    % Bemeneti parameterekbol:
    f_ride_F_tgt = O.F_RIDE_TARGET(1);
    f_ride_R_tgt = O.F_RIDE_TARGET(2);
    K_sp_F_ch    = cfg.K_spring_F;
    K_sp_R_ch    = cfg.K_spring_R;
    K_spring_vec = unique([O.SPRING_LIST_F(:); O.SPRING_LIST_R(:); K_sp_F_ch; K_sp_R_ch])';
    xi_tgt_F     = O.XI_TARGET(:, 1);
    xi_tgt_R     = O.XI_TARGET(:, 2);
    prog_factor  = opts.prog_factor;
    f_vec        = linspace(0, 50, 300);

    % Aktualis statikus MR a betoltott MR gorbekbol (x = 0)
    MR_F_in = static_mr(mr_curves.x, mr_curves.Spring_F);
    MR_R_in = static_mr(mr_curves.x, mr_curves.Spring_R);

    % Cel ride frekvenciahoz tartozo kerek- es rugomerevseg (gumi soros merevseggel!)
    K_ride_F_tgt = (2 * pi * f_ride_F_tgt)^2 * P.m1_F;
    K_ride_R_tgt = (2 * pi * f_ride_R_tgt)^2 * P.m1_R;
    K_wheel_F_tgt = (K_ride_F_tgt * P.K_Tire) / max(P.K_Tire - K_ride_F_tgt, 100);
    K_wheel_R_tgt = (K_ride_R_tgt * P.K_Tire) / max(P.K_Tire - K_ride_R_tgt, 100);
    MR_F_for_tgt  = sqrt((K_sp_F_ch * P.valtoszam) / K_wheel_F_tgt);
    MR_R_for_tgt  = sqrt((K_sp_R_ch * P.valtoszam) / K_wheel_R_tgt);

    x_wheel_mm  = mr_curves.x(:)';
    x_wheel_m   = x_wheel_mm / 1000;
    MR_target_F = sqrt((K_sp_F_ch * P.valtoszam) ./ (K_wheel_F_tgt * (1 + prog_factor * x_wheel_m.^2)));
    MR_target_R = sqrt((K_sp_R_ch * P.valtoszam) ./ (K_wheel_R_tgt * (1 + prog_factor * x_wheel_m.^2)));

    % A tenylegesen betoltott statikus MR-rel elemezzuk a damper matrixot!
    [xi_act_F, xi_opt_F, f_ride_F_vec, best_t_F, best_a_F, ARMS_F] = analyze_axle_ds(...
        P.m1_F, P.m2_F, MR_F_in, K_spring_vec, C_mat, xi_tgt_F, P.K_Tire, f_vec, P.valtoszam, core);
    [xi_act_R, xi_opt_R, f_ride_R_vec, best_t_R, best_a_R, ARMS_R] = analyze_axle_ds(...
        P.m1_R, P.m2_R, MR_R_in, K_spring_vec, C_mat, xi_tgt_R, P.K_Tire, f_vec, P.valtoszam, core);

    res = struct('kind', 'DamperSetups', ...
        'MR_F_fix', MR_F_in, 'MR_R_fix', MR_R_in, ...
        'MR_F_for_tgt', MR_F_for_tgt, 'MR_R_for_tgt', MR_R_for_tgt, ...
        'x_wheel_mm', x_wheel_mm, 'MR_target_F', MR_target_F, 'MR_target_R', MR_target_R, ...
        'MR_in_F', mr_curves.Spring_F(:)', 'MR_in_R', mr_curves.Spring_R(:)', ...
        'K_spring_vec', K_spring_vec, 'xi_target', xi_tgt_F, 'xi_target_R', xi_tgt_R, ...
        'regime_names', {P.regime_names}, ...
        'F', struct('xi_act', xi_act_F, 'xi_opt', xi_opt_F, 'f_ride', f_ride_F_vec, 'best_tgt', best_t_F, 'best_arms', best_a_F, 'ARMS', ARMS_F), ...
        'R', struct('xi_act', xi_act_R, 'xi_opt', xi_opt_R, 'f_ride', f_ride_R_vec, 'best_tgt', best_t_R, 'best_arms', best_a_R, 'ARMS', ARMS_R));
end

function [xi_act, xi_opt, f_ride_vec, best_t, best_a, ARMS] = analyze_axle_ds(m1, m2, MR, K_vec, C_mat, xi_tgt, Kt, f_vec, vt, core)
    ns = numel(K_vec);
    xi_act = zeros(4, 6, ns);
    ARMS   = zeros(4, 6, ns);
    xi_opt = zeros(1, ns);
    f_ride_vec = zeros(1, ns);
    best_t = zeros(4, ns);
    best_a = zeros(4, ns);
    for k = 1:ns
        Kw = (K_vec(k) * vt) / MR^2;
        Kride = (Kw * Kt) / (Kw + Kt);
        f_ride_vec(k) = (1 / (2 * pi)) * sqrt(Kride / m1);
        xi_opt(k) = core.calculate_ARMS_optimum(Kw, m1, m2, Kt, f_vec);
        cc = 2 * sqrt(Kw * m1);
        xi_m = C_mat ./ (MR^2 * cc);
        xi_act(:, :, k) = xi_m;
        A_m = reshape(core.arms_vec(xi_m(:), Kw, m1, m2, Kt, f_vec), 4, 6);
        ARMS(:, :, k) = A_m;
        for r = 1:4
            [~, best_t(r, k)] = min(abs(xi_m(r, :) - xi_tgt(r)));
            [~, best_a(r, k)] = min(A_m(r, :));
        end
    end
end

function res = run_arms_freq(cfg, C_mat, mr_curves, opts)
%RUN_ARMS_FREQ ARMS_Freq_plot.m — Kozvetlenul a fo bemenetekbol (tengely, K_spring, MR(0), m1, m2, K_Tire).
    pio = sd_params_io();
    [P, ~] = pio.build_P_O(cfg, C_mat);
    is_rear = strcmpi(strtrim(opts.axle), 'Rear');

    if is_rear
        m1 = P.m1_R; m2 = P.m2_R; K_lbs = cfg.K_spring_R;
        MR = static_mr(mr_curves.x, mr_curves.Spring_R);
        clicks = parse_clicks(cfg.CLICK_R);
        ax_lbl = 'Rear';
    else
        m1 = P.m1_F; m2 = P.m2_F; K_lbs = cfg.K_spring_F;
        MR = static_mr(mr_curves.x, mr_curves.Spring_F);
        clicks = parse_clicks(cfg.CLICK_F);
        ax_lbl = 'Front';
    end

    K_wheel_s = (K_lbs * P.valtoszam) / MR^2;
    Kt = P.K_Tire;
    c_crit = 2 * sqrt(K_wheel_s * m1);

    f = linspace(0, 50, 600);
    w = 2 * pi * f;
    c_vec = opts.c_vec;
    nC = numel(c_vec);

    M = [m1, 0; 0, m2];
    K_mat = [K_wheel_s, -K_wheel_s; -K_wheel_s, K_wheel_s + Kt];
    [~, D] = eig(K_mat, M);
    f_eig = sort(sqrt(diag(D)) / (2 * pi));

    A_f_mat = zeros(nC, numel(f));
    A_RMS_vec = zeros(1, nC);
    xi_vec = zeros(1, nC);

    for i = 1:nC
        cw = c_vec(i) / MR^2;
        xi_vec(i) = cw / c_crit;
        A11 = K_wheel_s - m1 * w.^2 + 1i * cw * w;
        A22 = K_wheel_s + Kt - m2 * w.^2 + 1i * cw * w;
        A12 = -(K_wheel_s + 1i * cw * w);
        Z2  = A11 * Kt ./ (A11 .* A22 - A12.^2);
        A_f = abs(Kt * (Z2 - 1));
        A_f_mat(i, :) = A_f;
        A_RMS_vec(i)  = sqrt((1 / (f(end) - f(1))) * trapz(f, A_f.^2));
    end

    % Aktualis damper beallitas (LSR/LSC atlag)
    c_act = 0.5 * (C_mat(1, clicks(1)) + C_mat(2, clicks(2)));
    xi_act = (c_act / MR^2) / c_crit;

    res = struct('kind', 'ARMS_Freq', 'axle', ax_lbl, 'f', f, 'c_vec', c_vec, 'xi_vec', xi_vec, ...
        'A_f_mat', A_f_mat, 'A_RMS_vec', A_RMS_vec, 'f_eig', f_eig, ...
        'MR', MR, 'K_spring_lbs', K_lbs, 'c_act', c_act, 'xi_act', xi_act);
end

function res = run_arms_optim(cfg, C_mat, mr_curves, opts)
%RUN_ARMS_OPTIM ARMS_Optim.m — fmincon negyedjarmu ride frekvencia maximalizalas (gumi soros merevseggel).
    core = sd_core_model();
    pio  = sd_params_io();
    [P, O] = pio.build_P_O(cfg, C_mat);
    is_rear = strcmpi(strtrim(opts.axle), 'Rear');

    if is_rear
        m1 = P.m1_R; m2 = P.m2_R; K0 = cfg.K_spring_R;
        MR0 = static_mr(mr_curves.x, mr_curves.Spring_R);
        xi_tgt = mean(O.XI_TARGET(1:2, 2));
    else
        m1 = P.m1_F; m2 = P.m2_F; K0 = cfg.K_spring_F;
        MR0 = static_mr(mr_curves.x, mr_curves.Spring_F);
        xi_tgt = mean(O.XI_TARGET(1:2, 1));
    end

    vt = P.valtoszam;
    Kt = P.K_Tire;
    f  = linspace(0, 50, 300);

    lb = [opts.MR_min, opts.K_min, opts.c_min];
    ub = [opts.MR_max, opts.K_max, opts.c_max];
    x0 = max(lb, min(ub, [MR0, K0, 2000]));

    fopts = optimoptions('fmincon', 'Display', 'off', 'Algorithm', 'sqp', ...
        'StepTolerance', 1e-6, 'OptimalityTolerance', 1e-5, 'ConstraintTolerance', 1e-3);

    [x_opt, ~, exitflag] = fmincon(@obj, x0, [], [], [], [], lb, ub, @nonlcon, fopts);

    MR_opt = x_opt(1); K_opt = x_opt(2); c_opt = x_opt(3);
    Kw_opt = (K_opt * vt) / MR_opt^2;
    Kr_opt = (Kw_opt * Kt) / (Kw_opt + Kt);
    cc_opt = 2 * sqrt(Kw_opt * m1);
    xi_act_opt = (c_opt / MR_opt^2) / cc_opt;
    f_ride_opt = (1 / (2 * pi)) * sqrt(Kr_opt / m1);

    xi_grid = linspace(0.1, 1.2, 100);
    A_RMS_vec = core.arms_vec(xi_grid, Kw_opt, m1, m2, Kt, f);
    xi_curve_min = core.calculate_ARMS_optimum(Kw_opt, m1, m2, Kt, f);

    res = struct('kind', 'ARMS_Optim', 'MR_opt', MR_opt, 'K_opt', K_opt, 'c_opt', c_opt, ...
        'f_ride_opt', f_ride_opt, 'xi_actual', xi_act_opt, 'xi_curve_min', xi_curve_min, ...
        'xi_target', xi_tgt, 'xi_grid', xi_grid, 'A_RMS_vec', A_RMS_vec, 'exitflag', exitflag);

    function cost = obj(x)
        Kw = (x(2) * vt) / x(1)^2;
        Kr = (Kw * Kt) / (Kw + Kt);
        cost = -(1 / (2 * pi)) * sqrt(Kr / m1);
    end
    function [c, ceq] = nonlcon(x)
        c = [];
        Kw = (x(2) * vt) / x(1)^2;
        cw = x(3) / x(1)^2;
        cc = 2 * sqrt(Kw * m1);
        xi_act = cw / cc;
        xi_min = core.calculate_ARMS_optimum(Kw, m1, m2, Kt, f);
        ceq = [xi_act - xi_tgt; xi_min - xi_tgt];
    end
end

function res = run_freq_sweep(cfg, C_mat, mr_curves, opts)
%RUN_FREQ_SWEEP Freq_plot.m + SpringAndDamperSweep.m — Kozvetlenul a fo bemenetekbol!
    pio = sd_params_io();
    [P, O] = pio.build_P_O(cfg, C_mat);
    is_rear = strcmpi(strtrim(opts.axle), 'Rear');

    if is_rear
        m1 = P.m1_R; Ks_vec = unique([O.SPRING_LIST_R(:); cfg.K_spring_R])';
        MRb = static_mr(mr_curves.x, mr_curves.Spring_R);
        test_K = cfg.K_spring_R;
        cl = parse_clicks(cfg.CLICK_R);
        xi_tgt = mean(O.XI_TARGET(1:2, 2));
        ax_lbl = 'Rear';
    else
        m1 = P.m1_F; Ks_vec = unique([O.SPRING_LIST_F(:); cfg.K_spring_F])';
        MRb = static_mr(mr_curves.x, mr_curves.Spring_F);
        test_K = cfg.K_spring_F;
        cl = parse_clicks(cfg.CLICK_F);
        xi_tgt = mean(O.XI_TARGET(1:2, 1));
        ax_lbl = 'Front';
    end

    vt = P.valtoszam;
    Kt = P.K_Tire;
    test_c = 0.5 * (C_mat(1, cl(1)) + C_mat(2, cl(2)));

    % 1. Freq_plot: f_ride vs MR (gumi soros merevseggel!)
    MR_vec = linspace(opts.MR_min, opts.MR_max, 40);
    f_ride_mr = zeros(numel(Ks_vec), numel(MR_vec));
    for j = 1:numel(Ks_vec)
        Kw = (Ks_vec(j) * vt) ./ (MR_vec.^2);
        Kr = (Kt .* Kw) ./ (Kt + Kw);
        f_ride_mr(j, :) = (1 / (2 * pi)) * sqrt(Kr / m1);
    end

    % 2. SpringAndDamperSweep: K_spring x c_damper tuning map (valos K_ride-dal!)
    K_grid_vec = linspace(opts.K_map_min, opts.K_map_max, 60);
    c_grid_vec = linspace(opts.c_map_min, opts.c_map_max, 60);
    [Kg, cg] = meshgrid(K_grid_vec, c_grid_vec);
    Kw_g = (Kg * vt) / MRb^2;
    Kr_g = (Kt .* Kw_g) ./ (Kt + Kw_g);
    cw_g = cg / MRb^2;
    f_ride_g = (1 / (2 * pi)) * sqrt(Kr_g / m1);
    xi_g = cw_g ./ (2 * sqrt(Kw_g * m1));

    % Aktualis bemeneti munkapont ertekelese
    tKw = (test_K * vt) / MRb^2;
    tKr = (Kt * tKw) / (Kt + tKw);
    tcw = test_c / MRb^2;
    test_f_ride = (1 / (2 * pi)) * sqrt(tKr / m1);
    test_xi     = tcw / (2 * sqrt(tKw * m1));

    res = struct('kind', 'FreqSweep', 'axle', ax_lbl, ...
        'MR_vec', MR_vec, 'Ks_vec', Ks_vec, 'f_ride_mr', f_ride_mr, ...
        'Kg', Kg, 'cg', cg, 'f_ride_g', f_ride_g, 'xi_g', xi_g, 'MR_baseline', MRb, ...
        'xi_target', xi_tgt, 'test_K', test_K, 'test_c', test_c, ...
        'test_f_ride', test_f_ride, 'test_xi', test_xi);
end

function res = run_rc_sweep(cfg, opts)
%RUN_RC_SWEEP RC_calc.m — Geometriai atterhelodes (GLT) & Roll Axis 3D sweep (minden adat cfg-bol).
    m_SM  = cfg.m_SM;
    dF    = cfg.distrF;
    L     = cfg.L;
    b     = L * dF;
    T_F   = cfg.T_F;
    T_R   = cfg.T_R;
    a_lat = cfg.a_lat_g * cfg.g;
    h_CG_SM = cfg.h_CG_SM; % Rugozott tomeg CoG-ja a roll axis erokarhoz!

    hF_vec = linspace(opts.RC_F_sweep(1), opts.RC_F_sweep(2), 50);
    hR_vec = linspace(opts.RC_R_sweep(1), opts.RC_R_sweep(2), 50);
    [hFg, hRg] = meshgrid(hF_vec, hR_vec);

    theta_RA = atan((hFg - hRg) / L);
    h_RA_CG  = hRg + (hFg - hRg) * (b / L);
    d_perp   = (h_CG_SM - h_RA_CG) .* cos(theta_RA);

    valid = (d_perp >= opts.d_perp_min) & (d_perp <= opts.d_perp_max);
    dFzF = (m_SM * a_lat * dF .* hFg) / T_F;
    dFzR = (m_SM * a_lat * (1 - dF) .* hRg) / T_R;
    GLT  = (dFzF ./ (dFzF + dFzR)) * 100;
    GLT_filt = GLT;
    GLT_filt(~valid) = NaN;

    % Aktualis bemeneti RC munkapont (cfg.h_RC_F, cfg.h_RC_R)
    th_cur = atan((cfg.h_RC_F - cfg.h_RC_R) / L);
    hra_cur = cfg.h_RC_R + (cfg.h_RC_F - cfg.h_RC_R) * (b / L);
    dp_cur = (h_CG_SM - hra_cur) * cos(th_cur);
    dfzF_c = (m_SM * a_lat * dF * cfg.h_RC_F) / T_F;
    dfzR_c = (m_SM * a_lat * (1 - dF) * cfg.h_RC_R) / T_R;
    glt_cur = (dfzF_c / (dfzF_c + dfzR_c)) * 100;

    match_idx = find(valid & ...
        GLT >= opts.filt_GLT(1) & GLT <= opts.filt_GLT(2) & ...
        d_perp >= opts.filt_dperp(1) & d_perp <= opts.filt_dperp(2) & ...
        hFg >= opts.filt_RC_F(1) & hFg <= opts.filt_RC_F(2) & ...
        hRg >= opts.filt_RC_R(1) & hRg <= opts.filt_RC_R(2));

    nM = numel(match_idx);
    matches = zeros(nM, 4);
    for k = 1:nM
        ii = match_idx(k);
        matches(k, :) = [hFg(ii)*1000, hRg(ii)*1000, GLT(ii), d_perp(ii)*1000];
    end

    res = struct('kind', 'RCSweep', 'hFg_mm', hFg*1000, 'hRg_mm', hRg*1000, ...
        'GLT_filt', GLT_filt, 'd_perp_mm', d_perp*1000, 'matches', matches, 'opts', opts, ...
        'cur_RC_F_mm', cfg.h_RC_F*1000, 'cur_RC_R_mm', cfg.h_RC_R*1000, ...
        'cur_GLT', glt_cur, 'cur_dperp_mm', dp_cur*1000);
end
