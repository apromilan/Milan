function out = opt_run_arb_blade_test(model_type, pts_tbl, rk_tbl, arb_tbl, tgt, settings, progress_cb)
%OPT_RUN_ARB_BLADE_TEST ARB optimalizacio szabad kezdeti blade-szoggel (TESZT MASOLAT).
%   Optimalizalt valtozok:
%     - q = [u, v]: ARB Droplink Rocker pont a rocker sikban [mm]
%     - theta0:     ARB Droplink Blade kezdeti elforgatasa a torzios tengely korul [deg]
%                   (a blade erokarja r_blade valtozatlan, nem kell fuggolegesen allnia!)
%
%   A cel a megadott ARB_Motion_Ratio(z) (es ezzel 1-az-1-ben az ARB Wheel Rate) gorbe
%   leheto legpontosabb elerese, biztosítva a jo 3D eroatadasi szoget es min. droplink hosszt.
%
%   Uj (opcionalis) settings mezok alapertelmezesei:
%     settings.ARBOptimizeBladeAngle = true   (false eseten fix kezdeti blade szog)
%     settings.ARBBladeAngleMin      = -180   [deg]
%     settings.ARBBladeAngleMax      =  180   [deg]
%     settings.ARBMinTransAngle      =   20   [deg] (min. 3D eroatadasi szog a droplink es blade kozott)
%     settings.ARBMinDroplinkLen     =   30   [mm]  (min. droplink hossz)
%     settings.ARBStiffness          =    0   [N/mm] (opcionális: ha >0, ARB Wheel Rate [N/mm] szamitashoz)

    if nargin < 7, progress_cb = []; end
    u = opt_math_utils();
    setappdata(0, 'OPT_STOP_FLAG', false);

    % Alapertelmezett uj blade-beallitasok kiegeszitese, ha nem szerepelnek a structban
    opt_blade = get_opt_field(settings, 'ARBOptimizeBladeAngle', true);
    th_min    = get_opt_field(settings, 'ARBBladeAngleMin', -180);
    th_max    = get_opt_field(settings, 'ARBBladeAngleMax',  180);
    min_trans = get_opt_field(settings, 'ARBMinTransAngle',   20);
    min_dl    = get_opt_field(settings, 'ARBMinDroplinkLen',  30);
    k_arb_bar = get_opt_field(settings, 'ARBStiffness',        0);

    if ~opt_blade
        th_min = 0; th_max = 0;
    end
    if th_min > th_max
        tmp = th_min; th_min = th_max; th_max = tmp;
    end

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
        lb_q = q0 + [ab(1); ab(3)];
        ub_q = q0 + [ab(2); ab(4)];
    else
        dev = settings.ARBPlaneDev;
        lb_q = q0 - dev;
        ub_q = q0 + dev;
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
    L_push   = norm(rk0.PushrodRocker - rk0.PushrodUpright);
    rk_axis  = rk0.RockerCenter - rk0.RockerAxis;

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

    % Torzios tengely es blade erokar (a forgatas soran r_blade allando marad)
    arb_ax = u.mirror_y(arb0.ARBBladeTorsionBar) - arb0.ARBBladeTorsionBar;
    arb_ax = arb_ax / max(norm(arb_ax), 1e-12);
    b_vec0 = arb0.ARBDroplinkBlade - arb0.ARBBladeTorsionBar;
    r_blade = norm(b_vec0 - dot(b_vec0, arb_ax) * arb_ax);

    c_mr = tgt.curves.ARB_Motion_Ratio;
    mr_tgt_vec = interp1(c_mr.x, c_mr.y, dz_vec(2:nW-1), 'pchip', 'extrap');

    sin_min_trans = sin(deg2rad(max(0, min(85, min_trans))));

    % Segedfuggveny: [u, v, theta0_deg] -> static blade pont es MR/trans-angle kiertekeles
    blade_pt_fn = @(th_deg) arb0.ARBBladeTorsionBar + u.rodrigues(b_vec0, arb_ax, deg2rad(th_deg));

    res_fn  = @(x) arb_blade_residuals(x, to3D, blade_pt_fn, rk0, arb0, rock_th, dz_vec, zw, arb_ax, r_blade, mr_tgt_vec, u);
    nonlcon = @(x) arb_blade_nonlcon(x, to3D, blade_pt_fn, rk0, arb0, rock_th, dz_vec, zw, arb_ax, settings, min_dl, sin_min_trans, u);

    % Gyors 1D durva eloscan theta0-ra (ha szabad), hogy a legjobb globalis medencebol is induljon
    th_seed = 0;
    if opt_blade && (th_max - th_min) > 1e-3
        scan_angs = unique([0, linspace(th_min, th_max, 25)]);
        best_m = inf;
        for a = scan_angs
            xt = [q0; a];
            rv = res_fn(xt);
            [cv, ~] = nonlcon(xt);
            viol = max(0, max(cv));
            merit = sum(rv.^2) + 1e4 * viol^2;
            if isfinite(merit) && merit < best_m
                best_m = merit;
                th_seed = a;
            end
        end
    end

    if opt_blade
        x0 = [q0; th_seed];
        lb = [lb_q; th_min];
        ub = [ub_q; th_max];
        struct_dirs = {
            1, +0.6;
            1, -0.6;
            2, +0.6;
            2, -0.6;
            3, +0.25;
            3, -0.25;
            3, +0.55;
            3, -0.55;
            3, +0.85;
            3, -0.85;
            [1 3], +0.45;
            [2 3], -0.45;
        };
        max_st = 16;
    else
        x0 = [q0; 0];
        lb = [lb_q; 0];
        ub = [ub_q; 0];
        struct_dirs = {
            1, +0.6;
            1, -0.6;
            2, +0.6;
            2, -0.6;
        };
        max_st = 8;
    end

    prob = struct( ...
        'x0',          x0, ...
        'lb',          lb, ...
        'ub',          ub, ...
        'res_coarse',  res_fn, ...
        'res_medium',  res_fn, ...
        'res_fine',    res_fn, ...
        'nonlcon',     nonlcon, ...
        'struct_dirs', {struct_dirs}, ...
        'max_starts',  max_st, ...
        'default_alg', 'sqp');

    t0 = tic;
    [x_opt, fval, exitflag, solver_meta] = opt_hybrid_racing(prob, settings, progress_cb);
    elapsed = toc(t0);

    % Eredmeny szog [-180, 180] tartomanyba csomagolasa
    theta0_opt = mod(x_opt(3) + 180, 360) - 180;
    arb_opt = arb0;
    arb_opt.ARBDroplinkRocker = to3D(x_opt(1:2)');
    arb_opt.ARBDroplinkBlade  = blade_pt_fn(theta0_opt);

    % Mindket pont (ARB Droplink Rocker + ARB Droplink Blade) frissitese a tablaban!
    arb_opt_tbl = arb_tbl;
    idx_rk = find(strcmpi(strtrim(string(arb_opt_tbl.Name)), 'ARB Droplink Rocker'), 1);
    if ~isempty(idx_rk)
        arb_opt_tbl.X(idx_rk) = arb_opt.ARBDroplinkRocker(1);
        arb_opt_tbl.Y(idx_rk) = arb_opt.ARBDroplinkRocker(2);
        arb_opt_tbl.Z(idx_rk) = arb_opt.ARBDroplinkRocker(3);
    end
    idx_bl = find(strcmpi(strtrim(string(arb_opt_tbl.Name)), 'ARB Droplink Blade'), 1);
    if ~isempty(idx_bl)
        arb_opt_tbl.X(idx_bl) = arb_opt.ARBDroplinkBlade(1);
        arb_opt_tbl.Y(idx_bl) = arb_opt.ARBDroplinkBlade(2);
        arb_opt_tbl.Z(idx_bl) = arb_opt.ARBDroplinkBlade(3);
    end

    % Teljes kinematikai sweep (init vs opt)
    dy_vec = -30:5:30; dr_vec = -2:0.5:2;
    res_init = opt_sweep_kinematics(model_type, C, K, WC, rk0, arb0,    settings, -30:2:30, dy_vec, dr_vec);
    res_opt  = opt_sweep_kinematics(model_type, C, K, WC, rk0, arb_opt, settings, -30:2:30, dy_vec, dr_vec);

    % Eroatadasi szog es ARB Wheel Rate kiegeszitese a sweep strukturakhoz
    res_init = append_arb_extras(res_init, arb_ax, k_arb_bar);
    res_opt  = append_arb_extras(res_opt,  arb_ax, k_arb_bar);

    % Diagnosztika a blade szogrol (fuggolegestol mert szog az X-Z sikban: 0=+Z fel, +-180=-Z le, +90=+X elore)
    b_init_xz = arb0.ARBDroplinkBlade - arb0.ARBBladeTorsionBar;
    b_opt_xz  = arb_opt.ARBDroplinkBlade - arb_opt.ARBBladeTorsionBar;
    ang_init_vert = rad2deg(atan2(b_init_xz(1), b_init_xz(3)));
    ang_opt_vert  = rad2deg(atan2(b_opt_xz(1),  b_opt_xz(3)));

    r_init_vec = res_fn([q0; 0]);
    r_opt_vec  = res_fn([x_opt(1:2); theta0_opt]);

    blade_info = struct( ...
        'optimize_blade',          opt_blade, ...
        'theta0_opt_deg',          theta0_opt, ...
        'blade_angle_init_deg',    ang_init_vert, ...
        'blade_angle_opt_deg',     ang_opt_vert, ...
        'r_blade_mm',              r_blade, ...
        'L_drop_init_mm',          norm(arb0.ARBDroplinkRocker - arb0.ARBDroplinkBlade), ...
        'L_drop_opt_mm',           norm(arb_opt.ARBDroplinkRocker - arb_opt.ARBDroplinkBlade), ...
        'min_trans_init_deg',      min(res_init.ARB_TransAngle), ...
        'min_trans_opt_deg',       min(res_opt.ARB_TransAngle), ...
        'cost_init',               sum(r_init_vec.^2), ...
        'cost_opt',                fval, ...
        'rmse_mr_init',            sqrt(mean(r_init_vec.^2)), ...
        'rmse_mr_opt',             sqrt(mean(r_opt_vec.^2)), ...
        'k_arb_bar',               k_arb_bar);

    out = struct('stage', 'ARB', 'model_type', model_type, ...
        'pts_opt_tbl', arb_opt_tbl, 'arb_init', arb0, 'arb_opt', arb_opt, ...
        'res_init', res_init, 'res_opt', res_opt, ...
        'fval', fval, 'exitflag', exitflag, 'elapsed', elapsed, ...
        'solver_meta', solver_meta, 'arb_blade_info', blade_info);
end

function [phi, sin_alpha, L_drop] = eval_arb_heave(D_static, B_static, rk0, arb0, rock_th, dz_vec, zw, arb_ax, u)
    L_drop = norm(D_static - B_static);
    nW = numel(dz_vec);
    rk_axis = rk0.RockerCenter - rk0.RockerAxis;
    phi = nan(1, nW);
    sin_alpha = zeros(1, nW);

    if L_drop < 1e-6
        return;
    end

    % Folytonos agkovetes zw-bol kifele (ne ugorjon masik gyokre!)
    for br = {zw:nW, zw-1:-1:1}
        phi_prev = 0;
        for k = br{1}
            dz = dz_vec(k);
            Rc  = rk0.RockerCenter - [0 0 dz];
            D0  = D_static - [0 0 dz];
            DL  = Rc + u.rodrigues(D0 - Rc, rk_axis, rock_th(k));
            TL  = arb0.ARBBladeTorsionBar - [0 0 dz];
            BL0 = B_static - [0 0 dz];
            pk  = u.circle_angle(BL0, TL, arb_ax, DL, L_drop, phi_prev);
            if ~isfinite(pk)
                phi(k) = NaN;
                sin_alpha(k) = 0;
                continue;
            end
            phi(k) = pk;
            phi_prev = pk;

            BL = TL + u.rodrigues(BL0 - TL, arb_ax, pk);
            e_tan = cross(arb_ax, BL - TL);
            nt = norm(e_tan);
            dl_v = DL - BL;
            nd = norm(dl_v);
            if nt > 1e-9 && nd > 1e-9
                sin_alpha(k) = abs(dot(e_tan / nt, dl_v / nd));
            end
        end
    end
end

function res_vec = arb_blade_residuals(x, to3D, blade_pt_fn, rk0, arb0, rock_th, dz_vec, zw, arb_ax, r_blade, mr_tgt_vec, u)
    D_static = to3D(x(1:2)');
    B_static = blade_pt_fn(x(3));
    [phi, ~, ~] = eval_arb_heave(D_static, B_static, rk0, arb0, rock_th, dz_vec, zw, arb_ax, u);

    nW = numel(dz_vec);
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

function [c, ceq] = arb_blade_nonlcon(x, to3D, blade_pt_fn, rk0, arb0, rock_th, dz_vec, zw, arb_ax, settings, min_dl, sin_min_trans, u)
    D = to3D(x(1:2)');
    B = blade_pt_fn(x(3));
    ceq = [];

    % Mindig allando hosszu 4 elemu c vektor (fmincon/quadprog stabilitas miatt!)
    c = zeros(4, 1);

    % 1) Min. tavolsag a rocker meglevo pontjaitol
    ref = [rk0.PushrodRocker; rk0.RockerCenter; rk0.DamperRocker; rk0.RockerAxis];
    d_min = min(vecnorm(ref - D, 2, 2));
    c(1) = settings.ARBMinDist - d_min;

    % 2) Rocker + ARB negyszog max. terulet
    if settings.ARBMaxArea > 0
        a1 = 0.5 * norm(cross(rk0.PushrodRocker - rk0.RockerCenter, rk0.DamperRocker - rk0.RockerCenter));
        a2 = 0.5 * norm(cross(rk0.DamperRocker - rk0.RockerCenter, D - rk0.RockerCenter));
        c(2) = (a1 + a2) - settings.ARBMaxArea;
    else
        c(2) = -1;
    end

    % 3) Min. droplink hossz + 4) Min. 3D eroatadasi szog a teljes rugout menten
    [phi, sin_alpha, L_drop] = eval_arb_heave(D, B, rk0, arb0, rock_th, dz_vec, zw, arb_ax, u);
    c(3) = min_dl - L_drop;

    if any(~isfinite(phi))
        c(4) = 1.0;
    else
        c(4) = sin_min_trans - min(sin_alpha);
    end
