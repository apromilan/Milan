function [st, q_sol] = opt_eval_state(model_type, C, K, WC_init, dz, dy, roll_deg, settings, opts_solve, pivot_z_in, q_guess)
%OPT_EVAL_STATE Egyetlen kinematikai allapot megoldasa (DAA vagy Multilink, bal oldal).
%   C: [5x3] vazpontok, K: [3x3] (DAA) vagy [5x3] (Multilink) upright pontok.
%   q_guess (opcionalis): elozo lepes megoldasa warm-starthoz (2-4x gyorsabb fsolve).

    if nargin < 11, q_guess = []; end
    q_sol = [];

    u = opt_math_utils();
    st = struct('ok', false, 'camber', 0, 'toe', 0, 'kpi', 0, 'caster', 0, ...
        'trail', 0, 'scrub', 0, 'rc_z', 0, 'anti_pitch', 0, 'phi_pitch', 0, ...
        'C_cur', C, 'K_cur', K, 'WC', WC_init, 'CP', [WC_init(1), WC_init(2), 0], ...
        'R', eye(3), 'ia_point', [0 0 0], 'ia_dir', [0 1 0], 'side_ic', [NaN NaN NaN]);

    pivot_z = 0;
    if abs(roll_deg) > 1e-9
        if nargin >= 10 && isfinite(pivot_z_in)
            pivot_z = pivot_z_in;
        else
            s_ph = opt_eval_state(model_type, C, K, WC_init, dz, 0, 0, settings, opts_solve, 0);
            if s_ph.ok, pivot_z = s_ph.rc_z; else, pivot_z = 50; end
        end
    end

    r = deg2rad(roll_deg);
    Rroll = [1 0 0; 0 cos(r) -sin(r); 0 sin(r) cos(r)];
    pivot = [0; 0; pivot_z];
    move_ch = @(p) (Rroll * ([p(1); p(2); p(3) - dz] - pivot) + pivot)';

    if strcmpi(model_type, 'DAA')
        [st, q_sol] = solve_daa(C, K, WC_init, dz, dy, move_ch, settings, opts_solve, u, st, q_guess);
    else
        [st, q_sol] = solve_ml(C, K, WC_init, dz, dy, move_ch, settings, opts_solve, u, st, q_guess);
    end
end

function [st, q_sol] = solve_daa(C, K, WC_init, dz, dy, move_ch, settings, opts, u, st, q_guess)
    q_sol = [];
    p1 = C(1,:); p2 = C(2,:); p3 = K(1,:);
    p4 = C(3,:); p5 = C(4,:); p6 = K(2,:);
    p7 = C(5,:); p8 = K(3,:);
    p15 = WC_init(:)';

    L13  = norm(p1 - p3);  L23  = norm(p2 - p3);
    L46  = norm(p4 - p6);  L56  = norm(p5 - p6);
    L36  = norm(p3 - p6);  L86  = norm(p8 - p6);  L83 = norm(p8 - p3);
    L78  = norm(p7 - p8);
    L315 = norm(p3 - p15); L615 = norm(p6 - p15); L815 = norm(p8 - p15);

    c1 = move_ch(p1); c2 = move_ch(p2);
    c4 = move_ch(p4); c5 = move_ch(p5);
    c7 = move_ch(p7); c7(2) = c7(2) + dy;

    z15_stat = p15(3);
    x7_stat  = p7(1);
    c7z_tgt  = c7(3);

    q_cold = [move_ch(p3), move_ch(p6), move_ch(p8), move_ch(p15)];
    q_cold(12) = z15_stat;

    use_warm = ~isempty(q_guess) && numel(q_guess) == 12 && all(isfinite(q_guess));
    if use_warm
        q0 = q_guess(:)';
        q0(12) = z15_stat;
    else
        q0 = q_cold;
    end

    res_fn = @(x) [
        norm(x(1:3)  - c1)^2   - L13^2;
        norm(x(1:3)  - c2)^2   - L23^2;
        norm(x(4:6)  - c4)^2   - L46^2;
        norm(x(4:6)  - c5)^2   - L56^2;
        norm(x(1:3)  - x(4:6)) - L36;
        norm(x(7:9)  - x(4:6)) - L86;
        norm(x(7:9)  - x(1:3)) - L83;
        norm(x(7:9)  - [x7_stat, c7(2), c7z_tgt])^2 - L78^2;
        norm(x(1:3)  - x(10:12)) - L315;
        norm(x(4:6)  - x(10:12)) - L615;
        norm(x(7:9)  - x(10:12)) - L815;
        x(12) - z15_stat
    ];

    solved = false;
    try
        [xsol, ~, ef] = fsolve(res_fn, q0, opts);
        if ef > 0 || norm(res_fn(xsol)) <= 1e-2
            solved = true;
        end
    catch
    end
    if ~solved && use_warm
        try
            [xsol, ~, ef] = fsolve(res_fn, q_cold, opts);
            if ef > 0 || norm(res_fn(xsol)) <= 1e-2
                solved = true;
            end
        catch
        end
    end
    if ~solved, return; end

    q_sol = xsol(:)';
    u_up = xsol(1:3); u_lo = xsol(4:6); u_tr = xsol(7:9); wc = xsol(10:12);
    R = u.kabsch([p6; p3; p8], [u_lo; u_up; u_tr]);

    st = finish_wheel_metrics(st, [c1; c2; c4; c5; c7], [u_up; u_lo; u_tr], ...
        wc, R, u_up, u_lo, dz, settings, u, ...
        norm(cross(c2 - c1, u_up - c1)) > 1e-6);
