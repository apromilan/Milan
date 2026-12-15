function out = opt_pro_run_linkage(model_type, pts_tbl, tgt, settings, progress_cb)
%OPT_PRO_RUN_LINKAGE Pro Rudazat optimalizalo:
%   - Heave es Roll ablakozas (Steer TELJES tartomanyban egyenletes 1.0 sullyal!)
%   - Opcionalis Deadband (toleranciasav)
%   - 1/N normalizalt cost a lepcsok kozotti osszehasonlithatosagert
%   - Uto-diagnosztika: Gorbenkenti RMS/Max/Cost% bontas, Aktiv Boundary lista, Jacobian Sensitivity

    if nargin < 5, progress_cb = []; end
    setappdata(0, 'OPT_STOP_FLAG', false);

    [C_init, K_init, WC_init] = opt_points_table_to_CK(model_type, pts_tbl);
    nC = size(C_init, 1);
    nK = size(K_init, 1);

    if isfield(settings, 'PointBounds') && isfield(settings.PointBounds, 'custom') && settings.PointBounds.custom
        pb = settings.PointBounds.Linkage;
        devC_min = pb(1:nC, [1 3 5]);
        devC_max = pb(1:nC, [2 4 6]);
        devK_min = pb(nC+1:nC+nK, [1 3 5]);
        devK_max = pb(nC+1:nC+nK, [2 4 6]);
    else
        bXY = settings.LinkageBoundChassisXY;
        bZ  = settings.LinkageBoundChassisZ;
        bU  = settings.LinkageBoundUpright;
        devC_min = repmat([-bXY, 0, -bZ], nC, 1); devC_max = repmat([bXY, 0, bZ], nC, 1);
        devC_min(5, :) = [0 0 0]; devC_max(5, :) = [0 0 0];
        devK_min = repmat([-bU, -bU, -bU], nK, 1); devK_max = repmat([bU, bU, bU], nK, 1);
    end

    x0 = [C_init(:); K_init(:)];
    lb = x0 + [devC_min(:); devK_min(:)];
    ub = x0 + [devC_max(:); devK_max(:)];

    opts_fs = optimoptions('fsolve', 'Display', 'off', 'MaxIterations', 250, ...
        'FunctionTolerance', 1e-12, 'StepTolerance', 1e-12, 'Algorithm', 'levenberg-marquardt');

    anti_name = 'AntiDive';
    if strcmpi(settings.AntiPitchMode, 'squat'), anti_name = 'AntiSquat'; end
    skip_mask = compute_skip_mask_p(C_init, K_init, model_type);

    % Pro beallitasok kiolvasasa (alapertelmezettekkel)
    pc = struct( ...
        'use_window',  get_s(settings, 'UseWindowing',   true), ...
        'use_deadband',get_s(settings, 'UseDeadband',    false), ...
        'db_camber',   get_s(settings, 'DeadbandCamber', 0.03), ...
        'db_toe',      get_s(settings, 'DeadbandToe',    0.03), ...
        'db_rc',       get_s(settings, 'DeadbandRC',     0.50), ...
        'db_anti',     get_s(settings, 'DeadbandAnti',   1.00), ...
        'db_trail',    0.50, ...
        'db_scrub',    0.50);

    g_c = prep_grid_p(tgt, settings, anti_name, -30:15:30, -30:15:30, -2:2:2, pc);
    g_m = prep_grid_p(tgt, settings, anti_name, -30:10:30, -30:10:30, -2:1:2, pc);
    g_f = prep_grid_p(tgt, settings, anti_name, -30:5:30,  -30:5:30,  -2:0.5:2, pc);

    C_idx = reshape(1:nC*3, nC, 3);
    K_idx = reshape(nC*3+1:nC*3+nK*3, nK, 3);
    struct_dirs = {
        C_idx(1:2, 3)', +0.70;
        C_idx(1:2, 3)', -0.70;
        C_idx(3:4, 3)', +0.70;
        C_idx(1:2, 1)', +0.70;
        C_idx(3:4, 1)', -0.70;
        K_idx(:)',      +0.40;
    };

    prob = struct( ...
        'x0',          x0, ...
        'lb',          lb, ...
        'ub',          ub, ...
        'res_coarse',  @(x) pro_residuals_p(x, nC, nK, model_type, WC_init, settings, opts_fs, g_c, pc), ...
        'res_medium',  @(x) pro_residuals_p(x, nC, nK, model_type, WC_init, settings, opts_fs, g_m, pc), ...
        'res_fine',    @(x) pro_residuals_p(x, nC, nK, model_type, WC_init, settings, opts_fs, g_f, pc), ...
        'nonlcon',     @(x) pro_nonlcon_p(x, nC, nK, model_type, WC_init, settings, skip_mask), ...
        'struct_dirs', {struct_dirs}, ...
        'default_alg', 'sqp');

    t0 = tic;
    [x_opt, fval, exitflag, solver_meta] = opt_hybrid_racing(prob, settings, progress_cb);
    elapsed = toc(t0);

    C_opt = reshape(x_opt(1:nC*3), [nC, 3]);
    K_opt = reshape(x_opt(nC*3+1:end), [nK, 3]);
    pts_opt_tbl = update_points_table_p(pts_tbl, model_type, C_opt, K_opt);

    dz_vec = -30:2:30; dy_vec = -30:2:30; dr_vec = -2:0.2:2;
    res_init = opt_sweep_kinematics(model_type, C_init, K_init, WC_init, [], [], settings, dz_vec, dy_vec, dr_vec);
    res_opt  = opt_sweep_kinematics(model_type, C_opt,  K_opt,  WC_init, [], [], settings, dz_vec, dy_vec, dr_vec);

    % --- PRO DIAGNOSZTIKA (RMS bontas, Aktiv boundary, Sensitivity) ---
    diag_info = build_pro_diagnostics(x_opt, lb, ub, res_opt, nC, nK, model_type, WC_init, tgt, settings, opts_fs, anti_name, g_f, pc);

    out = struct('stage', 'Linkage', 'model_type', model_type, ...
        'pts_opt_tbl', pts_opt_tbl, 'C_init', C_init, 'K_init', K_init, ...
        'C_opt', C_opt, 'K_opt', K_opt, 'WC', WC_init, ...
        'res_init', res_init, 'res_opt', res_opt, ...
        'fval', fval, 'exitflag', exitflag, 'elapsed', elapsed, ...
        'solver_meta', solver_meta, 'pro_diag', diag_info);
