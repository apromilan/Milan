function out = opt_run_arb(model_type, pts_tbl, rk_tbl, arb_tbl, tgt, settings, progress_cb)
%OPT_RUN_ARB ARB Droplink Rocker pont optimalizacio a rocker sikban (rudazat + rocker alapjan).
%   Tobblepcsos parhuzamos Hibrid Racing (Gauss-Newton quadprog + fmincon SQP).

    if nargin < 7, progress_cb = []; end
    u = opt_math_utils();
    setappdata(0, 'OPT_STOP_FLAG', false);

    [C, K, WC, rk0, arb0] = opt_points_table_to_CK(model_type, pts_tbl, rk_tbl, arb_tbl);

    % Rocker sik ortonormalis bazis (P9, Rc, P13)
    O = rk0.RockerCenter;
    u_vec = rk0.PushrodRocker - O;
    u_ax = u_vec / max(norm(u_vec), 1e-12);
    nrm = cross(rk0.PushrodRocker - O, rk0.DamperRocker - O);
    n_ax = nrm / max(norm(nrm), 1e-12);
    v_ax = cross(n_ax, u_ax);

    to2D = @(p) [dot(p - O, u_ax), dot(p - O, v_ax)];
    to3D = @(q) O + q(1) * u_ax + q(2) * v_ax;

    q0 = to2D(arb0.ARBDroplinkRocker)';
    if isfield(settings, 'PointBounds') && isfield(settings.PointBounds, 'custom') && settings.PointBounds.custom
        ab = settings.PointBounds.ARB;
        lb = q0 + [ab(1); ab(3)];
        ub = q0 + [ab(2); ab(4)];
    else
        dev = settings.ARBPlaneDev;
        lb = q0 - dev;
        ub = q0 + dev;
    end

    % Heave elore szamitasa rudazatra + rockerre warm-starttal
    dz_vec = -30:3:30;
    opts_fs = optimoptions('fsolve', 'Display', 'off', 'MaxIterations', 250, ...
        'FunctionTolerance', 1e-12, 'StepTolerance', 1e-12, 'Algorithm', 'levenberg-marquardt');
    nW = numel(dz_vec);
    zw = find(abs(dz_vec) == min(abs(dz_vec)), 1);
    [s0, q_stat] = opt_eval_state(model_type, C, K, WC, 0, 0, 0, settings, opts_fs, 0);
    heave_states = cell(1, nW);
    for br = {zw:nW, zw-1:-1:1}
        qg = q_stat;
        for k = br{1}
            [st, qn] = opt_eval_state(model_type, C, K, WC, dz_vec(k), 0, 0, settings, opts_fs, 0, qg);
            if st.ok, qg = qn; end
            heave_states{k} = st;
        end
    end
    push_loc = (s0.R' * (rk0.PushrodUpright(:) - s0.WC(:)))';
    L_push = norm(rk0.PushrodRocker - rk0.PushrodUpright);
    rk_axis = rk0.RockerCenter - rk0.RockerAxis;

    rock_th = zeros(1, nW);
    for k = 1:nW
        st = heave_states{k};
        if ~st.ok, continue; end
        dz = dz_vec(k);
        P10 = st.WC + (st.R * push_loc')';
        Rc  = rk0.RockerCenter - [0 0 dz];
        P9s = rk0.PushrodRocker - [0 0 dz];
        rock_th(k) = u.circle_angle(P9s, Rc, rk_axis, P10, L_push, 0);
    end

    arb_ax = u.mirror_y(arb0.ARBBladeTorsionBar) - arb0.ARBBladeTorsionBar;
    arb_ax = arb_ax / max(norm(arb_ax), 1e-12);
    b_vec0 = arb0.ARBDroplinkBlade - arb0.ARBBladeTorsionBar;
    r_blade = norm(b_vec0 - dot(b_vec0, arb_ax) * arb_ax); % torzios tengelyre meroleges erokar

    c_mr = tgt.curves.ARB_Motion_Ratio;
    mr_tgt_vec = interp1(c_mr.x, c_mr.y, dz_vec(2:nW-1), 'pchip', 'extrap');

    res_fn  = @(q) arb_residuals(q, to3D, rk0, arb0, rock_th, dz_vec, arb_ax, r_blade, mr_tgt_vec, u);
    nonlcon = @(q) arb_nonlcon(q, to3D, rk0, settings);

    struct_dirs = {
        1, +0.6;
        1, -0.6;
        2, +0.6;
        2, -0.6;
    };

    prob = struct( ...
        'x0',          q0, ...
        'lb',          lb, ...
        'ub',          ub, ...
        'res_coarse',  res_fn, ...
        'res_medium',  res_fn, ...
        'res_fine',    res_fn, ...
        'nonlcon',     nonlcon, ...
        'struct_dirs', {struct_dirs}, ...
        'max_starts',  8, ...
        'default_alg', 'sqp');

    t0 = tic;
    [q_opt, fval, exitflag, solver_meta] = opt_hybrid_racing(prob, settings, progress_cb);
    elapsed = toc(t0);

    arb_opt = arb0;
    arb_opt.ARBDroplinkRocker = to3D(q_opt(:)');

    arb_opt_tbl = arb_tbl;
    idx = find(strcmpi(strtrim(string(arb_opt_tbl.Name)), 'ARB Droplink Rocker'), 1);
    if ~isempty(idx)
        arb_opt_tbl.X(idx) = arb_opt.ARBDroplinkRocker(1);
        arb_opt_tbl.Y(idx) = arb_opt.ARBDroplinkRocker(2);
        arb_opt_tbl.Z(idx) = arb_opt.ARBDroplinkRocker(3);
    end

    dy_vec = -30:5:30; dr_vec = -2:0.5:2;
    res_init = opt_sweep_kinematics(model_type, C, K, WC, rk0, arb0,    settings, -30:2:30, dy_vec, dr_vec);
    res_opt  = opt_sweep_kinematics(model_type, C, K, WC, rk0, arb_opt, settings, -30:2:30, dy_vec, dr_vec);

    out = struct('stage', 'ARB', 'model_type', model_type, ...
        'pts_opt_tbl', arb_opt_tbl, 'arb_init', arb0, 'arb_opt', arb_opt, ...
        'res_init', res_init, 'res_opt', res_opt, ...
        'fval', fval, 'exitflag', exitflag, 'elapsed', elapsed, ...
        'solver_meta', solver_meta);
end

function res_vec = arb_residuals(q, to3D, rk0, arb0, rock_th, dz_vec, arb_ax, r_blade, mr_tgt_vec, u)
    D_static = to3D(q(:)');
    L_drop = norm(D_static - arb0.ARBDroplinkBlade);
    nW = numel(dz_vec);
    rk_axis = rk0.RockerCenter - rk0.RockerAxis;
    phi = nan(1, nW);

    for k = 1:nW
        dz = dz_vec(k);
        Rc  = rk0.RockerCenter - [0 0 dz];
        D0  = D_static - [0 0 dz];
        DL  = Rc + u.rodrigues(D0 - Rc, rk_axis, rock_th(k));
        TL  = arb0.ARBBladeTorsionBar - [0 0 dz];
        BL0 = arb0.ARBDroplinkBlade - [0 0 dz];
        phi(k) = u.circle_angle(BL0, TL, arb_ax, DL, L_drop, 0);
    end

    res_vec = zeros(nW - 2, 1);
    for k = 2:nW-1
        d_dl = abs(phi(k+1) - phi(k-1)) * r_blade;
        if ~isfinite(d_dl) || d_dl < 1e-9
            res_vec(k - 1) = sqrt(1e5);
        else
            mr_act = abs(dz_vec(k+1) - dz_vec(k-1)) / d_dl;
            res_vec(k - 1) = mr_act - mr_tgt_vec(k - 1);
        end
    end
end

function [c, ceq] = arb_nonlcon(q, to3D, rk0, settings)
    D = to3D(q(:)');
    ceq = [];
    ref = [rk0.PushrodRocker; rk0.RockerCenter; rk0.DamperRocker; rk0.RockerAxis];
    d_min = min(vecnorm(ref - D, 2, 2));
    c = settings.ARBMinDist - d_min;

    if settings.ARBMaxArea > 0
        a1 = 0.5 * norm(cross(rk0.PushrodRocker - rk0.RockerCenter, rk0.DamperRocker - rk0.RockerCenter));
        a2 = 0.5 * norm(cross(rk0.DamperRocker - rk0.RockerCenter, D - rk0.RockerCenter));
        c(end+1, 1) = (a1 + a2) - settings.ARBMaxArea;
    end
end
