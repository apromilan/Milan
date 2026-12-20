function res = kt_daa_axle(cfg)
%KT_DAA_AXLE Double A-arm teljes tengely (bal + jobb oldal): heave + kormanyzas + roll (csendes).

    st = kt_common_settings(cfg);
    points_L = kt_daa_points(cfg, false);
    points_R = points_L;
    for i = 1:numel(points_R)
        points_R(i).name = strrep(points_L(i).name, 'left', 'right');
        points_R(i).pos  = kt_mirror_y(points_L(i).pos);
    end
    P0L = vertcat(points_L.pos);  P0R = vertcat(points_R.pos);
    nP = size(P0L, 1);
    fixed_idx = find([points_L.fixed]);
    free_idx  = find(~[points_L.fixed]);
    x7L = P0L(7, 1); x7R = P0R(7, 1);

    consL = kt_daa_constraints(P0L, false, st.pushrod_mount);
    consR = kt_daa_constraints(P0R, false, st.pushrod_mount);
    [P0L, res_norm_L, warn_L] = kt_daa_static(P0L, consL, free_idx, [cfg.name ' L']);
    [P0R, res_norm_R, warn_R] = kt_daa_static(P0R, consR, free_idx, [cfg.name ' R']);

    spec = kt_draw_spec('DAA', nP, false, st.pushrod_mount);
    rk_rows = spec.rocker_rows;
    arb = kt_load_arb(st.arb_type, cfg.arb_table);

    wt = st.wheel_travel_range; sr = st.steering_range; rr = st.roll_range;
    nW = numel(wt); nS = numel(sr); nR = numel(rr);
    zw = find(wt == 0, 1); zs = find(sr == 0, 1); zr = find(rr == 0, 1);

    posL = zeros(nP, 3, nW, nS, nR); posR = posL;
    rocker_L = zeros(nW, nS, nR); rocker_R = rocker_L;
    arb_hist  = nan(nW, nS, nR, 6, 3);
    arb_phi_L = nan(nW, nS, nR); arb_phi_R = arb_phi_L; arb_twist = arb_phi_L;
    pivot = zeros(nW, 1);

    ref_L = kt_daa_reference(P0L, [0;  1; 0], st.wheel_radius);
    ref_R = kt_daa_reference(P0R, [0; -1; 0], st.wheel_radius);
    RK0_L = P0L(rk_rows, :); RK0_R = P0R(rk_rows, :);

    opts = optimoptions('fsolve', 'Display', 'off', 'MaxIterations', 5000, ...
        'StepTolerance', 1e-20, 'FunctionTolerance', 1e-20, 'Algorithm', 'levenberg-marquardt');
    solveL = @(dz, dy, ro, pz) kt_daa_axle_solve_side(P0L, consL, free_idx, fixed_idx, x7L, dz, dy, ro, pz, opts);
    solveR = @(dz, dy, ro, pz) kt_daa_axle_solve_side(P0R, consR, free_idx, fixed_idx, x7R, dz, dy, ro, pz, opts);

    pivot_z = 0;
    for iz = 1:nW
        dz = wt(iz);
        Pc = solveL(dz, 0, 0, pivot_z);
        Pm = solveL(dz - 1, 0, 0, pivot_z);
        Pp = solveL(dz + 1, 0, 0, pivot_z);
        wc = kt_daa_wheel_params(Pc, ref_L, true);
        R_m = kt_kabsch_rotation(ref_L.A0, Pm([6 3 8], :));
        R_p = kt_kabsch_rotation(ref_L.A0, Pp([6 3 8], :));
        ic = kt_instant_centers(R_m, R_p, Pm(15, :) + [0 0 dz - 1], Pp(15, :) + [0 0 dz + 1], ...
            Pc(15, :) + [0 0 dz], wc.cp, dz);
        RC_pure = kt_rc_mirrored(wc.cp, ic.front, ic.ia_dir);
        pivot(iz) = RC_pure(3);
        pivot_z   = RC_pure(3);

        for ir = 1:nS
            for iroll = 1:nR
                ro = rr(iroll);
                PL = solveL(dz, sr(ir), ro, pivot_z);
                PR = solveR(dz, sr(ir), ro, pivot_z);
                posL(:, :, iz, ir, iroll) = PL;
                posR(:, :, iz, ir, iroll) = PR;
                Rr = kt_roll_matrix(ro);
                RK_L = PL(rk_rows, :); RK_R = PR(rk_rows, :);
                rocker_L(iz, ir, iroll) =  kt_rocker_angle_deg(RK_L, P0L(9, :), dz, Rr, pivot_z);
                rocker_R(iz, ir, iroll) = -kt_rocker_angle_deg(RK_R, P0R(9, :), dz, Rr, pivot_z);
                if arb.has
                    D_L = kt_rocker_carry(RK0_L, RK_L, arb.D_L);
                    D_R = kt_rocker_carry(RK0_R, RK_R, arb.D_R);
                    [Parb, phL, phR, tw] = kt_arb_solve(arb, D_L, D_R, dz, Rr, pivot_z);
                    arb_hist(iz, ir, iroll, :, :) = Parb;
                    arb_phi_L(iz, ir, iroll) = phL; arb_phi_R(iz, ir, iroll) = phR;
                    arb_twist(iz, ir, iroll) = tw;
                end
            end
        end
    end

    L = kt_daa_side_params(posL, ref_L, true, false);
    R = kt_daa_side_params(posR, ref_R, false, false);
    L.initial_normal = [0;  1; 0];
    R.initial_normal = [0; -1; 0];
    L = merge_ic(L, kt_ic_jacobian(L.positions, L.contact_patch, 'DAA', L.R_hist, L.initial_normal));
    R = merge_ic(R, kt_ic_jacobian(R.positions, R.contact_patch, 'DAA', R.R_hist, R.initial_normal));
    L.rocker_angle = rocker_L; R.rocker_angle = rocker_R;
    L.arb_phi = arb_phi_L;     R.arb_phi = arb_phi_R;
    if arb.has
        L.arb_angle = arb_phi_L; R.arb_angle = arb_phi_R;
        L.arb_blade = reshape(arb_hist(:, :, :, 2, :) - arb_hist(:, :, :, 3, :), nW, nS, nR, 3);
        R.arb_blade = reshape(arb_hist(:, :, :, 5, :) - arb_hist(:, :, :, 6, :), nW, nS, nR, 3);
        L.arb_axis  = arb.axis_dir; R.arb_axis = arb.axis_dir;
    end

    RC = zeros(nW, nS, nR, 3);
    for iz = 1:nW
        for ir = 1:nS
            for iroll = 1:nR
                g = @(S, f) reshape(S.(f)(iz, ir, iroll, :), 1, 3);
                RC(iz, ir, iroll, :) = kt_rc_3d(g(L, 'contact_patch'), g(L, 'front_ic'), g(L, 'side_ic'), ...
                                                g(R, 'contact_patch'), g(R, 'front_ic'), g(R, 'side_ic'));
            end
        end
    end

    pidx = struct('push_rocker', 9, 'push_upright', 10);
    L = kt_side_post(L, wt, st, [zw zs zr], pidx);
    R = kt_side_post(R, wt, st, [zw zs zr], pidx);
    arb_rep = kt_arb_report(arb, arb_twist(:, zs, zr), arb_twist(zw, zs, :), rr);

    warns = arb.warnings;
    if ~isempty(warn_L), warns{end+1} = warn_L; end
    if ~isempty(warn_R), warns{end+1} = warn_R; end
    if ~isempty(arb_rep.warning), warns{end+1} = arb_rep.warning; end

    res = kt_result_header(cfg, st, points_L, arb.has);
    res.zero_wheel = zw; res.zero_steer = zs; res.zero_roll = zr;
    res.roll_center   = RC;
    res.pivot_history = pivot;
    res.arb = arb;
    res.arb_hist  = arb_hist;
    res.arb_twist = arb_twist;
    res.L = L; res.R = R;
    res.reports = struct( ...
        'static_residual_L', res_norm_L, ...
        'static_residual_R', res_norm_R, ...
        'arb_report',        arb_rep, ...
        'warnings',          {warns});
end

function S = merge_ic(S, ic)
    f = {'front_ic', 'side_ic', 'ia_dir', 'ia_point', 'front_vsa', 'side_vsa'};
    for k = 1:numel(f), S.(f{k}) = ic.(f{k}); end
end