end

function v = get_s(s, fld, def)
    if isfield(s, fld), v = s.(fld); else, v = def; end
end

function diag_info = build_pro_diagnostics(x_opt, lb, ub, res_opt, nC, nK, model_type, WC_init, tgt, s, opts_fs, anti_name, g_f, pc)
    % 1. Gorbenkenti fizikai RMS + Max + Cost% bontas
    hz = res_opt.dz; sy = res_opt.dy; rr = res_opt.droll;
    mid_h = abs(hz) <= 15; mid_s = abs(sy) <= 15; mid_r = abs(rr) <= 1.0;

    defs = {
        'Camber (Heave)',     'deg', s.W_Camber,       res_opt.Camber,       hz, mid_h, 'Camber';
        'Toe (Heave)',        'deg', s.W_Toe,          res_opt.Toe,          hz, mid_h, 'Toe';
        'Roll Center Z',      'mm',  s.W_RC_Z,         res_opt.RC_Z,         hz, mid_h, 'RC_Z';
        anti_name,            '%',   s.W_AntiPitch,    res_opt.AntiPitch,    hz, mid_h, anti_name;
        'Camber (Steer)',     'deg', s.W_Camber_Steer, res_opt.Camber_Steer, sy, mid_s, 'Camber_Steer';
        'Toe (Steer)',        'deg', s.W_Toe_Steer,    res_opt.Toe_Steer,    sy, mid_s, 'Toe_Steer';
        'KPI (Steer)',        'deg', s.W_KPI,          res_opt.KPI,          sy, mid_s, 'KPI';
        'Caster (Steer)',     'deg', s.W_Caster,       res_opt.Caster,       sy, mid_s, 'Caster';
        'Mech Trail',         'mm',  s.W_Trail,        res_opt.MechTrail,    sy, mid_s, 'MechTrail';
        'Scrub Radius',       'mm',  s.W_Scrub,        res_opt.Scrub,        sy, mid_s, 'Scrub';
        'Ackermann',          '%',   s.W_Ackermann,    res_opt.Ackermann,    sy, mid_s, 'Ackermann';
        'Camber (Roll)',      'deg', s.W_Camber_Roll,  res_opt.Camber_Roll,  rr, mid_r, 'Camber_Roll';
        'Toe (Roll)',         'deg', s.W_Toe_Roll,     res_opt.Toe_Roll,     rr, mid_r, 'Toe_Roll';
    };

    rows_rms = {};
    costs = [];
    for k = 1:size(defs, 1)
        w = defs{k, 3};
        if w <= 0 || ~isfield(tgt.curves, defs{k, 7}), continue; end
        xq = defs{k, 5}; mid_m = defs{k, 6};
        c_t = tgt.curves.(defs{k, 7});
        y_t = interp1(c_t.x, c_t.y, xq, 'pchip', 'extrap');
        err = defs{k, 4} - y_t;
        valid = isfinite(err);
        if ~any(valid), continue; end
        err_v = err(valid);
        err_m = err(valid & mid_m);
        c_k = w * mean(err_v.^2);
        costs(end+1) = c_k; %#ok<AGROW>
        rows_rms(end+1, :) = {defs{k,1}, defs{k,2}, sqrt(mean(err_v.^2)), ...
            sqrt(mean(err_m.^2)), max(abs(err_v)), 0}; %#ok<AGROW>
    end
    tot_c = sum(costs);
    for k = 1:numel(costs)
        rows_rms{k, 6} = round(100 * costs(k) / max(tot_c, 1e-12), 1);
    end

    % 2. Aktiv boundary lista
    pt_labels = make_var_labels_p(model_type);
    free_idx = find((ub - lb) > 1e-9);
    rows_bnd = {};
    for ii = free_idx(:)'
        if abs(x_opt(ii) - lb(ii)) < 0.25
            rows_bnd(end+1, :) = {pt_labels{ii}, round(x_opt(ii), 2), round(lb(ii), 2), 'Alsó határ (LB)'}; %#ok<AGROW>
        elseif abs(x_opt(ii) - ub(ii)) < 0.25
            rows_bnd(end+1, :) = {pt_labels{ii}, round(x_opt(ii), 2), round(ub(ii), 2), 'Felső határ (UB)'}; %#ok<AGROW>
        end
    end

    % 3. Jacobian Sensitivity (Top 10 legerzekenyebb pont-irany)
    r0 = pro_residuals_p(x_opt, nC, nK, model_type, WC_init, s, opts_fs, g_f, pc);
    sens = zeros(numel(free_idx), 1);
    h = 1e-2;
    has_pool = ~isempty(gcp('nocreate')) && get_s(s, 'UseParallel', true);
    if has_pool
        parfor kk = 1:numel(free_idx)
            fi = free_idx(kk);
            xp = x_opt; xp(fi) = min(ub(fi), x_opt(fi) + h);
            dh = xp(fi) - x_opt(fi);
            if abs(dh) < 1e-9, xp(fi) = max(lb(fi), x_opt(fi) - h); dh = xp(fi) - x_opt(fi); end
            rp = pro_residuals_p(xp, nC, nK, model_type, WC_init, s, opts_fs, g_f, pc);
            sens(kk) = norm((rp - r0) / dh);
        end
    else
        for kk = 1:numel(free_idx)
            fi = free_idx(kk);
            xp = x_opt; xp(fi) = min(ub(fi), x_opt(fi) + h);
            dh = xp(fi) - x_opt(fi);
            if abs(dh) < 1e-9, xp(fi) = max(lb(fi), x_opt(fi) - h); dh = xp(fi) - x_opt(fi); end
            rp = pro_residuals_p(xp, nC, nK, model_type, WC_init, s, opts_fs, g_f, pc);
            sens(kk) = norm((rp - r0) / dh);
        end
    end
    [s_val, s_ord] = sort(sens, 'descend');
    n_top = min(10, numel(s_ord));
    rows_sens = cell(n_top, 3);
    for k = 1:n_top
        fi = free_idx(s_ord(k));
        rows_sens{k, 1} = k;
        rows_sens{k, 2} = pt_labels{fi};
        rows_sens{k, 3} = round(s_val(k), 3);
    end

    diag_info = struct('rows_rms', {rows_rms}, 'rows_bnd', {rows_bnd}, 'rows_sens', {rows_sens});
