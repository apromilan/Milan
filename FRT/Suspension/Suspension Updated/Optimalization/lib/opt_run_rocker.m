function out = opt_run_rocker(model_type, pts_tbl, rk_tbl, tgt, settings, progress_cb)
%OPT_RUN_ROCKER Rocker Motion Ratio optimalizacio (rudazat pontokra epulve).
%   Tobblepcsos parhuzamos Hibrid Racing (Gauss-Newton quadprog + fmincon SQP).

    if nargin < 6, progress_cb = []; end
    u = opt_math_utils();
    setappdata(0, 'OPT_STOP_FLAG', false);

    [C, K, WC, rk0] = opt_points_table_to_CK(model_type, pts_tbl, rk_tbl);

    % Optimalizalando pontok: Pushrod Rocker, Rocker Center, Damper Rocker (9D)
    x0 = [rk0.PushrodRocker, rk0.RockerCenter, rk0.DamperRocker]';
    if isfield(settings, 'PointBounds') && isfield(settings.PointBounds, 'custom') && settings.PointBounds.custom
        rkb = settings.PointBounds.Rocker;
        dmin = [rkb(1,[1 3 5]), rkb(2,[1 3 5]), rkb(3,[1 3 5])]';
        dmax = [rkb(1,[2 4 6]), rkb(2,[2 4 6]), rkb(3,[2 4 6])]';
        lb = x0 + dmin;
        ub = x0 + dmax;
    else
        dev = settings.RockerBound;
        lb = x0 - dev;
        ub = x0 + dev;
    end

    % Eredeti sik normalisa (ha ENFORCE_ROCKER_PLANE == true)
    n0_plane = cross(rk0.PushrodRocker - rk0.RockerCenter, rk0.DamperRocker - rk0.RockerCenter);
    if norm(n0_plane) > 1e-9, n0_plane = n0_plane / norm(n0_plane); end

    % Heave elore szamitasa a rudazatra warm-starttal (a rudazat fix a rocker optimalizalas alatt!)
    dz_vec = -30:3:30;
    opts_fs = optimoptions('fsolve', 'Display', 'off', 'MaxIterations', 250, ...
        'FunctionTolerance', 1e-12, 'StepTolerance', 1e-12, 'Algorithm', 'levenberg-marquardt');
    nW = numel(dz_vec);
    zw = find(abs(dz_vec) == min(abs(dz_vec)), 1);
    [s0, q0] = opt_eval_state(model_type, C, K, WC, 0, 0, 0, settings, opts_fs, 0);
    heave_states = cell(1, nW);
    for br = {zw:nW, zw-1:-1:1}
        qg = q0;
        for k = br{1}
            [st, qn] = opt_eval_state(model_type, C, K, WC, dz_vec(k), 0, 0, settings, opts_fs, 0, qg);
            if st.ok, qg = qn; end
            heave_states{k} = st;
        end
    end
    pm_set = ''; if isfield(settings, 'PushrodMount'), pm_set = settings.PushrodMount; end
    P10_heave = nan(nW, 3);
    for k = 1:nW
        if heave_states{k}.ok
            P10_heave(k, :) = opt_pushrod_point(model_type, s0, heave_states{k}, rk0.PushrodUpright, pm_set);
        end
    end

    c_mr = tgt.curves.Motion_Ratio;
    mr_tgt_vec = interp1(c_mr.x, c_mr.y, dz_vec(2:nW-1), 'pchip', 'extrap');

    res_fn  = @(x) rocker_residuals(x, rk0, heave_states, P10_heave, dz_vec, mr_tgt_vec, u);
    nonlcon = @(x) rocker_nonlcon(x, rk0, settings, n0_plane);

    struct_dirs = {
        1:3,  +0.6;
        1:3,  -0.6;
        4:6,  +0.6;
        7:9,  +0.6;
        7:9,  -0.6;
    };

    prob = struct( ...
        'x0',          x0, ...
        'lb',          lb, ...
        'ub',          ub, ...
        'res_coarse',  res_fn, ...
        'res_medium',  res_fn, ...
        'res_fine',    res_fn, ...
        'nonlcon',     nonlcon, ...
        'struct_dirs', {struct_dirs}, ...
        'max_starts',  12, ...
        'default_alg', 'sqp');

    t0 = tic;
    [x_opt, fval, exitflag, solver_meta] = opt_hybrid_racing(prob, settings, progress_cb);
    elapsed = toc(t0);

    x_opt = x_opt(:)';
    rk_opt = rk0;
    rk_opt.PushrodRocker = x_opt(1:3);
    rk_opt.RockerCenter  = x_opt(4:6);
    rk_opt.DamperRocker  = x_opt(7:9);

    rk_opt_tbl = rk_tbl;
    rk_opt_tbl = set_row_xyz(rk_opt_tbl, 'Pushrod Rocker', rk_opt.PushrodRocker);
    rk_opt_tbl = set_row_xyz(rk_opt_tbl, 'Rocker Center',  rk_opt.RockerCenter);
    rk_opt_tbl = set_row_xyz(rk_opt_tbl, 'Damper Rocker',  rk_opt.DamperRocker);

    dy_vec = -30:5:30; dr_vec = -2:0.5:2;
    res_init = opt_sweep_kinematics(model_type, C, K, WC, rk0,    [], settings, -30:2:30, dy_vec, dr_vec);
    res_opt  = opt_sweep_kinematics(model_type, C, K, WC, rk_opt, [], settings, -30:2:30, dy_vec, dr_vec);

    out = struct('stage', 'Rocker', 'model_type', model_type, ...
        'pts_opt_tbl', rk_opt_tbl, 'rk_init', rk0, 'rk_opt', rk_opt, ...
        'res_init', res_init, 'res_opt', res_opt, ...
        'fval', fval, 'exitflag', exitflag, 'elapsed', elapsed, ...
        'solver_meta', solver_meta);
