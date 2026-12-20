function res = kt_ml_axle(cfg)
%KT_ML_AXLE Multilink teljes tengely (bal + jobb oldal): heave + kormanyzas + roll (csendes).

    st = kt_common_settings(cfg);
    [mlp, points] = kt_ml_points(cfg);
    mlL = kt_ml_prepare(mlp.C, mlp.K, mlp.WC);
    mlR = kt_ml_prepare(kt_mirror_y(mlp.C), kt_mirror_y(mlp.K), kt_mirror_y(mlp.WC));
    rkL = mlp.rk;
    rkR = structfun(@kt_mirror_y, rkL, 'UniformOutput', false);
    arb = kt_load_arb(st.arb_type, cfg.arb_table);
    push_link = kt_ml_pushrod_mount(st.pushrod_mount);
    L_push_L = norm(rkL.push_rocker - rkL.push_upright);
    L_push_R = norm(rkR.push_rocker - rkR.push_upright);
    RK0_L = [rkL.axis; rkL.center; rkL.push_rocker; rkL.damper_rocker; rkL.damper_chassis; rkL.push_upright];
    RK0_R = [rkR.axis; rkR.center; rkR.push_rocker; rkR.damper_rocker; rkR.damper_chassis; rkR.push_upright];
    n0L = [0; 1; 0]; n0R = [0; -1; 0];

    wt = st.wheel_travel_range; sr = st.steering_range; rr = st.roll_range;
    nW = numel(wt); nS = numel(sr); nR = numel(rr);
    zw = find(wt == 0, 1); zs = find(sr == 0, 1); zr = find(rr == 0, 1);
    nP = numel(points);

    opts = optimoptions('lsqnonlin', 'Display', 'off', 'MaxIterations', 10000, 'FunctionTolerance', 1e-200);
    L = init_side(nP, nW, nS, nR, n0L);
    R = init_side(nP, nW, nS, nR, n0R);
    RC = zeros(nW, nS, nR, 3);
    pivot = zeros(nW, 1);
    arb_hist  = nan(nW, nS, nR, 6, 3);
    arb_twist = nan(nW, nS, nR);

    q0L = [mlL.WC(1), mlL.WC(2), 0, 0, 0];
    q0R = [mlR.WC(1), mlR.WC(2), 0, 0, 0];
    [pivot_z, q0L, q0R] = pure_heave_rc(mlL, mlR, 0, 0, q0L, q0R, n0L, n0R, opts);

    for iz = 1:nW
        dz = wt(iz);
        [pure_rc_z, q0L, q0R] = pure_heave_rc(mlL, mlR, dz, pivot_z, q0L, q0R, n0L, n0R, opts);
        pivot(iz) = pure_rc_z;
        for ir = 1:nS
            for iroll = 1:nR
                ro = rr(iroll);
                Rr = kt_roll_matrix(ro);
                sL = kt_ml_solve_side(kt_ml_chassis(mlL.C, dz, sr(ir), ro, pure_rc_z), mlL, q0L, n0L, opts);
                sR = kt_ml_solve_side(kt_ml_chassis(mlR.C, dz, sr(ir), ro, pure_rc_z), mlR, q0R, n0R, opts);
                icL = kt_ml_local_ic(mlL, sL, dz, sr(ir), ro, pure_rc_z, n0L, opts);
                icR = kt_ml_local_ic(mlR, sR, dz, sr(ir), ro, pure_rc_z, n0R, opts);
                RC(iz, ir, iroll, :) = kt_rc_2d(icL.m, sL.cp, icR.m, sR.cp);

                [RK_L, rang_L] = kt_rocker_solve(rkL, L_push_L, kt_ml_pushrod_point(push_link, rkL.push_upright, mlL, sL), dz, Rr, pure_rc_z);
                [RK_R, rang_R] = kt_rocker_solve(rkR, L_push_R, kt_ml_pushrod_point(push_link, rkR.push_upright, mlR, sR), dz, Rr, pure_rc_z);
                L = store(L, iz, ir, iroll, sL, kt_ml_wheel_params(sL, true),  icL, RK_L,  rang_L);
                R = store(R, iz, ir, iroll, sR, kt_ml_wheel_params(sR, false), icR, RK_R, -rang_R);

                if arb.has
                    D_L = kt_rocker_carry(RK0_L, RK_L, arb.D_L);
                    D_R = kt_rocker_carry(RK0_R, RK_R, arb.D_R);
                    [Parb, phL, phR, tw] = kt_arb_solve(arb, D_L, D_R, dz, Rr, pure_rc_z);
                    arb_hist(iz, ir, iroll, :, :) = Parb;
                    L.arb_phi(iz, ir, iroll) = phL; R.arb_phi(iz, ir, iroll) = phR;
                    arb_twist(iz, ir, iroll) = tw;
                end
            end
        end
        pivot_z = pure_rc_z;
    end

    % 5-rudas Jakobi IC (csapszeg-csatolas mentesitve) es 3-sikos Roll Center
    icL_all = kt_ic_jacobian(L.positions, L.contact_patch, 'MULTILINK', L.R_hist, n0L);
    icR_all = kt_ic_jacobian(R.positions, R.contact_patch, 'MULTILINK', R.R_hist, n0R);
    f_ic = {'front_ic', 'side_ic', 'ia_dir', 'ia_point', 'front_vsa', 'side_vsa'};
    for fi = 1:numel(f_ic)
        L.(f_ic{fi}) = icL_all.(f_ic{fi});
        R.(f_ic{fi}) = icR_all.(f_ic{fi});
    end
    for iz = 1:nW
        for ir = 1:nS
            for iroll = 1:nR
                g = @(S, f) reshape(S.(f)(iz, ir, iroll, :), 1, 3);
                RC(iz, ir, iroll, :) = kt_rc_3d(g(L, 'contact_patch'), g(L, 'front_ic'), g(L, 'side_ic'), ...
                                                g(R, 'contact_patch'), g(R, 'front_ic'), g(R, 'side_ic'));
            end
        end
    end

    arb_rep = kt_arb_report(arb, arb_twist(:, zs, zr), arb_twist(zw, zs, :), rr);
    stat_sum = sprintf('Pushrod: %s | Static damper L/R = %.3f / %.3f mm | Static rocker L/R = %.3f / %.3f°', ...
        st.pushrod_mount, L.damper_length(zw, zs, zr), R.damper_length(zw, zs, zr), ...
        L.rocker_angle(zw, zs, zr), R.rocker_angle(zw, zs, zr));

    if arb.has
        L.arb_angle = L.arb_phi; R.arb_angle = R.arb_phi;
        L.arb_blade = reshape(arb_hist(:, :, :, 2, :) - arb_hist(:, :, :, 3, :), nW, nS, nR, 3);
        R.arb_blade = reshape(arb_hist(:, :, :, 5, :) - arb_hist(:, :, :, 6, :), nW, nS, nR, 3);
        L.arb_axis  = arb.axis_dir; R.arb_axis = arb.axis_dir;
    end
    pidx = struct('push_rocker', 12, 'push_upright', 13);
    L = kt_side_post(L, wt, st, [zw zs zr], pidx);
    R = kt_side_post(R, wt, st, [zw zs zr], pidx);

    warns = arb.warnings;
    if ~isempty(arb_rep.warning), warns{end+1} = arb_rep.warning; end

    res = kt_result_header(cfg, st, points, arb.has);
    res.zero_wheel = zw; res.zero_steer = zs; res.zero_roll = zr;
    res.roll_center   = RC;
    res.pivot_history = pivot;
    res.arb = arb;
    res.arb_hist  = arb_hist;
    res.arb_twist = arb_twist;
    res.L = L; res.R = R;
    res.reports = struct( ...
        'static_summary', stat_sum, ...
        'arb_report',     arb_rep, ...
        'warnings',       {warns});