end

function g = prep_grid_p(tgt, s, anti_name, hz, sy, rr, pc)
    g = struct();
    g.use_heave = s.W_Camber > 0 || s.W_Toe > 0 || s.W_RC_Z > 0 || s.W_AntiPitch > 0;
    g.use_steer = s.W_Camber_Steer > 0 || s.W_Toe_Steer > 0 || s.W_KPI > 0 || ...
                  s.W_Caster > 0 || s.W_Trail > 0 || s.W_Scrub > 0 || s.W_Ackermann > 0;
    g.use_ack   = s.W_Ackermann > 0;
    g.use_roll  = s.W_Camber_Roll > 0 || s.W_Toe_Roll > 0;

    g.hz = hz; g.hz_pos = find(hz >= 0); [~, ord] = sort(hz(hz < 0), 'descend'); neg_i = find(hz < 0); g.hz_neg = neg_i(ord);
    g.sy = sy; g.sy_pos = find(sy >= 0); [~, ord] = sort(sy(sy < 0), 'descend'); neg_i = find(sy < 0); g.sy_neg = neg_i(ord);
    g.rr = rr; g.rr_pos = find(rr >= 0); [~, ord] = sort(rr(rr < 0), 'descend'); neg_i = find(rr < 0); g.rr_neg = neg_i(ord);

    % FONTOS: Ablakozas CSAK Heave-re es Roll-ra! Kormanyzas (Steer) TELJES tartomanyban 1.0!
    if pc.use_window
        g.wh = 0.35 + 0.65 * exp(-0.5 * (hz / 15).^2);
        g.wr = 0.35 + 0.65 * exp(-0.5 * (rr / 1.0).^2);
    else
        g.wh = ones(size(hz));
        g.wr = ones(size(rr));
    end
    g.ws = ones(size(sy));

    g.t_camber    = interp_c_p(tgt, 'Camber', hz);
    g.t_toe       = interp_c_p(tgt, 'Toe', hz);
    g.t_rc        = interp_c_p(tgt, 'RC_Z', hz);
    g.t_anti      = interp_c_p(tgt, anti_name, hz);
    g.t_camber_st = interp_c_p(tgt, 'Camber_Steer', sy);
    g.t_toe_st    = interp_c_p(tgt, 'Toe_Steer', sy);
    g.t_kpi       = interp_c_p(tgt, 'KPI', sy);
    g.t_caster    = interp_c_p(tgt, 'Caster', sy);
    g.t_trail     = interp_c_p(tgt, 'MechTrail', sy);
    g.t_scrub     = interp_c_p(tgt, 'Scrub', sy);
    g.t_ack       = interp_c_p(tgt, 'Ackermann', sy);
    g.t_camber_rl = interp_c_p(tgt, 'Camber_Roll', rr);
    g.t_toe_rl    = interp_c_p(tgt, 'Toe_Roll', rr);

    nh = (s.W_Camber > 0) + (s.W_Toe > 0) + (s.W_RC_Z > 0) + (s.W_AntiPitch > 0);
    ns_no_ack = (s.W_Camber_Steer > 0) + (s.W_Toe_Steer > 0) + (s.W_KPI > 0) + ...
                (s.W_Caster > 0) + (s.W_Trail > 0) + (s.W_Scrub > 0);
    nr = (s.W_Camber_Roll > 0) + (s.W_Toe_Roll > 0);
    n_ack = sum(abs(sy) > 1e-4) * double(g.use_ack);
    g.nh = nh; g.ns_no_ack = ns_no_ack; g.nr = nr;
    g.n_res = double(g.use_heave)*numel(hz)*nh + double(g.use_steer)*(numel(sy)*ns_no_ack + n_ack) + double(g.use_roll)*numel(rr)*nr;
    if g.n_res == 0, g.n_res = 1; end
    g.norm_f = 1 / sqrt(g.n_res);
