function out = opt_run_linkage(model_type, pts_tbl, tgt, settings, progress_cb)
%OPT_RUN_LINKAGE Rudazat kinematikai optimalizacio (DAA vagy Multilink, Front vagy Rear).
%   Tobblepcsos parhuzamos Hibrid Racing (Gauss-Newton quadprog + fmincon SQP) +
%   fsolve warm-start + elore kiertekelt pchip celgorbek.

    if nargin < 5, progress_cb = []; end
    setappdata(0, 'OPT_STOP_FLAG', false);

    [C_init, K_init, WC_init] = opt_points_table_to_CK(model_type, pts_tbl);
    nC = size(C_init, 1);
    nK = size(K_init, 1);

    % Határok összeállítása (egyedi PointBounds vagy globális beállítások)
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

        devC_min = repmat([-bXY, 0, -bZ], nC, 1);
        devC_max = repmat([ bXY, 0,  bZ], nC, 1);
        devC_min(5, :) = [0 0 0];
        devC_max(5, :) = [0 0 0];

        devK_min = repmat([-bU, -bU, -bU], nK, 1);
        devK_max = repmat([ bU,  bU,  bU], nK, 1);
    end

    x0 = [C_init(:); K_init(:)];
    lb = x0 + [devC_min(:); devK_min(:)];
    ub = x0 + [devC_max(:); devK_max(:)];

    opts_fs = optimoptions('fsolve', 'Display', 'off', 'MaxIterations', 250, ...
        'FunctionTolerance', 1e-12, 'StepTolerance', 1e-12, 'Algorithm', 'levenberg-marquardt');

    anti_name = 'AntiDive';
    if strcmpi(settings.AntiPitchMode, 'squat'), anti_name = 'AntiSquat'; end

    % Kozos csukloparok meghatarozasa egyszer, hogy a nonlcon c merete allando maradjon
    skip_mask = compute_skip_mask(C_init, K_init, model_type);

    % Elore kiertekelt celgorbe-racsok (durva, kozepes, finom) -> nincs pchip a belso ciklusban
    grid_coarse = prep_target_grid(tgt, settings, anti_name, -30:15:30, -30:15:30, -2:2:2);
    grid_medium = prep_target_grid(tgt, settings, anti_name, -30:10:30, -30:10:30, -2:1:2);
    grid_fine   = prep_target_grid(tgt, settings, anti_name, -30:5:30,  -30:5:30,  -2:0.5:2);

    % Strukturalt mechanikai iranyok (felso/also lengokar + upright)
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
        'res_coarse',  @(x) linkage_residuals(x, nC, nK, model_type, WC_init, settings, opts_fs, grid_coarse), ...
        'res_medium',  @(x) linkage_residuals(x, nC, nK, model_type, WC_init, settings, opts_fs, grid_medium), ...
        'res_fine',    @(x) linkage_residuals(x, nC, nK, model_type, WC_init, settings, opts_fs, grid_fine), ...
        'nonlcon',     @(x) linkage_nonlcon(x, nC, nK, model_type, WC_init, settings, skip_mask), ...
        'struct_dirs', {struct_dirs}, ...
        'default_alg', 'sqp');

    t0 = tic;
    [x_opt, fval, exitflag, solver_meta] = opt_hybrid_racing(prob, settings, progress_cb);
    elapsed = toc(t0);

    C_opt = reshape(x_opt(1:nC*3), [nC, 3]);
    K_opt = reshape(x_opt(nC*3+1:end), [nK, 3]);

    pts_opt_tbl = update_points_table(pts_tbl, model_type, C_opt, K_opt);

    dz_vec = -30:2:30; dy_vec = -30:2:30; dr_vec = -2:0.2:2;
    res_init = opt_sweep_kinematics(model_type, C_init, K_init, WC_init, [], [], settings, dz_vec, dy_vec, dr_vec);
    res_opt  = opt_sweep_kinematics(model_type, C_opt,  K_opt,  WC_init, [], [], settings, dz_vec, dy_vec, dr_vec);

    out = struct('stage', 'Linkage', 'model_type', model_type, ...
        'pts_opt_tbl', pts_opt_tbl, 'C_init', C_init, 'K_init', K_init, ...
        'C_opt', C_opt, 'K_opt', K_opt, 'WC', WC_init, ...
        'res_init', res_init, 'res_opt', res_opt, ...
        'fval', fval, 'exitflag', exitflag, 'elapsed', elapsed, ...
        'solver_meta', solver_meta);
