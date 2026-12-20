function res = kt_daa_quarter(cfg)
%KT_DAA_QUARTER Double A-arm negyedauto kinematika (bal oldal, heave + kormanyzas, csendes).

    st = kt_common_settings(cfg);
    [points, has_arb, arb_warn] = kt_daa_points(cfg, true);
    P0 = vertcat(points.pos);
    nP = size(P0, 1);
    fixed_idx = find([points.fixed]);
    free_idx  = find(~[points.fixed]);
    x7_init = P0(7, 1);

    cons = kt_daa_constraints(P0, has_arb, st.pushrod_mount);
    [P0, static_res_norm, static_warn] = kt_daa_static(P0, cons, free_idx, cfg.name);

    wt = st.wheel_travel_range;  nW = numel(wt);
    sr = st.steering_range;      nS = numel(sr);
    zw = find(wt == 0, 1);       zs = find(sr == 0, 1);

    positions = zeros(nP, 3, nW, nS);
    for iz = 1:nW
        for ir = 1:nS
            positions(:, :, iz, ir) = P0;
            positions(fixed_idx, 3, iz, ir) = P0(fixed_idx, 3) - wt(iz);
        end
    end

    opts = optimoptions('fsolve', 'Display', 'off', 'MaxIterations', 5000, ...
        'StepTolerance', 1e-20, 'FunctionTolerance', 1e-20, 'Algorithm', 'levenberg-marquardt');
    tgt.x7 = x7_init; tgt.z15 = P0(15, 3);
    static_y7 = P0(7, 2); static_z7 = P0(7, 3);

    for dir = {zw-1:-1:1, zw+1:nW}
        cur = P0(free_idx, :); cur_dz = 0;
        for iz = dir{1}
            dz = wt(iz);
            Pb = P0; Pb(fixed_idx, 3) = Pb(fixed_idx, 3) - dz;
            x0 = cur + [0 0 dz - cur_dz];
            tgt.y7 = static_y7; tgt.z7 = static_z7 - dz;
            x = fsolve(@(x) kt_daa_residuals(x, Pb, cons, free_idx, tgt), reshape(x0', 1, []), opts);
            cur = reshape(x, 3, [])';
            Pb(free_idx, :) = cur;
            positions(:, :, iz, zs) = Pb;
            cur_dz = dz;
        end
    end

    for iz = 1:nW
        dz = wt(iz);
        for dir = {zs-1:-1:1, zs+1:nS}
            cur = positions(free_idx, :, iz, zs); cur_dy = 0;
            for ir = dir{1}
                dy = sr(ir);
                Pb = P0; Pb(fixed_idx, 3) = Pb(fixed_idx, 3) - dz;
                x0 = cur + [0 dy - cur_dy 0];
                tgt.y7 = static_y7 + dy; tgt.z7 = static_z7 - dz;
                x = fsolve(@(x) kt_daa_residuals(x, Pb, cons, free_idx, tgt), reshape(x0', 1, []), opts);
                cur = reshape(x, 3, [])';
                Pb(free_idx, :) = cur;
                positions(:, :, iz, ir) = Pb;
                cur_dy = dy;
            end
        end
    end

    n0 = [0; 1; 0];
    ref = kt_daa_reference(P0, n0, st.wheel_radius);
    S = kt_daa_side_params(positions, ref, true, has_arb);
    S.initial_normal = n0;

    ic = kt_ic_jacobian(S.positions, S.contact_patch, 'DAA', S.R_hist, S.initial_normal);
    S = merge_ic(S, ic);

    RC = zeros(nW, nS, 1, 3);
    rc_diag_static = struct();
    for iz = 1:nW
        for ir = 1:nS
            cp  = reshape(S.contact_patch(iz, ir, 1, :), 1, 3);
            fic = reshape(S.front_ic(iz, ir, 1, :), 1, 3);
            sic = reshape(S.side_ic(iz, ir, 1, :), 1, 3);
            [RC(iz, ir, 1, :), dg] = kt_rc_3d(cp, fic, sic, ...
                kt_mirror_y(cp), kt_mirror_y(fic), kt_mirror_y(sic));
            if iz == zw && ir == zs
                rc_diag_static = dg;
                rc_diag_static.RC = reshape(RC(iz, ir, 1, :), 1, 3);
            end
        end
    end

    S = kt_side_post(S, wt, st, [zw zs 1], struct('push_rocker', 9, 'push_upright', 10));

    warns = {};
    if ~isempty(arb_warn), warns{end+1} = arb_warn; end
    if ~isempty(static_warn), warns{end+1} = static_warn; end

    res = kt_result_header(cfg, st, points, has_arb);
    res.zero_wheel = zw; res.zero_steer = zs; res.zero_roll = 1;
    res.roll_center = RC;
    res.L = S;
    res.reports = struct( ...
        'static_residual', static_res_norm, ...
        'rc_diag',         rc_diag_static, ...
        'warnings',        {warns});
end

function S = merge_ic(S, ic)
    f = {'front_ic', 'side_ic', 'ia_dir', 'ia_point', 'front_vsa', 'side_vsa'};
    for k = 1:numel(f), S.(f{k}) = ic.(f{k}); end
end