end

function y = interp_c_p(tgt, nm, xq)
    if isfield(tgt.curves, nm)
        c = tgt.curves.(nm);
        y = interp1(c.x, c.y, xq, 'pchip', 'extrap');
    else
        y = zeros(size(xq));
    end
end

function e = apply_db_p(val, db, active)
    if ~active || db <= 0, e = val; return; end
    a = abs(val);
    if a <= db, e = 0; else, e = sign(val) * (a - db); end
end

function res_vec = pro_residuals_p(x, nC, nK, model_type, WC_init, s, opts_fs, g, pc)
    C = reshape(x(1:nC*3), [nC, 3]);
    K = reshape(x(nC*3+1:end), [nK, 3]);
    res_vec = zeros(g.n_res, 1);
    ptr = 0;
    db_on = logical(pc.use_deadband);

    [st0L, q0L] = opt_eval_state(model_type, C, K, WC_init, 0, 0, 0, s, opts_fs, 0);
    q0R = [];
    if g.use_steer && g.use_ack
        C_R0 = C; C_R0(:,2) = -C(:,2); K_R0 = K; K_R0(:,2) = -K(:,2); WC_R0 = WC_init; WC_R0(2) = -WC_init(2);
        [~, q0R] = opt_eval_state(model_type, C_R0, K_R0, WC_R0, 0, 0, 0, s, opts_fs, 0);
    end

    if g.use_heave && g.nh > 0
        pen = sqrt(1e6 / g.nh);
        for b = {g.hz_pos, g.hz_neg}
            qg = q0L;
            for idx = b{1}
                dz = g.hz(idx);
                if abs(dz) < 1e-9 && st0L.ok, st = st0L; qg = q0L;
                else, [st, qn] = opt_eval_state(model_type, C, K, WC_init, dz, 0, 0, s, opts_fs, 0, qg); if st.ok, qg = qn; end; end
                if ~st.ok, res_vec(ptr+1:ptr+g.nh) = pen; ptr = ptr + g.nh; continue; end
                wf = sqrt(g.wh(idx));
                if s.W_Camber > 0,    ptr=ptr+1; res_vec(ptr) = wf*sqrt(s.W_Camber)    * apply_db_p(st.camber     - g.t_camber(idx), pc.db_camber, db_on); end
                if s.W_Toe > 0,       ptr=ptr+1; res_vec(ptr) = wf*sqrt(s.W_Toe)       * apply_db_p(st.toe        - g.t_toe(idx),    pc.db_toe,    db_on); end
                if s.W_RC_Z > 0,      ptr=ptr+1; res_vec(ptr) = wf*sqrt(s.W_RC_Z)      * apply_db_p(st.rc_z       - g.t_rc(idx),     pc.db_rc,     db_on); end
                if s.W_AntiPitch > 0, ptr=ptr+1; res_vec(ptr) = wf*sqrt(s.W_AntiPitch) * apply_db_p(st.anti_pitch - g.t_anti(idx),   pc.db_anti,   db_on); end
            end
        end
    end

    if g.use_steer
        C_R = C; C_R(:,2) = -C(:,2); K_R = K; K_R(:,2) = -K(:,2); WC_R = WC_init; WC_R(2) = -WC_init(2);
        for b = {g.sy_pos, g.sy_neg}
            qgL = q0L; qgR = q0R;
            for idx = b{1}
                dy = g.sy(idx);
                has_ack_h = g.use_ack && abs(dy) > 1e-4;
                n_sl = g.ns_no_ack + double(has_ack_h);
                if n_sl == 0, continue; end
                pen = sqrt(1e6 / n_sl);
                if abs(dy) < 1e-9 && st0L.ok, stL = st0L; qgL = q0L;
                else, [stL, qn] = opt_eval_state(model_type, C, K, WC_init, 0, dy, 0, s, opts_fs, 0, qgL); if stL.ok, qgL = qn; end; end
                if ~stL.ok, res_vec(ptr+1:ptr+n_sl) = pen; ptr = ptr + n_sl; continue; end
                % Steer-re nincs ablakozas (teljes kormanyzasi tartomany 1.0 sullyal!)
                if s.W_Camber_Steer > 0, ptr=ptr+1; res_vec(ptr) = sqrt(s.W_Camber_Steer) * apply_db_p(stL.camber - g.t_camber_st(idx), pc.db_camber, db_on); end
                if s.W_Toe_Steer > 0,    ptr=ptr+1; res_vec(ptr) = sqrt(s.W_Toe_Steer)    * (stL.toe - g.t_toe_st(idx)); end
                if s.W_KPI > 0,          ptr=ptr+1; res_vec(ptr) = sqrt(s.W_KPI)          * (stL.kpi - g.t_kpi(idx)); end
                if s.W_Caster > 0,       ptr=ptr+1; res_vec(ptr) = sqrt(s.W_Caster)       * (stL.caster - g.t_caster(idx)); end
                if s.W_Trail > 0,        ptr=ptr+1; res_vec(ptr) = sqrt(s.W_Trail)        * apply_db_p(stL.trail - g.t_trail(idx), pc.db_trail, db_on); end
                if s.W_Scrub > 0,        ptr=ptr+1; res_vec(ptr) = sqrt(s.W_Scrub)        * apply_db_p(stL.scrub - g.t_scrub(idx), pc.db_scrub, db_on); end
                if has_ack_h
                    [stR, qRn] = opt_eval_state(model_type, C_R, K_R, WC_R, 0, dy, 0, s, opts_fs, 0, qgR);
                    if stR.ok, qgR = qRn; end
                    ptr = ptr + 1;
                    if ~stR.ok, res_vec(ptr) = 1000;
                    else
                        dL = abs(stL.toe); dR = abs(stR.toe);
                        if dL > dR, din = dL; dout = dR; else, din = dR; dout = dL; end
                        if abs(dout) > 1e-6
                            ideal = rad2deg(atan(s.Wheelbase / (s.Wheelbase / tan(deg2rad(dout)) - s.Trackwidth)));
                            ack = (din / ideal) * 100;
                        else, ack = 100; end
                        res_vec(ptr) = sqrt(s.W_Ackermann) * (ack - g.t_ack(idx));
                    end
                end
            end
        end
    end

    if g.use_roll && g.nr > 0
        pen = sqrt(1e6 / g.nr);
        for b = {g.rr_pos, g.rr_neg}
            qg = q0L;
            for idx = b{1}
                dr = g.rr(idx);
                if abs(dr) < 1e-9 && st0L.ok, st = st0L; qg = q0L;
                else, [st, qn] = opt_eval_state(model_type, C, K, WC_init, 0, 0, dr, s, opts_fs, 0, qg); if st.ok, qg = qn; end; end
                if ~st.ok, res_vec(ptr+1:ptr+g.nr) = pen; ptr = ptr + g.nr; continue; end
                wf = sqrt(g.wr(idx));
                if s.W_Camber_Roll > 0, ptr=ptr+1; res_vec(ptr) = wf*sqrt(s.W_Camber_Roll) * apply_db_p(st.camber - g.t_camber_rl(idx), pc.db_camber, db_on); end
                if s.W_Toe_Roll > 0,    ptr=ptr+1; res_vec(ptr) = wf*sqrt(s.W_Toe_Roll)    * apply_db_p(st.toe    - g.t_toe_rl(idx),    pc.db_toe,    db_on); end
            end
        end
    end

    res_vec = res_vec * g.norm_f;