end

function g = prep_target_grid(tgt, s, anti_name, hz, sy, rr)
    g = struct();
    g.use_heave = s.W_Camber > 0 || s.W_Toe > 0 || s.W_RC_Z > 0 || s.W_AntiPitch > 0;
    g.use_steer = s.W_Camber_Steer > 0 || s.W_Toe_Steer > 0 || s.W_KPI > 0 || ...
                  s.W_Caster > 0 || s.W_Trail > 0 || s.W_Scrub > 0 || s.W_Ackermann > 0;
    g.use_ack   = s.W_Ackermann > 0;
    g.use_roll  = s.W_Camber_Roll > 0 || s.W_Toe_Roll > 0;

    % 0-tol kifele rendezett indexek a warm-start lancokhoz
    g.hz = hz; g.hz_pos = find(hz >= 0); [~, ord] = sort(hz(hz < 0), 'descend'); neg_i = find(hz < 0); g.hz_neg = neg_i(ord);
    g.sy = sy; g.sy_pos = find(sy >= 0); [~, ord] = sort(sy(sy < 0), 'descend'); neg_i = find(sy < 0); g.sy_neg = neg_i(ord);
    g.rr = rr; g.rr_pos = find(rr >= 0); [~, ord] = sort(rr(rr < 0), 'descend'); neg_i = find(rr < 0); g.rr_neg = neg_i(ord);

    g.t_camber     = interp_c(tgt, 'Camber', hz);
    g.t_toe        = interp_c(tgt, 'Toe', hz);
    g.t_rc         = interp_c(tgt, 'RC_Z', hz);
    g.t_anti       = interp_c(tgt, anti_name, hz);

    g.t_camber_st  = interp_c(tgt, 'Camber_Steer', sy);
    g.t_toe_st     = interp_c(tgt, 'Toe_Steer', sy);
    g.t_kpi        = interp_c(tgt, 'KPI', sy);
    g.t_caster     = interp_c(tgt, 'Caster', sy);
    g.t_trail      = interp_c(tgt, 'MechTrail', sy);
    g.t_scrub      = interp_c(tgt, 'Scrub', sy);
    g.t_ack        = interp_c(tgt, 'Ackermann', sy);

    g.t_camber_rl  = interp_c(tgt, 'Camber_Roll', rr);
    g.t_toe_rl     = interp_c(tgt, 'Toe_Roll', rr);

    % Fix rezidual-vektor hossz meghatarozasa (konstans meret quadprog Jacobianhoz)
    nh_act = (s.W_Camber > 0) + (s.W_Toe > 0) + (s.W_RC_Z > 0) + (s.W_AntiPitch > 0);
    ns_no_ack = (s.W_Camber_Steer > 0) + (s.W_Toe_Steer > 0) + (s.W_KPI > 0) + ...
                (s.W_Caster > 0) + (s.W_Trail > 0) + (s.W_Scrub > 0);
    nr_act = (s.W_Camber_Roll > 0) + (s.W_Toe_Roll > 0);

    n_ack_pts = sum(abs(sy) > 1e-4) * double(g.use_ack);
    g.nh_act = nh_act;
    g.ns_no_ack = ns_no_ack;
    g.nr_act = nr_act;
    g.n_res = double(g.use_heave) * numel(hz) * nh_act + ...
              double(g.use_steer) * (numel(sy) * ns_no_ack + n_ack_pts) + ...
              double(g.use_roll)  * numel(rr) * nr_act;
    if g.n_res == 0, g.n_res = 1; end
