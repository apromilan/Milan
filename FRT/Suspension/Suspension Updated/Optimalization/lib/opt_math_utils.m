function u = opt_math_utils()
%OPT_MATH_UTILS Kozos geometriai es kinematikai segedfuggvenyek.

    u.rodrigues       = @rodrigues;
    u.kabsch          = @kabsch_rot;
    u.mirror_y        = @mirror_y;
    u.circle_angle    = @solve_circle_angle;
    u.anti_pitch      = @calc_anti_pitch;
    u.rc_2d           = @calc_rc_2d;
    u.rc_3d           = @calc_rc_3d;
    u.seg_dist        = @segment_distance;
    u.seg_cyl_dist    = @segment_cylinder_distance;
    u.seg_rim_dist    = @segment_rim_distance;
    u.ackermann_pct   = @calc_ackermann_pct;
    u.should_stop     = @should_stop_opt;
end

function v_rot = rodrigues(v, axis, theta)
    k = axis(:)' / max(norm(axis), 1e-12);
    v = v(:)';
    v_rot = v * cos(theta) + cross(k, v) * sin(theta) + k * dot(k, v) * (1 - cos(theta));
end

function R = kabsch_rot(A_pts, B_pts)
    muA = mean(A_pts, 1);
    muB = mean(B_pts, 1);
    [U, ~, V] = svd((B_pts - muB)' * (A_pts - muA));
    R = U * V';
    if det(R) < 0
        U(:, 3) = -U(:, 3);
        R = U * V';
    end
end

function p = mirror_y(p)
    p(2) = -p(2);
end

function th = solve_circle_angle(P0, C, axis, Q, L_tgt, th0)
    a = axis(:)' / max(norm(axis), 1e-12);
    r = P0(:)' - C(:)';
    r_par = dot(r, a) * a;
    r_perp = r - r_par;
    v = cross(a, r_perp);
    d = Q(:)' - C(:)' - r_par;
    A = 2 * dot(d, r_perp);
    B = 2 * dot(d, v);
    K = dot(d, d) + dot(r_perp, r_perp) - L_tgt^2;
    R = hypot(A, B);
    if R < 1e-12
        th = th0;
        return;
    end
    ratio = K / R;
    if abs(ratio) > 1 + 1e-6
        th = NaN;
        return;
    end
    c = max(-1, min(1, ratio));
    phi = atan2(B, A);
    dc = acos(c);
    cands = [phi + dc, phi - dc];
    diffs = abs(atan2(sin(cands - th0), cos(cands - th0)));
    [~, idx] = min(diffs);
    th = atan2(sin(cands(idx)), cos(cands(idx)));
end

function [anti_pct, phi_deg] = calc_anti_pitch(side_ic, cp, heave, settings)
    dx = side_ic(1) - cp(1);
    dz = side_ic(3) - cp(3);
    if abs(dx) > 1.0 && norm(side_ic) < 1e5
        if strcmpi(settings.AntiPitchMode, 'squat')
            tan_phi = dz / dx;
        else
            tan_phi = dz / (-dx);
        end
        phi_deg = rad2deg(atan(tan_phi));
    else
        tan_phi = 0;
        phi_deg = 0;
    end
    h_cg = settings.CGHeight - heave;
    if h_cg > 1.0
        anti_pct = (settings.Wheelbase * tan_phi * (settings.AntiPitchPercent / 100) / h_cg) * 100;
    else
        anti_pct = 0;
    end
end

function RC = calc_rc_2d(mL, cpL, mR, cpR)
    denom = mL - mR;
    if abs(denom) > 1e-9
        y = (mL * cpL(2) - mR * cpR(2) - cpL(3) + cpR(3)) / denom;
        z = cpL(3) + mL * (y - cpL(2));
        RC = [0.5 * (cpL(1) + cpR(1)), y, z];
    else
        RC = [0.5 * (cpL(1) + cpR(1)), 0, 0];
    end
end

function RC = calc_rc_3d(cp_L, fic_L, sic_L, cp_R, fic_R, sic_R)
%CALC_RC_3D Kinematikus Roll Center 3D-ben (3-sikos modszer).
    CP_L = cp_L(:)'; CP_R = cp_R(:)';
    F_L  = fic_L(:)'; F_R = fic_R(:)';
    S_L  = sic_L(:)'; S_R = sic_R(:)';
    x_mid = 0.5 * (CP_L(1) + CP_R(1));
    if ~all(isfinite([CP_L F_L S_L CP_R F_R S_R]))
        RC = [x_mid, 0, 0.5 * (CP_L(3) + CP_R(3))];
        return;
    end
    N_L  = cross(F_L - CP_L, S_L - CP_L);
    N_R  = cross(F_R - CP_R, S_R - CP_R);
    N_CP = cross(CP_R - CP_L, [0 0 1]);
    if norm(N_L) < 1e-10 || norm(N_R) < 1e-10 || norm(N_CP) < 1e-10
        RC = [x_mid, 0, 0.5 * (CP_L(3) + CP_R(3))];
        return;
    end
    N_L  = N_L  / norm(N_L);
    N_R  = N_R  / norm(N_R);
    N_CP = N_CP / norm(N_CP);
    A = [N_L; N_R; N_CP];
    b = [dot(N_L, CP_L); dot(N_R, CP_R); dot(N_CP, CP_L)];
    if abs(det(A)) > 1e-10
        RC = (A \ b)';
    else
        M = [N_L(2) N_L(3); N_R(2) N_R(3)];
        if abs(det(M)) > 1e-12
            yz = M \ [N_L(2)*CP_L(2) + N_L(3)*CP_L(3); N_R(2)*CP_R(2) + N_R(3)*CP_R(3)];
            RC = [x_mid, yz(1), yz(2)];
        else
            RC = [x_mid, 0, 0.5 * (CP_L(3) + CP_R(3))];
        end
    end
end

function d = segment_distance(A1, A2, B1, B2)
    u = A2 - A1; v = B2 - B1; w = A1 - B1;
    a = dot(u, u); b = dot(u, v); c = dot(v, v);
    d0 = dot(u, w); e = dot(v, w);
    D = a * c - b * b;
    sc = 0; sN = 0; sD = D;
    tc = 0; tN = 0; tD = D;
    if D < 1e-12
        sN = 0; sD = 1; tN = e; tD = c;
    else
        sN = b * e - c * d0;
        tN = a * e - b * d0;
        if sN < 0
            sN = 0; tN = e; tD = c;
        elseif sN > sD
            sN = sD; tN = e + b; tD = c;
        end
    end
    if tN < 0
        tN = 0;
        if -d0 < 0, sN = 0;
        elseif -d0 > a, sN = sD;
        else, sN = -d0; sD = a; end
    elseif tN > tD
        tN = tD;
        if (-d0 + b) < 0, sN = 0;
        elseif (-d0 + b) > a, sN = sD;
        else, sN = -d0 + b; sD = a; end
    end
    if abs(sN) >= 1e-12, sc = sN / sD; end
    if abs(tN) >= 1e-12, tc = tN / tD; end
    dP = w + sc * u - tc * v;
    d = norm(dP);
end

function d = segment_cylinder_distance(P1, P2, C_mid, R_cyl, L_cyl)
    n_s = 15;
    t = linspace(0, 1, n_s)';
    pts = P1(:)' + t * (P2(:)' - P1(:)');
    y_half = L_cyl / 2;
    d_min = inf;
    for k = 1:n_s
        p = pts(k, :);
        r_xz = hypot(p(1) - C_mid(1), p(3) - C_mid(3));
        dy = abs(p(2) - C_mid(2));
        dr = max(0, r_xz - R_cyl);
        dz = max(0, dy - y_half);
        if dr > 0 && dz > 0
            dk = hypot(dr, dz);
        elseif dr > 0
            dk = dr;
        elseif dz > 0
            dk = dz;
        else
            dk = -min(R_cyl - r_xz, y_half - dy);
        end
        if dk < d_min, d_min = dk; end
    end
    d = d_min;
end

function d = segment_rim_distance(P1, P2, WC, R_in, R_out, W_rim, y_off)
    n_s = 15;
    t = linspace(0, 1, n_s)';
    pts = P1(:)' + t * (P2(:)' - P1(:)');
    y_c = WC(2) + y_off;
    y_half = W_rim / 2;
    d_min = inf;
    for k = 1:n_s
        p = pts(k, :);
        r_xz = hypot(p(1) - WC(1), p(3) - WC(3));
        dy = abs(p(2) - y_c);
        dr = 0;
        if r_xz < R_in, dr = R_in - r_xz;
        elseif r_xz > R_out, dr = r_xz - R_out; end
        dz = max(0, dy - y_half);
        if dr > 0 && dz > 0
            dk = hypot(dr, dz);
        elseif dr > 0
            dk = dr;
        elseif dz > 0
            dk = dz;
        else
            dk = -min([r_xz - R_in, R_out - r_xz, y_half - dy]);
        end
        if dk < d_min, d_min = dk; end
    end
    d = d_min;
end

function [ack_milliken, ack_optg] = calc_ackermann_pct(toeL_deg, toeR_deg, wheelbase, trackwidth, toeL0_deg, toeR0_deg)
%CALC_ACKERMANN_PCT Ackermann szazalek szamitasa ket definicioval:
%   ack_milliken : Elojeles (szokasos / Milliken): 100 * (d_in - d_out) / (d_ideal - d_out)
%                  0% = parhuzamos, 100% = idealis Ackermann, <0% = anti-Ackermann.
%   ack_optg     : OptimumKinematics (Help File 7.3.3.22, Fig. 61): 100 * (d_in / d_ideal)
%                  ahol d_ideal = atan(wheelbase / (wheelbase / tan(d_out) - trackwidth)).
    if nargin < 5 || isempty(toeL0_deg), toeL0_deg = 0; end
    if nargin < 6 || isempty(toeR0_deg), toeR0_deg = 0; end

    % Relativ kerek-elkormanyzasi szogek (+toe a bal kereken = jobb kanyar -> jobb a belso)
    steerL =  (toeL_deg - toeL0_deg);
    steerR = -(toeR_deg - toeR0_deg);
    delta_avg = 0.5 * (steerL + steerR);

    if delta_avg >= 0
        din  = abs(steerR);
        dout = abs(steerL);
    else
        din  = abs(steerL);
        dout = abs(steerR);
    end

    if dout <= 1e-6
        ack_milliken = 100;
        ack_optg = 100;
        return;
    end
    denom_turn = wheelbase / tand(dout) - trackwidth;
    if denom_turn <= 1e-6
        ack_milliken = 100;
        ack_optg = 100;
        return;
    end
    ideal_in = atand(wheelbase / denom_turn);
    denom = ideal_in - dout;
    if abs(denom) > 1e-6
        ack_milliken = ((din - dout) / denom) * 100;
    else
        ack_milliken = 100;
    end
    if abs(ideal_in) > 1e-6
        ack_optg = (din / ideal_in) * 100;
    else
        ack_optg = 100;
    end
end

function stop = should_stop_opt(~, ~, ~)
    stop = false;
    if exist('stop_opt.txt', 'file') == 2
        stop = true;
        return;
    end
    fig = getappdata(0, 'OPT_STOP_FLAG');
    if ~isempty(fig) && islogical(fig) && fig
        stop = true;
    end
end
