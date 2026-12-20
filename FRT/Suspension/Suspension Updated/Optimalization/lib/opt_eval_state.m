function [st, q_sol] = opt_eval_state(model_type, C, K, WC_init, dz, dy, roll_deg, settings, opts_solve, pivot_z_in, q_guess)
%OPT_EVAL_STATE Egyetlen kinematikai allapot megoldasa (DAA vagy Multilink, bal oldal).
%   C: [5x3] vazpontok, K: [3x3] (DAA) vagy [5x3] (Multilink) upright pontok.
%   q_guess (opcionalis): elozo lepes megoldasa warm-starthoz (2-4x gyorsabb fsolve).

    if nargin < 11, q_guess = []; end
    q_sol = [];
    is_left = WC_init(2) >= 0;

    u = opt_math_utils();
    st = struct('ok', false, 'camber', 0, 'toe', 0, 'kpi', 0, 'caster', 0, ...
        'trail', 0, 'scrub', 0, 'rc_z', 0, 'anti_pitch', 0, 'phi_pitch', 0, ...
        'C_cur', C, 'K_cur', K, 'WC', WC_init, 'CP', [WC_init(1), WC_init(2), 0], ...
        'R', eye(3), 'ia_point', [0 0 0], 'ia_dir', [0 1 0], ...
        'front_ic', [NaN NaN NaN], 'side_ic', [NaN NaN NaN]);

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
        [st, q_sol] = solve_daa(C, K, WC_init, dz, dy, move_ch, settings, opts_solve, u, st, q_guess, is_left);
    else
        [st, q_sol] = solve_ml(C, K, WC_init, dz, dy, move_ch, settings, opts_solve, u, st, q_guess, is_left);
    end
end

function [st, q_sol] = solve_daa(C, K, WC_init, dz, dy, move_ch, settings, opts, u, st, q_guess, is_left)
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
    c7 = move_ch(p7 + [0, dy, 0]);

    z15_stat = p15(3);
    x7_stat  = c7(1);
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
        norm(cross(c2 - c1, u_up - c1)) > 1e-6, is_left);
end

function [st, q_sol] = solve_ml(C, K, WC_init, dz, dy, move_ch, settings, opts, u, st, q_guess, is_left)
    q_sol = [];
    pWC = WC_init(:)';
    L = vecnorm(C - K, 2, 2);
    K_loc = K - pWC;
    n_links = size(C, 1);

    C_cur = zeros(n_links, 3);
    for k = 1:n_links
        C_cur(k, :) = move_ch(C(k, :));
    end
    if n_links >= 5
        C_cur(5, :) = move_ch(C(5, :) + [0, dy, 0]);
    end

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

    st = finish_wheel_metrics(st, C_cur, K_cur, wc, R, u_up, u_lo, dz, settings, u, true, is_left);
end