end

function y = interp_c(tgt, nm, xq)
    if isfield(tgt.curves, nm)
        c = tgt.curves.(nm);
        y = interp1(c.x, c.y, xq, 'pchip', 'extrap');
    else
        y = zeros(size(xq));
    end
end

function res_vec = linkage_residuals(x, nC, nK, model_type, WC_init, s, opts_fs, g)
    C = reshape(x(1:nC*3), [nC, 3]);
    K = reshape(x(nC*3+1:end), [nK, 3]);
    res_vec = zeros(g.n_res, 1);
    ptr = 0;

    [st0L, q0L] = opt_eval_state(model_type, C, K, WC_init, 0, 0, 0, s, opts_fs, 0);
    q0R = [];
    if g.use_steer && g.use_ack
        C_R0 = C; C_R0(:,2) = -C(:,2);
        K_R0 = K; K_R0(:,2) = -K(:,2);
        WC_R0 = WC_init; WC_R0(2) = -WC_init(2);
        [~, q0R] = opt_eval_state(model_type, C_R0, K_R0, WC_R0, 0, 0, 0, s, opts_fs, 0);
    end

    % --- HEAVE (warm-start 0-bol kifele) ---
    if g.use_heave && g.nh_act > 0
        pen_h = sqrt(1e6 / g.nh_act);
        branches = {g.hz_pos, g.hz_neg};
        for b = 1:2
            qg = q0L;
            for idx = branches{b}
                dz = g.hz(idx);
                if abs(dz) < 1e-9 && st0L.ok
                    st = st0L; qg = q0L;
                else
                    [st, q_n] = opt_eval_state(model_type, C, K, WC_init, dz, 0, 0, s, opts_fs, 0, qg);
                    if st.ok, qg = q_n; end
                end
                if ~st.ok
                    res_vec(ptr+1:ptr+g.nh_act) = pen_h;
                    ptr = ptr + g.nh_act;
                    continue;
                end
                if s.W_Camber > 0,    ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_Camber)    * (st.camber     - g.t_camber(idx)); end
                if s.W_Toe > 0,       ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_Toe)       * (st.toe        - g.t_toe(idx));    end
                if s.W_RC_Z > 0,      ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_RC_Z)      * (st.rc_z       - g.t_rc(idx));     end
                if s.W_AntiPitch > 0, ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_AntiPitch) * (st.anti_pitch - g.t_anti(idx));   end
            end
        end
    end

    % --- STEER (warm-start 0-bol kifele) ---
    if g.use_steer
        C_R = C; C_R(:,2) = -C(:,2);
        K_R = K; K_R(:,2) = -K(:,2);
        WC_R = WC_init; WC_R(2) = -WC_init(2);
        branches = {g.sy_pos, g.sy_neg};
        for b = 1:2
            qgL = q0L; qgR = q0R;
            for idx = branches{b}
                dy = g.sy(idx);
                has_ack_here = g.use_ack && abs(dy) > 1e-4;
                n_slots = g.ns_no_ack + double(has_ack_here);
                if n_slots == 0, continue; end
                pen_s = sqrt(1e6 / n_slots);

                if abs(dy) < 1e-9 && st0L.ok
                    stL = st0L; qgL = q0L;
                else
                    [stL, q_n] = opt_eval_state(model_type, C, K, WC_init, 0, dy, 0, s, opts_fs, 0, qgL);
                    if stL.ok, qgL = q_n; end
                end
                if ~stL.ok
                    res_vec(ptr+1:ptr+n_slots) = pen_s;
                    ptr = ptr + n_slots;
                    continue;
                end
                if s.W_Camber_Steer > 0, ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_Camber_Steer) * (stL.camber - g.t_camber_st(idx)); end
                if s.W_Toe_Steer > 0,    ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_Toe_Steer)    * (stL.toe    - g.t_toe_st(idx));    end
                if s.W_KPI > 0,          ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_KPI)          * (stL.kpi    - g.t_kpi(idx));       end
                if s.W_Caster > 0,       ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_Caster)       * (stL.caster - g.t_caster(idx));    end
                if s.W_Trail > 0,        ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_Trail)        * (stL.trail  - g.t_trail(idx));     end
                if s.W_Scrub > 0,        ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_Scrub)        * (stL.scrub  - g.t_scrub(idx));     end

                if has_ack_here
                    [stR, qR_n] = opt_eval_state(model_type, C_R, K_R, WC_R, 0, dy, 0, s, opts_fs, 0, qgR);
                    if stR.ok, qgR = qR_n; end
                    ptr = ptr + 1;
                    if ~stR.ok
                        res_vec(ptr) = 1000;
                    else
                        dL = abs(stL.toe); dR = abs(stR.toe);
                        if dL > dR, din = dL; dout = dR; else, din = dR; dout = dL; end
                        if abs(dout) > 1e-6
                            ideal = rad2deg(atan(s.Wheelbase / (s.Wheelbase / tan(deg2rad(dout)) - s.Trackwidth)));
                            ack = (din / ideal) * 100;
                        else
                            ack = 100;
                        end
                        res_vec(ptr) = sqrt(s.W_Ackermann) * (ack - g.t_ack(idx));
                    end
                end
            end
        end
    end

    % --- ROLL (warm-start 0-bol kifele) ---
    if g.use_roll && g.nr_act > 0
        pen_r = sqrt(1e6 / g.nr_act);
        branches = {g.rr_pos, g.rr_neg};
        for b = 1:2
            qg = q0L;
            for idx = branches{b}
                dr = g.rr(idx);
                if abs(dr) < 1e-9 && st0L.ok
                    st = st0L; qg = q0L;
                else
                    [st, q_n] = opt_eval_state(model_type, C, K, WC_init, 0, 0, dr, s, opts_fs, 0, qg);
                    if st.ok, qg = q_n; end
                end
                if ~st.ok
                    res_vec(ptr+1:ptr+g.nr_act) = pen_r;
                    ptr = ptr + g.nr_act;
                    continue;
                end
                if s.W_Camber_Roll > 0, ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_Camber_Roll) * (st.camber - g.t_camber_rl(idx)); end
                if s.W_Toe_Roll > 0,    ptr = ptr + 1; res_vec(ptr) = sqrt(s.W_Toe_Roll)    * (st.toe    - g.t_toe_rl(idx));    end
            end
        end
    end
end

function [c, ceq] = linkage_nonlcon(x, nC, nK, model_type, WC_init, settings, skip_mask)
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

function mask = compute_skip_mask(C0, K0, model_type)
    if strcmpi(model_type, 'DAA')
        A = {C0(1,:), C0(2,:), C0(3,:), C0(4,:), C0(5,:)};
        B = {K0(1,:), K0(1,:), K0(2,:), K0(2,:), K0(3,:)};
    else
        A = {C0(1,:), C0(2,:), C0(3,:), C0(4,:), C0(5,:)};
        B = {K0(1,:), K0(2,:), K0(3,:), K0(4,:), K0(5,:)};
    end
    n = 5;
    mask = false(n, n);
    for i = 1:n
        for j = i+1:n
            if norm(A{i} - A{j}) < 1e-3 || norm(B{i} - B{j}) < 1e-3 || ...
               norm(A{i} - B{j}) < 1e-3 || norm(B{i} - A{j}) < 1e-3
                mask(i, j) = true;
            end
        end
    end
end

function tbl = update_points_table(tbl, model_type, C_opt, K_opt)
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