end

function res = append_arb_extras(res, arb_ax, k_arb_bar)
    nW = numel(res.dz);
    res.ARB_TransAngle = nan(1, nW);
    res.ARB_WheelRate  = nan(1, nW);
    for k = 1:nW
        if isfield(res, 'arb_heave') && ~isempty(res.arb_heave{k})
            a = res.arb_heave{k};
            e_tan = cross(arb_ax, a.BL - a.TL);
            nt = norm(e_tan);
            dl_v = a.DL - a.BL;
            nd = norm(dl_v);
            if nt > 1e-9 && nd > 1e-9
                sa = min(1, max(0, abs(dot(e_tan / nt, dl_v / nd))));
                res.ARB_TransAngle(k) = rad2deg(asin(sa));
            end
        end
        if isfinite(res.ARB_MR(k)) && res.ARB_MR(k) > 1e-6
            if k_arb_bar > 0
                res.ARB_WheelRate(k) = k_arb_bar / (res.ARB_MR(k)^2);
            else
                res.ARB_WheelRate(k) = 1.0 / (res.ARB_MR(k)^2);
            end
        end
    end
end

function v = get_opt_field(s, name, def)
    if isstruct(s) && isfield(s, name) && ~isempty(s.(name))
        v = s.(name);
    else
        v = def;
    end
end