end

function [c, ceq] = pro_nonlcon_p(x, nC, nK, model_type, WC_init, settings, skip_mask)
    C = reshape(x(1:nC*3), [nC, 3]);
    K = reshape(x(nC*3+1:end), [nK, 3]);
    if strcmpi(model_type, 'DAA')
        links = struct('A', {C(1,:), C(2,:), C(3,:), C(4,:), C(5,:)}, ...
                       'B', {K(1,:), K(1,:), K(2,:), K(2,:), K(3,:)}, ...
                       'diam', {settings.RodDiamUpper, settings.RodDiamUpper, ...
                                settings.RodDiamLower, settings.RodDiamLower, settings.RodDiamTie});
    else
        links = struct('A', {C(1,:), C(2,:), C(3,:), C(4,:), C(5,:)}, ...
                       'B', {K(1,:), K(2,:), K(3,:), K(4,:), K(5,:)}, ...
                       'diam', {settings.RodDiamUpper, settings.RodDiamUpper, ...
                                settings.RodDiamLower, settings.RodDiamLower, settings.RodDiamTie});
    end
    [c, ceq] = opt_collision_check(links, WC_init, settings, skip_mask);
end

function mask = compute_skip_mask_p(C0, K0, model_type)
    if strcmpi(model_type, 'DAA')
        A = {C0(1,:), C0(2,:), C0(3,:), C0(4,:), C0(5,:)};
        B = {K0(1,:), K0(1,:), K0(2,:), K0(2,:), K0(3,:)};
    else
        A = {C0(1,:), C0(2,:), C0(3,:), C0(4,:), C0(5,:)};
        B = {K0(1,:), K0(2,:), K0(3,:), K0(4,:), K0(5,:)};
    end
    mask = false(5, 5);
    for i = 1:5
        for j = i+1:5
            if norm(A{i} - A{j}) < 1e-3 || norm(B{i} - B{j}) < 1e-3 || ...
               norm(A{i} - B{j}) < 1e-3 || norm(B{i} - A{j}) < 1e-3
                mask(i, j) = true;
            end
        end
    end
