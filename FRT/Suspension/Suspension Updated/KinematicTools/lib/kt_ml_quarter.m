function res = kt_ml_quarter(cfg)
%KT_ML_QUARTER Multilink negyedauto kinematika (bal oldal, heave + kormanyzas, csendes).

    st = kt_common_settings(cfg);
    [mlp, points] = kt_ml_points(cfg);
    ml = kt_ml_prepare(mlp.C, mlp.K, mlp.WC);
    rk = mlp.rk;
    push_link = kt_ml_pushrod_mount(st.pushrod_mount);
    L_push = norm(rk.push_rocker - rk.push_upright);
    n0 = [0; 1; 0];

    wt = st.wheel_travel_range; nW = numel(wt);
    sr = st.steering_range;     nS = numel(sr);
    zw = find(wt == 0, 1);      zs = find(sr == 0, 1);
    nP = numel(points);

    opts = optimoptions('lsqnonlin', 'Display', 'off', 'MaxIterations', 10000, 'FunctionTolerance', 1e-200);
    z3 = zeros(nW, nS); z4 = zeros(nW, nS, 1, 3);
    S.positions = zeros(nP, 3, nW, nS);
    S.camber = z3; S.toe = z3; S.kpi = z3; S.caster = z3;
    S.scrub_radius = z3; S.mechanical_trail = z3; S.half_track = z3;
    S.damper_length = z3; S.rocker_angle = z3;
    S.arb_angle = nan(nW, nS); S.arb_blade = [];
    S.contact_patch = z4; S.wheel_center = z4;
    S.R_hist = zeros(nW, nS, 1, 3, 3);
    UP = zeros(nW, nS, 1, 5, 3);
    S.initial_normal = n0;

    I3 = eye(3);
    q0_straight = [ml.WC(1), ml.WC(2), 0, 0, 0];
    for iz = 1:nW
        dz = wt(iz);
        C_moved = ml.C; C_moved(:, 3) = ml.C(:, 3) - dz;
        s0 = kt_ml_solve_side(C_moved, ml, q0_straight, n0, opts);
        q0_straight = s0.q;
        for ir = 1:nS
            C_cur = C_moved; C_cur(5, 2) = C_moved(5, 2) + sr(ir);
            s = kt_ml_solve_side(C_cur, ml, q0_straight, n0, opts);
            w = kt_ml_wheel_params(s, true);
            S.camber(iz, ir) = w.camber;  S.toe(iz, ir) = w.toe;
            S.kpi(iz, ir) = w.kpi;        S.caster(iz, ir) = w.caster;
            S.scrub_radius(iz, ir) = w.scrub; S.mechanical_trail(iz, ir) = w.trail;
            S.half_track(iz, ir) = w.half_track;
            S.contact_patch(iz, ir, 1, :) = s.cp;
            S.wheel_center(iz, ir, 1, :)  = s.WC;
            S.R_hist(iz, ir, 1, :, :) = s.R;
            UP(iz, ir, 1, :, :) = s.K;

            P10 = kt_ml_pushrod_point(push_link, rk.push_upright, ml, s);
            [RK, rang] = kt_rocker_solve(rk, L_push, P10, dz, I3, 0);
            S.rocker_angle(iz, ir) = rang;
            S.damper_length(iz, ir) = norm(RK(4, :) - RK(5, :));
            S.positions(:, :, iz, ir) = kt_ml_layout(s, RK);
        end
    end

    ic = kt_ic_jacobian(S.positions, S.contact_patch, 'MULTILINK', S.R_hist, S.initial_normal);
    f = {'front_ic', 'side_ic', 'ia_dir', 'ia_point', 'front_vsa', 'side_vsa'};
    for k = 1:numel(f), S.(f{k}) = ic.(f{k}); end

    RC = zeros(nW, nS, 1, 3);
    for iz = 1:nW
        for ir = 1:nS
            cp  = reshape(S.contact_patch(iz, ir, 1, :), 1, 3);
            fic = reshape(S.front_ic(iz, ir, 1, :), 1, 3);
            sic = reshape(S.side_ic(iz, ir, 1, :), 1, 3);
            RC(iz, ir, 1, :) = kt_rc_3d(cp, fic, sic, ...
                kt_mirror_y(cp), kt_mirror_y(fic), kt_mirror_y(sic));
        end
    end

    S = kt_side_post(S, wt, st, [zw zs 1], struct('push_rocker', 12, 'push_upright', 13));

    res = kt_result_header(cfg, st, points, false);
    res.zero_wheel = zw; res.zero_steer = zs; res.zero_roll = 1;
    res.roll_center = RC;
    res.L = S;
    res.reports = struct( ...
        'static_summary', sprintf('Pushrod bekötés: %s | Static damper = %.3f mm | Static rocker = %.3f°', ...
            st.pushrod_mount, S.damper_length(zw, zs), S.rocker_angle(zw, zs)), ...
        'warnings', {{}});
end