end

function res_vec = rocker_residuals(x, rk0, heave_states, P10_heave, dz_vec, mr_tgt_vec, u)
    x = x(:)';
    P9_0  = x(1:3); Rc_0 = x(4:6); P13_0 = x(7:9);
    nW = numel(dz_vec);
    res_vec = zeros(nW - 2, 1);

    rk_axis = Rc_0 - rk0.RockerAxis;
    if norm(rk_axis) < 1e-3
        res_vec(:) = sqrt(1e9 / max(1, nW - 2));
        return;
    end
    L_push = norm(P9_0 - rk0.PushrodUpright);

    damper_len = nan(1, nW);
    for k = 1:nW
        st = heave_states{k};
        if ~st.ok, continue; end
        dz = dz_vec(k);
        P10 = P10_heave(k, :);
        Rc  = Rc_0 - [0 0 dz];
        P9s = P9_0 - [0 0 dz];
        P13s= P13_0 - [0 0 dz];
        P14 = rk0.DamperChassis - [0 0 dz];
        th  = u.circle_angle(P9s, Rc, rk_axis, P10, L_push, 0);
        P13 = Rc + u.rodrigues(P13s - Rc, rk_axis, th);
        damper_len(k) = norm(P13 - P14);
    end

    for k = 2:nW-1
        dL = damper_len(k+1) - damper_len(k-1);
        if ~isfinite(dL) || abs(dL) < 1e-9
            res_vec(k - 1) = sqrt(1e5);
        else
            mr_act = -(dz_vec(k+1) - dz_vec(k-1)) / dL;
            res_vec(k - 1) = mr_act - mr_tgt_vec(k - 1);
        end
    end
end

function [c, ceq] = rocker_nonlcon(x, rk0, settings, n0_plane)
    x = x(:)';
    P9 = x(1:3); Rc = x(4:6); P13 = x(7:9);
    c = []; ceq = [];
    c(end+1, 1) = 10 - norm(Rc - rk0.RockerAxis);
    c(end+1, 1) = 15 - norm(P9 - Rc);
    c(end+1, 1) = 15 - norm(P13 - Rc);

    if settings.RockerAxisDist > 0
        ceq(end+1, 1) = norm(Rc - rk0.RockerAxis) - settings.RockerAxisDist;
    end
    if settings.RockerMaxArea > 0
        area = 0.5 * norm(cross(P9 - Rc, P13 - Rc));
        c(end+1, 1) = area - settings.RockerMaxArea;
    end
    if settings.EnforceRockerPlane && norm(n0_plane) > 0.5
        n_cur = cross(P9 - Rc, P13 - Rc);
        if norm(n_cur) > 1e-6
            n_cur = n_cur / norm(n_cur);
            ceq(end+1, 1) = 1 - abs(dot(n_cur, n0_plane));
        else
            ceq(end+1, 1) = 1;
        end
    end
end

function T = set_row_xyz(T, name, xyz)
    idx = find(strcmpi(strtrim(string(T.Name)), name), 1);
    if ~isempty(idx)
        T.X(idx) = xyz(1); T.Y(idx) = xyz(2); T.Z(idx) = xyz(3);
    end
end