end

function labels = make_var_labels_p(model_type)
    if strcmpi(model_type, 'DAA')
        pts = {'Upper Fore Ch','Upper Aft Ch','Lower Fore Ch','Lower Aft Ch','Tie Rod Rack', ...
               'Upper Upright','Lower Upright','Tie Rod Upright'};
        nC = 5; nK = 3;
    else
        pts = {'Link1 Ch','Link2 Ch','Link3 Ch','Link4 Ch','Link5 Ch', ...
               'Link1 Up','Link2 Up','Link3 Up','Link4 Up','Link5 Up'};
        nC = 5; nK = 5;
    end
    axes_nm = {'X', 'Y', 'Z'};
    labels = cell(3*(nC+nK), 1);
    idx = 0;
    for ax = 1:3
        for i = 1:nC, idx = idx + 1; labels{idx} = [pts{i} ' ' axes_nm{ax}]; end
    end
    for ax = 1:3
        for i = 1:nK, idx = idx + 1; labels{idx} = [pts{nC+i} ' ' axes_nm{ax}]; end
    end
end

function tbl = update_points_table_p(tbl, model_type, C_opt, K_opt)
    if strcmpi(model_type, 'DAA')
        c_names = {'Upper Fore Chassis','Upper Aft Chassis','Lower Fore Chassis','Lower Aft Chassis','Tie Rod Rack'};
        k_names = {'Upper Upright','Lower Upright','Tie Rod Upright'};
    else
        c_names = {'Link 1 Chassis','Link 2 Chassis','Link 3 Chassis','Link 4 Chassis','Link 5 Chassis'};
        k_names = {'Link 1 Upright','Link 2 Upright','Link 3 Upright','Link 4 Upright','Link 5 Upright'};
    end
    for i = 1:numel(c_names)
        idx = find(strcmpi(strtrim(string(tbl.Name)), c_names{i}), 1);
        if isempty(idx) && strcmpi(c_names{i}, 'Tie Rod Rack')
            idx = find(strcmpi(strtrim(string(tbl.Name)), 'Toe Link Chassis'), 1);
        end
        tbl.X(idx) = C_opt(i,1); tbl.Y(idx) = C_opt(i,2); tbl.Z(idx) = C_opt(i,3);
    end
    for i = 1:numel(k_names)
        idx = find(strcmpi(strtrim(string(tbl.Name)), k_names{i}), 1);
        if isempty(idx) && strcmpi(k_names{i}, 'Tie Rod Upright')
            idx = find(strcmpi(strtrim(string(tbl.Name)), 'Toe Link Upright'), 1);
        end
        tbl.X(idx) = K_opt(i,1); tbl.Y(idx) = K_opt(i,2); tbl.Z(idx) = K_opt(i,3);
    end
end