end

function [st, q_sol] = solve_ml(C, K, WC_init, dz, dy, move_ch, settings, opts, u, st, q_guess)
    q_sol = [];
    pWC = WC_init(:)';
    L = vecnorm(C - K, 2, 2);
    K_loc = K - pWC;
    n_links = size(C, 1);

    C_cur = zeros(n_links, 3);
    for k = 1:n_links
        C_cur(k, :) = move_ch(C(k, :));
    end
    C_cur(5, 2) = C_cur(5, 2) + dy;

    q_cold = [pWC(1), pWC(2), 0, 0, 0];
    use_warm = ~isempty(q_guess) && numel(q_guess) == 5 && all(isfinite(q_guess));
    if use_warm
        q0 = q_guess(:)';
    else
        q0 = q_cold;
    end
    z_wc = pWC(3);

    function res = ml_res(q)
        WC_q = [q(1), q(2), z_wc];
        rx = q(3); ry = q(4); rz = q(5);
        Rx = [1 0 0; 0 cos(rx) -sin(rx); 0 sin(rx) cos(rx)];
        Ry = [cos(ry) 0 sin(ry); 0 1 0; -sin(ry) 0 cos(ry)];
        Rz = [cos(rz) -sin(rz) 0; sin(rz) cos(rz) 0; 0 0 1];
        Rq = Rz * Ry * Rx;
        res = zeros(n_links, 1);
        for ii = 1:n_links
            Ki = WC_q + (Rq * K_loc(ii, :)')';
            res(ii) = norm(Ki - C_cur(ii, :)) - L(ii);
        end
    end

    solved = false;
    try
        [qsol, ~, ef] = fsolve(@ml_res, q0, opts);
        if ef > 0 || norm(ml_res(qsol)) <= 1e-2
            solved = true;
        end
    catch
    end
    if ~solved && use_warm
        try
            [qsol, ~, ef] = fsolve(@ml_res, q_cold, opts);
            if ef > 0 || norm(ml_res(qsol)) <= 1e-2
                solved = true;
            end
        catch
        end
    end
    if ~solved, return; end

    q_sol = qsol(:)';
    wc = [qsol(1), qsol(2), z_wc];
    rx = qsol(3); ry = qsol(4); rz = qsol(5);
    Rx = [1 0 0; 0 cos(rx) -sin(rx); 0 sin(rx) cos(rx)];
    Ry = [cos(ry) 0 sin(ry); 0 1 0; -sin(ry) 0 cos(ry)];
    Rz = [cos(rz) -sin(rz) 0; sin(rz) cos(rz) 0; 0 0 1];
    R = Rz * Ry * Rx;
    K_cur = wc + (R * K_loc')';

    u_up = 0.5 * (K_cur(1,:) + K_cur(2,:));
    u_lo = 0.5 * (K_cur(3,:) + K_cur(4,:));

    st = finish_wheel_metrics(st, C_cur, K_cur, wc, R, u_up, u_lo, dz, settings, u, true);
end

function st = finish_wheel_metrics(st, C_cur, K_cur, wc, R, u_up, u_lo, dz, settings, u, valid_planes)
    n_vec = (R * [0; 1; 0])';
    n_vec = n_vec / max(norm(n_vec), 1e-12);

    camber = rad2deg(atan2(-n_vec(3), hypot(n_vec(1), n_vec(2))));
    toe    = rad2deg(atan2(n_vec(1), n_vec(2)));

    sa = u_up - u_lo;
    if abs(sa(3)) > 1e-9
        kpi    = rad2deg(atan2(-sa(2), sa(3)));
        caster = rad2deg(atan2(-sa(1), sa(3)));
        t_gnd = -u_lo(3) / sa(3);
        gnd_pt = u_lo + t_gnd * sa;
    else
        kpi = 0; caster = 0; gnd_pt = [wc(1), wc(2), 0];
    end

    cp = [wc(1), wc(2), 0];
    trail = gnd_pt(1) - cp(1);
    scrub = cp(2) - gnd_pt(2);

    if valid_planes && size(C_cur, 1) >= 4
        p_up_in = 0.5 * (C_cur(1,:) + C_cur(2,:));
        p_lo_in = 0.5 * (C_cur(3,:) + C_cur(4,:));
        ic_yz = line_intersect_2d(p_up_in(2:3), u_up(2:3), p_lo_in(2:3), u_lo(2:3));
        if all(isfinite(ic_yz)) && abs(ic_yz(1) - cp(2)) > 1e-3
            m = (ic_yz(2) - cp(3)) / (ic_yz(1) - cp(2));
            rc_pt = u.rc_2d(m, cp, -m, u.mirror_y(cp));
            rc_z = rc_pt(3);
        else
            rc_z = 0;
        end

        n1 = cross(C_cur(2,:) - C_cur(1,:), u_up - C_cur(1,:));
        if size(K_cur, 1) >= 4
            n1 = cross(C_cur(2,:) - K_cur(2,:), C_cur(1,:) - K_cur(1,:));
        end
        n2 = cross(C_cur(4,:) - C_cur(3,:), u_lo - C_cur(3,:));
        dir_ia = cross(n1, n2);
        if norm(dir_ia) > 1e-6 && abs(dir_ia(2)) > 1e-6
            M = [n1; n2; [0 1 0]];
            rhs = [dot(n1, C_cur(1,:)); dot(n2, C_cur(3,:)); cp(2)];
            if rcond(M) > 1e-10
                side_ic = (M \ rhs)';
                st.side_ic = side_ic;
                [st.anti_pitch, st.phi_pitch] = u.anti_pitch(side_ic, cp, dz, settings);
            end
        end
    else
        rc_z = 0;
    end

    st.ok     = true;
    st.camber = camber;
    st.toe    = toe;
    st.kpi    = kpi;
    st.caster = caster;
    st.trail  = trail;
    st.scrub  = scrub;
    st.rc_z   = rc_z;
    st.C_cur  = C_cur;
    st.K_cur  = K_cur;
    st.WC     = wc;
    st.CP     = cp;
    st.R      = R;
end

function pt = line_intersect_2d(A1, A2, B1, B2)
    d1 = A2 - A1; d2 = B2 - B1;
    M = [d1(:), -d2(:)];
    if abs(det(M)) < 1e-9
        pt = [NaN NaN];
        return;
    end
    t = M \ (B1(:) - A1(:));
    pt = A1 + t(1) * d1;
end