function st = finish_wheel_metrics(st, C_cur, K_cur, wc, R, u_up, u_lo, dz, settings, u, valid_planes, is_left)
    if is_left
        n_vec = (R * [0; 1; 0])';
    else
        n_vec = (R * [0; -1; 0])';
    end
    n_vec = n_vec / max(norm(n_vec), 1e-12);

    camber = rad2deg(atan2(-n_vec(3), hypot(n_vec(1), n_vec(2))));
    if is_left
        toe = rad2deg(atan2(n_vec(1), n_vec(2)));
    else
        toe = rad2deg(atan2(n_vec(1), -n_vec(2)));
    end

    % Pontos erintkezesi pont (kt_contact_patch logika)
    v_rad = [0, 0, -1] - (-n_vec(3)) * n_vec;
    nr = norm(v_rad);
    if nr > 1e-8 && abs(v_rad(3)) > 1e-8
        v_rad = v_rad / nr;
        cp = wc + (-wc(3) / v_rad(3)) * v_rad;
    else
        cp = [wc(1), wc(2), 0];
    end

    is_ml = size(K_cur, 1) >= 5 && size(C_cur, 1) >= 5;
    if is_ml
        % 6x6 csavar-Jakobi a 5-linkes kormanymu tengelyehez (Link 5 = tie rod)
        J = zeros(6, 6);
        for ii = 1:5
            vec_link = K_cur(ii, :) - C_cur(ii, :);
            vec_r    = K_cur(ii, :) - wc;
            J(ii, 1:3) = vec_link;
            J(ii, 4:6) = cross(vec_r, vec_link);
        end
        J(6, :) = [0 0 1 0 0 0];
        V_in = zeros(6, 1);
        V_in(5) = (K_cur(5, 2) - C_cur(5, 2)) * 10;
        if rcond(J) > 1e-12
            tw = J \ V_in;
            v_WC = tw(1:3); omega = tw(4:6);
            om_n = norm(omega);
            if om_n > 1e-9
                U = omega / om_n;
                if U(3) < 0, U = -U; omega = -omega; v_WC = -v_WC; end
                kpi    = rad2deg(atan2(-U(2), U(3)));
                caster = rad2deg(atan2(-U(1), U(3)));
                P_isa  = wc' + cross(omega, v_WC) / (om_n^2);
                v_cp   = cross(omega, cp(:) - P_isa);
                od = omega(3);
                if abs(od) > 1e-8
                    scrub = -v_cp(1) / od;
                    if ~is_left, scrub = -scrub; end
                    trail = -v_cp(2) / od;
                else
                    scrub = 0; trail = 0;
                end
            else
                kpi = 0; caster = 0; trail = 0; scrub = 0;
            end
        else
            kpi = 0; caster = 0; trail = 0; scrub = 0;
        end
        if ~is_left, kpi = -kpi; end
    else
        sa = u_up - u_lo;
        if abs(sa(3)) > 1e-9
            kpi    = rad2deg(atan2(-sa(2), sa(3)));
            caster = rad2deg(atan2(-sa(1), sa(3)));
            t_gnd = -u_lo(3) / sa(3);
            gnd_pt = u_lo + t_gnd * sa;
        else
            kpi = 0; caster = 0; gnd_pt = cp;
        end
        trail = gnd_pt(1) - cp(1);
        scrub = cp(2) - gnd_pt(2);
        if ~is_left
            kpi   = -kpi;
            scrub = -scrub;
        end
    end

    % 5-rudas kenyszer-Jakobi alapu Front IC, Side IC es 3-sikos Roll Center (DAA es Multilink egyarant)
    rc_z = 0;
    if size(C_cur, 1) >= 5 && (is_ml || (valid_planes && size(K_cur, 1) >= 3))
        if is_ml
            K5 = K_cur(1:5, :);
        else
            K5 = [K_cur(1,:); K_cur(1,:); K_cur(2,:); K_cur(2,:); K_cur(3,:)];
        end
        J5 = zeros(5, 6);
        for ii = 1:5
            ui = K5(ii, :) - C_cur(ii, :);
            nui = norm(ui);
            if nui > 1e-12, ui = ui / nui; end
            J5(ii, 1:3) = cross(K5(ii, :) - wc, ui);
            J5(ii, 4:6) = ui;
        end
        [~, ~, V5] = svd(J5);
        xi = V5(:, 6);
        if xi(6) < 0, xi = -xi; end
        if abs(xi(6)) > 1e-12
            w_h    = xi(1:3)' / xi(6);
            v_wc_h = xi(4:6)' / xi(6);
        else
            w_h    = xi(1:3)';
            v_wc_h = xi(4:6)';
        end
        v_cp_h = v_wc_h + cross(w_h, cp - wc);

        % Csapszegtengely (kingpin) koruli bump-steer -> doles csatolas levalasztasa
        if is_ml
            [~, ~, V4] = svd(J5(1:4, :));
            N4 = V4(:, 5:6);
            kp = (N4(1:3, :) * [-N4(6, 2); N4(6, 1)])';
            if kp(3) < 0, kp = -kp; end
        else
            kp = u_up - u_lo;
        end
        nkp = norm(kp);
        if nkp > 1e-12
            kp = kp / nkp;
            b_nokp = -dot(w_h, kp) * dot(cross(kp, cp - wc), n_vec);
            N2 = v_cp_h + b_nokp * n_vec;
        else
            N2 = v_cp_h;
        end

        Af = [v_wc_h; N2; 1 0 0];
        if abs(det(Af)) > 1e-12
            fic = (Af \ [dot(v_wc_h, wc); dot(N2, cp); cp(1)])';
        elseif abs(w_h(1)) > 1e-10
            fic = [cp(1), wc(2) - v_wc_h(3)/w_h(1), wc(3) + v_wc_h(2)/w_h(1)];
        else
            fic = [cp(1), cp(2) + sign(v_wc_h(2))*1e6, cp(3) + 1e6];
        end

        As = [v_wc_h; N2; 0 1 0];
        if abs(det(As)) > 1e-12
            sic = (As \ [dot(v_wc_h, wc); dot(N2, cp); cp(2)])';
        elseif abs(w_h(2)) > 1e-10
            sic = [wc(1) + v_wc_h(3)/w_h(2), cp(2), wc(3) - v_wc_h(1)/w_h(2)];
        else
            sic = [cp(1) + sign(v_wc_h(1))*1e6, cp(2), cp(3) + 1e6];
        end

        st.front_ic = fic;
        st.side_ic  = sic;
        ia_d = fic - sic;
        if norm(ia_d) > 1e-10
            st.ia_dir = ia_d / norm(ia_d);
        elseif norm(w_h) > 1e-10
            st.ia_dir = w_h / norm(w_h);
        end
        st.ia_point = fic;

        rc_pt = u.rc_3d(cp, fic, sic, u.mirror_y(cp), u.mirror_y(fic), u.mirror_y(sic));
        rc_z = rc_pt(3);
        [st.anti_pitch, st.phi_pitch] = u.anti_pitch(sic, cp, dz, settings);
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