end

function [rc_z, qL, qR] = pure_heave_rc(mlL, mlR, dz, pivot_z, q0L, q0R, n0L, n0R, opts)
    sL = kt_ml_solve_side(kt_ml_chassis(mlL.C, dz, 0, 0, pivot_z), mlL, q0L, n0L, opts);
    sR = kt_ml_solve_side(kt_ml_chassis(mlR.C, dz, 0, 0, pivot_z), mlR, q0R, n0R, opts);
    icL = kt_ml_local_ic(mlL, sL, dz, 0, 0, pivot_z, n0L, opts);
    icR = kt_ml_local_ic(mlR, sR, dz, 0, 0, pivot_z, n0R, opts);
    RC = kt_rc_2d(icL.m, sL.cp, icR.m, sR.cp);
    rc_z = RC(3); qL = sL.q; qR = sR.q;
end

function S = init_side(nP, nW, nS, nR, n0)
    z3 = zeros(nW, nS, nR); z4 = zeros(nW, nS, nR, 3);
    S.positions = zeros(nP, 3, nW, nS, nR);
    S.camber = z3; S.toe = z3; S.kpi = z3; S.caster = z3;
    S.scrub_radius = z3; S.mechanical_trail = z3; S.half_track = z3;
    S.damper_length = z3; S.rocker_angle = z3;
    S.arb_angle = nan(nW, nS, nR); S.arb_phi = nan(nW, nS, nR); S.arb_blade = [];
    S.contact_patch = z4; S.wheel_center = z4;
    S.front_ic = z4; S.side_ic = z4; S.ia_dir = z4; S.ia_point = z4;
    S.front_vsa = z3; S.side_vsa = z3;
    S.R_hist = zeros(nW, nS, nR, 3, 3);
    S.initial_normal = n0;
end

function S = store(S, iz, ir, iroll, s, w, ic, RK, rang)
    S.camber(iz, ir, iroll) = w.camber;   S.toe(iz, ir, iroll) = w.toe;
    S.kpi(iz, ir, iroll) = w.kpi;         S.caster(iz, ir, iroll) = w.caster;
    S.scrub_radius(iz, ir, iroll) = w.scrub;
    S.mechanical_trail(iz, ir, iroll) = w.trail;
    S.half_track(iz, ir, iroll) = w.half_track;
    S.contact_patch(iz, ir, iroll, :) = s.cp;
    S.wheel_center(iz, ir, iroll, :)  = s.WC;
    S.R_hist(iz, ir, iroll, :, :) = s.R;
    S.front_ic(iz, ir, iroll, :) = ic.front;
    S.side_ic(iz, ir, iroll, :)  = ic.side;
    S.ia_dir(iz, ir, iroll, :)   = ic.ia_dir;
    S.ia_point(iz, ir, iroll, :) = ic.front;
    S.front_vsa(iz, ir, iroll) = hypot(ic.front(2) - s.cp(2), ic.front(3) - s.cp(3));
    S.side_vsa(iz, ir, iroll)  = hypot(ic.side(1)  - s.cp(1), ic.side(3)  - s.cp(3));
    S.rocker_angle(iz, ir, iroll) = rang;
    S.damper_length(iz, ir, iroll) = norm(RK(4, :) - RK(5, :));
    S.positions(:, :, iz, ir, iroll) = kt_ml_layout(s, RK);
end
