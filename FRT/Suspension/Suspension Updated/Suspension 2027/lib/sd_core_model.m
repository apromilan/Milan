function core = sd_core_model()
%SD_CORE_MODEL Egyseges fizikai motor a Suspension 2027 App szamara.
%   A SpringDamper_Calc.m es SpringDamper_Optimalization.m kozos fizikai
%   egyenletei (roll egyensuly, MN, MD, TLTD, jacking, aero, damper xi/A_RMS,
%   roll dinamika / szlalom faziskeses, strukturalis atadas).

    core.ternary                = @ternary;
    core.mrv                    = @mrv;
    core.polyv                  = @polyv;
    core.mr_text                = @mr_text;
    core.curve_fit              = @curve_fit;
    core.mr_curve_text          = @mr_curve_text;
    core.rc_geometry            = @rc_geometry;
    core.range_c                = @range_c;
    core.upper_c                = @upper_c;
    core.lower_c                = @lower_c;
    core.roll_state             = @roll_state;
    core.model_mech             = @model_mech;
    core.aero_defl              = @aero_defl;
    core.roll_dynamics          = @roll_dynamics;
    core.axle_force             = @axle_force;
    core.arms_vec               = @arms_vec;
    core.damper_select          = @damper_select;
    core.evaluate               = @evaluate;
    core.solution_extras        = @solution_extras;
    core.handover_table         = @handover_table;
    core.write_handover_txt     = @write_handover_txt;
    core.analyze_axle_travel    = @analyze_axle_travel;
    core.calculate_ARMS_optimum = @calculate_ARMS_optimum;
    core.get_ARMS_for_xi        = @get_ARMS_for_xi;
    core.build_arms_lut         = @build_arms_lut;
end

function s = ternary(cond, a, b)
    if cond, s = a; else, s = b; end
end

function v = mrv(f, x_m)
    if isa(f, 'function_handle')
        v = max(f(x_m), 0.05);
    else
        xm = 1000 * x_m;
        v = max(f(1) + f(2) * xm + f(3) * xm.^2, 0.05);
    end
end

function v = polyv(c, x_mm)
    v = c(1) + c(2) * x_mm + c(3) * x_mm.^2;
end

function s = mr_text(c, name, active)
    if ~active
        s = '- (nincs stabilizátor ezen a tengelyen)';
    elseif abs(c(3)) < 1e-12
        s = sprintf('%s(x) = %.4f %+.5f*x', name, c(1), c(2));
    else
        s = sprintf('%s(x) = %.4f %+.5f*x %+.3e*x^2', name, c(1), c(2), c(3));
    end
end

function [c, errmax] = curve_fit(f, O)
    x  = linspace(-O.TRAVEL_REB_MM, O.TRAVEL_BUMP_MM, 61);
    y  = mrv(f, x / 1000);
    co = polyfit(x(:), y(:), 2);
    c  = [co(3) co(2) co(1)];
    errmax = max(abs(polyval(co, x(:)) - y(:)));
end

function s = mr_curve_text(f, name, active, O)
    if ~active
        s = '- (nincs stabilizátor ezen a tengelyen)';
        return;
    end
    if isa(f, 'function_handle')
        [c, e] = curve_fit(f, O);
        s = [mr_text(c, name, true) sprintf(' [max eltérés %.4f]', e)];
    else
        s = mr_text(f, name, true);
    end
end

function G = rc_geometry(hF, hR, P)
    G.h_RA_at_CG   = hR + (hF - hR) * (P.b / P.L);
    G.theta_RA_rad = atan((hF - hR) / P.L);
    G.dFz_geom_F   = (P.m_SM * P.a_lat * P.distrF * hF) / P.T_F;
    G.dFz_geom_R   = (P.m_SM * P.a_lat * (1 - P.distrF) * hR) / P.T_R;
end

function c = range_c(v, rg)
    w = max(rg(2) - rg(1), 1e-3);
    c = [(rg(1) - v) / w; (v - rg(2)) / w];
end

function c = upper_c(v, vmax)
    if ~isempty(vmax) && isfinite(vmax) && vmax > 0, c = (v - vmax) / vmax; else, c = -1; end
end

function c = lower_c(v, vmin)
    if ~isempty(vmin) && isfinite(vmin) && vmin > 0, c = (vmin - v) / vmin; else, c = -1; end
end

function [r, Q] = roll_state(phF, S0)
    xaF = 0; xaR = 0;
    if isfield(S0, 'xaF'), xaF = S0.xaF; end
    if isfield(S0, 'xaR'), xaR = S0.xaR; end

    xF  = (S0.T_F / 2) * sin(phF);
    KwF = 0.5 * S0.kF * (1 / mrv(S0.fSpF, xaF + xF)^2 + 1 / mrv(S0.fSpF, xaF - xF)^2);
    % ARB ket oldala sorba van kotve: d_s_rel = s(xa+x) - s(xa-x), szimmetrikus bal+jobb atlag
    invMR_arbF = 0.5 * (1 / mrv(S0.fAbF, xaF + xF) + 1 / mrv(S0.fAbF, xaF - xF));
    KrF_susp = KwF * (S0.T_F^2 / 2) + S0.KarbF * S0.arbF * invMR_arbF^2;
    if isfield(S0, 'K_Tire') && S0.K_Tire > 0
        KrtF = 0.5 * S0.K_Tire * S0.T_F^2;
        KrF  = (KrF_susp * KrtF) / (KrF_susp + KrtF);
    else
        KrtF = inf;
        KrF  = KrF_susp;
    end
    MFr = KrF * phF;
    Tch = S0.M_roll_F_in - MFr;
    phR = phF - Tch / S0.Kch;
    xR  = (S0.T_R / 2) * sin(phR);
    KwR = 0.5 * S0.kR * (1 / mrv(S0.fSpR, xaR + xR)^2 + 1 / mrv(S0.fSpR, xaR - xR)^2);
    invMR_arbR = 0.5 * (1 / mrv(S0.fAbR, xaR + xR) + 1 / mrv(S0.fAbR, xaR - xR));
    KrR_susp = KwR * (S0.T_R^2 / 2) + S0.KarbR * S0.arbR * invMR_arbR^2;
    if isfield(S0, 'K_Tire') && S0.K_Tire > 0
        KrtR = 0.5 * S0.K_Tire * S0.T_R^2;
        KrR  = (KrR_susp * KrtR) / (KrR_susp + KrtR);
    else
        KrtR = inf;
        KrR  = KrR_susp;
    end
    MRr = KrR * phR;
    r = MFr + MRr - S0.M_roll;
    if nargout > 1
        Q.KrF = KrF; Q.KrR = KrR; Q.phR = phR; Q.KwF = KwF; Q.KwR = KwR;
        Q.KrF_susp = KrF_susp; Q.KrR_susp = KrR_susp; Q.KrtF = KrtF; Q.KrtR = KrtR;
    end
end

function M = model_mech(S, P)
    vt = P.valtoszam;
    hRC_F = S.hRC_F; hRC_R = S.hRC_R;

    KwF0 = S.kF * vt / mrv(S.fSpF, 0)^2;
    KwR0 = S.kR * vt / mrv(S.fSpR, 0)^2;
    KhF0 = 2 * KwF0 + S.KhvF / mrv(S.fAbF, 0)^2;
    KhR0 = 2 * KwR0 + S.KhvR / mrv(S.fAbR, 0)^2;
    KrideF_ax = KhF0 * (2 * P.K_Tire) / (KhF0 + 2 * P.K_Tire);
    KrideR_ax = KhR0 * (2 * P.K_Tire) / (KhR0 + 2 * P.K_Tire);
    Kride_tot = KrideF_ax + KrideR_ax;

    Fy_SM = P.m_SM * P.a_lat;
    if P.DYN_HEIGHT
        xaF = aero_defl(S.kF, S.fSpF, S.fAbF, S.KhvF, P.F_down_cor_F, vt);
        xaR = aero_defl(S.kR, S.fSpR, S.fAbR, S.KhvR, P.F_down_cor_R, vt);
        xtF = P.F_down_cor_F / (2 * P.K_Tire);
        xtR = P.F_down_cor_R / (2 * P.K_Tire);
    else
        xaF = 0; xaR = 0; xtF = 0; xtR = 0;
    end

    dh_jack_F = 0; dh_jack_R = 0;
    for it = 1:6
        hRCd_F = hRC_F + P.k_RC_F * P.DYN_HEIGHT * (dh_jack_F - xaF) - P.DYN_HEIGHT * xtF;
        hRCd_R = hRC_R + P.k_RC_R * P.DYN_HEIGHT * (dh_jack_R - xaR) - P.DYN_HEIGHT * xtR;
        F_jack_F = Fy_SM * P.distrF       * (hRCd_F / (P.T_F / 2));
        F_jack_R = Fy_SM * (1 - P.distrF) * (hRCd_R / (P.T_R / 2));
        dh_jack_F = F_jack_F / KhF0;
        dh_jack_R = F_jack_R / KhR0;
    end
    hRCd_F = hRC_F + P.k_RC_F * P.DYN_HEIGHT * (dh_jack_F - xaF) - P.DYN_HEIGHT * xtF;
    hRCd_R = hRC_R + P.k_RC_R * P.DYN_HEIGHT * (dh_jack_R - xaR) - P.DYN_HEIGHT * xtR;
    F_jack_F = Fy_SM * P.distrF       * (hRCd_F / (P.T_F / 2));
    F_jack_R = Fy_SM * (1 - P.distrF) * (hRCd_R / (P.T_R / 2));
    dh_jack_F = F_jack_F / KhF0;
    dh_jack_R = F_jack_R / KhR0;
    dh_jack   = P.distrF * dh_jack_F + (1 - P.distrF) * dh_jack_R;
    dz_CG     = dh_jack - (P.distrF * (xaF + xtF) + (1 - P.distrF) * (xaR + xtR));

    hSM  = P.h_CG_SM + dz_CG;
    htot = P.h_CG_total + dz_CG;
    G = rc_geometry(hRCd_F, hRCd_R, P);
    dz_dyn     = hSM - G.h_RA_at_CG;
    d_perp_SM  = dz_dyn * cos(G.theta_RA_rad);
    theta_x_RC = P.theta_x_CG + P.m_SM * d_perp_SM^2;

    S0.M_roll      = P.m_SM * P.a_lat * dz_dyn;
    S0.M_roll_F_in = P.m_SM * P.distrF * P.a_lat * (hSM - hRCd_F);
    S0.M_roll_R_in = P.m_SM * (1 - P.distrF) * P.a_lat * (hSM - hRCd_R);
    S0.kF = S.kF * vt; S0.kR = S.kR * vt;
    S0.fSpF = S.fSpF; S0.fSpR = S.fSpR; S0.fAbF = S.fAbF; S0.fAbR = S.fAbR;
    S0.KarbF = S.KarbF; S0.KarbR = S.KarbR;
    S0.xaF = xaF; S0.xaR = xaR;
    S0.T_F = P.T_F; S0.T_R = P.T_R; S0.Kch = P.K_chassis; S0.K_Tire = P.K_Tire;
    if P.ARB_ROLL_T2_4, S0.arbF = P.T_F^2 / 4; S0.arbR = P.T_R^2 / 4; else, S0.arbF = 1; S0.arbR = 1; end

    phHi = 0.10;
    r0 = roll_state(0, S0);
    [r1, Sh] = roll_state(phHi, S0);
    if r0 >= 0
        phF = 0;
    elseif r1 <= 0
        phF = phHi + (-r1) / (Sh.KrF + Sh.KrR);
    else
        phF = fzero(@(ph) roll_state(ph, S0), [0 phHi], P.fzopt);
    end
    [~, Sq] = roll_state(phF, S0);

    KrF = Sq.KrF; KrR = Sq.KrR;
    M.phi_eq_rad = phF;
    M.phiF_deg = rad2deg(phF);
    M.phiR_deg = rad2deg(Sq.phR);
    M.MN = 100 * KrF / (KrF + KrR);
    Tch_lin = (S0.M_roll_F_in / KrF - S0.M_roll_R_in / KrR) / (1 / P.K_chassis + 1 / KrF + 1 / KrR);
    M.MD = (S0.M_roll_F_in - Tch_lin) / S0.M_roll * 100;
    % Rugalmas terhelesatadas: a rugozott tomeg (m_SM) billento nyomateka = m_SM * a_lat * dz_dyn
    % (dz_dyn = hSM - h_RA_at_CG; a nem rugozott tomeg kulon szerepel P.dFz_NSM_F/R-ben!)
    dFz_el_F = (P.m_SM * P.a_lat * dz_dyn / P.T_F) * (M.MD / 100);
    dFz_el_R = (P.m_SM * P.a_lat * dz_dyn / P.T_R) * ((100 - M.MD) / 100);
    tF = G.dFz_geom_F + dFz_el_F + P.dFz_NSM_F;
    tR = G.dFz_geom_R + dFz_el_R + P.dFz_NSM_R;
    M.TLTD      = 100 * tF / (tF + tR);
    M.GEO_SHARE = 100 * (G.dFz_geom_F + G.dFz_geom_R + P.dFz_NSM_F + P.dFz_NSM_R) / (tF + tR);
    M.f_roll    = sqrt((KrF + KrR) / theta_x_RC) / (2 * pi);
    M.K_roll    = KrF + KrR;
    M.theta_x_RC = theta_x_RC;
    M.roll_grad = M.phiF_deg / P.a_lat_g;

    % Valos Ride Frekvencia (a gumiabroncs soros merevsegevel: KrideF_ax, KrideR_ax!)
    M.fF = sqrt(KrideF_ax / (2 * P.m1_F)) / (2 * pi);
    M.fR = sqrt(KrideR_ax / (2 * P.m1_R)) / (2 * pi);
    M.fF_wheel = sqrt(KhF0 / (2 * P.m1_F)) / (2 * pi);
    M.fR_wheel = sqrt(KhR0 / (2 * P.m1_R)) / (2 * pi);
    M.KwF0 = KwF0; M.KwR0 = KwR0;
    M.dh_jack = dh_jack;
    M.dh_jack_F = dh_jack_F; M.dh_jack_R = dh_jack_R;
    M.F_jack_F = F_jack_F; M.F_jack_R = F_jack_R;
    M.hRC_F = hRC_F; M.hRC_R = hRC_R;
    M.hRC_F_dyn = hRCd_F; M.hRC_R_dyn = hRCd_R;
    M.dz_CG = dz_CG;
    M.xaero_cor_F = xaF + xtF; M.xaero_cor_R = xaR + xtR;
    M.xt_cor_F = xtF; M.xt_cor_R = xtR;
    M.KrF_susp = Sq.KrF_susp; M.KrR_susp = Sq.KrR_susp;
    M.KrtF = Sq.KrtF; M.KrtR = Sq.KrtR;
    M.G = G; M.dz_dyn = dz_dyn; M.d_perp_dyn = d_perp_SM; M.hSM = hSM;
    M.Kride_tot = Kride_tot; M.KrideF_ax = KrideF_ax; M.KrideR_ax = KrideR_ax; M.S0 = S0;
end

function xa = aero_defl(kk, cW, cA, Khv, F, vt)
    if F <= 0, xa = 0; return; end
    x  = linspace(0, 0.060, 121);
    Kh = 2 * (kk * vt) ./ mrv(cW, x).^2 + Khv ./ mrv(cA, x).^2;
    xa = interp1(cumtrapz(x, Kh), x, F, 'pchip', 'extrap');
end

function Rd = roll_dynamics(M, cwF, cwR, P, O)
    C_roll = cwF * P.T_F^2 / 2 + cwR * P.T_R^2 / 2;
    Rd.zeta = C_roll / (2 * sqrt(M.K_roll * M.theta_x_RC));
    r  = O.F_SLALOM_HZ / M.f_roll;
    Hroll = (1 + 2i * Rd.zeta * r) / (1 - r^2 + 2i * Rd.zeta * r);
    gs = M.GEO_SHARE / 100;
    H  = gs + (1 - gs) * Hroll;
    Rd.lag_deg = -angle(H) * 180 / pi;
    Rd.amp = abs(H);
end

function Fax = axle_force(kk, fW, fA, Khv, xlim_m, vt)
    x  = linspace(0, xlim_m, 41);
    Kh = 2 * (kk * vt) ./ mrv(fW, x).^2 + Khv ./ mrv(fA, x).^2;
    Fax = trapz(x, Kh);
end

function v = arms_vec(xi, K, m1, m2, Kt, f)
    w  = 2 * pi * f(:).';
    c  = xi(:) * 2 * sqrt(K * m1);
    cw = 1i * (c * w);
    A11 = K - m1 * w.^2 + cw;
    A22 = K + Kt - m2 * w.^2 + cw;
    A12 = -(K + cw);
    Z2  = A11 * Kt ./ (A11 .* A22 - A12.^2);
    A_f = abs(Kt * (Z2 - 1));
    v = sqrt(trapz(f(:).', A_f.^2, 2) / (f(end) - f(1)));
end

function lut = build_arms_lut(m1, m2, Kt, f_vec, K_min, K_max)
%BUILD_ARMS_LUT 2D kubikus interpolator az A_RMS(log(K_wheel), xi) gyors es sima kiertekelesehez.
    logK_grid = linspace(log(max(K_min, 2000)), log(max(K_max, 250000)), 36);
    K_grid    = exp(logK_grid);
    xi_grid   = linspace(0.05, 2.50, 48);
    A_mat     = zeros(numel(K_grid), numel(xi_grid));
    A_min_v   = zeros(numel(K_grid), 1);
    xi_opt_grid = linspace(0.10, 1.50, 40);
    for ik = 1:numel(K_grid)
        A_mat(ik, :) = arms_vec(xi_grid, K_grid(ik), m1, m2, Kt, f_vec).';
        A_min_v(ik)  = min(arms_vec(xi_opt_grid, K_grid(ik), m1, m2, Kt, f_vec));
    end
    lut.A_interp    = griddedInterpolant({logK_grid, xi_grid}, A_mat, 'cubic', 'linear');
    lut.Amin_interp = griddedInterpolant(logK_grid, A_min_v, 'pchip', 'linear');
    lut.logK_bnd    = [logK_grid(1), logK_grid(end)];
    lut.xi_bnd      = [xi_grid(1), xi_grid(end)];
end

function D = damper_select(fW, fA, kk, Khv, m1, m2, xiT, P, O, click_in, axle_lut)
    vt = P.valtoszam;
    MR0 = mrv(fW, 0);
    K0  = kk * vt / MR0^2 + Khv / (2 * mrv(fA, 0)^2);
    xi0 = P.C ./ (MR0^2 * 2 * sqrt(K0 * m1));

    use_lut = (nargin >= 11) && ~isempty(axle_lut);
    pos = O.ARMS_POS_MM(:).' / 1000;
    pen = zeros(4, 6, numel(pos));
    abs_A = zeros(4, 6, numel(pos));
    for ip = 1:numel(pos)
        x   = pos(ip);
        MRx = mrv(fW, x);
        Kx  = kk * vt / MRx^2 + Khv / (2 * mrv(fA, x)^2);
        xi_mat = P.C ./ (MRx^2 * 2 * sqrt(Kx * m1));
        if use_lut
            lKc = min(max(log(max(Kx, 1)), axle_lut.logK_bnd(1)), axle_lut.logK_bnd(2));
            xic = min(max(xi_mat, axle_lut.xi_bnd(1)), axle_lut.xi_bnd(2));
            A_cl = axle_lut.A_interp(repmat(lKc, 4, 6), xic);
            A_mn = max(axle_lut.Amin_interp(lKc), 1e-6);
            pen(:, :, ip) = max(0, A_cl ./ A_mn - 1);
            abs_A(:, :, ip) = A_cl;
        else
            vals = arms_vec([xi_mat(:); O.XI_GRID(:)], Kx, m1, m2, P.K_Tire, O.F_VEC);
            A_cl = reshape(vals(1:24), 4, 6);
            pen(:, :, ip) = A_cl ./ min(vals) - 1;
            abs_A(:, :, ip) = A_cl;
        end
    end
    armsFrac = mean(pen, 3);
    armsAbsM = mean(abs_A, 3);
    xiErrM   = (xi0 ./ xiT(:) - 1).^2;
    Jc = O.W_XI * xiErrM + O.W_ARMS * armsFrac;
    [Jmin_hard, click_best] = min(Jc, [], 2);

    use_softmin = isfield(O, 'USE_SOFTMIN') && O.USE_SOFTMIN && (nargin < 10 || isempty(click_in));
    if use_softmin
        beta = 25;
        % Numerikusan stabil log-sum-exp softmin (C^inf sima gradiens SQP-nek!)
        w_sm = exp(-beta * (Jc - Jmin_hard));
        w_sm = w_sm ./ sum(w_sm, 2);
        Jmin = Jmin_hard - (1 / beta) * log(sum(exp(-beta * (Jc - Jmin_hard)), 2));
        click = click_best;
        D.arms_abs = mean(sum(w_sm .* armsAbsM, 2));
        D.xi_err   = mean(sum(w_sm .* xiErrM, 2));
    else
        Jmin = Jmin_hard;
        if nargin < 10 || isempty(click_in)
            click = click_best;
        else
            click = click_in(:);
        end
        idx_tmp = sub2ind([4 6], (1:4).', click);
        D.arms_abs = mean(armsAbsM(idx_tmp));
        D.xi_err   = mean(xiErrM(idx_tmp));
    end
    idx = sub2ind([4 6], (1:4).', click);

    if use_softmin
        D.J = mean(Jmin);
    else
        D.J = mean(Jc(idx));
    end
    D.click = click(:).';
    D.xi = xi0(idx).';
    D.arms_pen = 100 * armsFrac(idx).';
    D.arms_pen_mean = mean(D.arms_pen);
    D.click_best = click_best(:).';
    D.J_best = mean(Jmin_hard);
end

function E = evaluate(S, P, O, is_optim)
    if nargin < 4, is_optim = false; end
    vt = P.valtoszam;
    actF = S.modeF > 0; actR = S.modeR > 0;
    M = model_mech(S, P);

    c_phi  = range_c(M.phiF_deg, O.PHI_RANGE_DEG);
    c_tltd = range_c(M.TLTD,     O.TLTD_RANGE);
    c_mn   = range_c(M.MN,       O.MN_RANGE);

    xlF = P.h_static_F_mm - O.H_MIN_MM;
    xlR = P.h_static_R_mm - O.H_MIN_MM;
    if O.AERO_WITHIN_TRAVEL
        xlF = min(xlF, O.TRAVEL_BUMP_MM); xlR = min(xlR, O.TRAVEL_BUMP_MM);
    end
    FaxF = axle_force(S.kF, S.fSpF, S.fAbF, S.KhvF, xlF / 1000, vt);
    FaxR = axle_force(S.kR, S.fSpR, S.fAbR, S.KhvR, xlR / 1000, vt);
    c_aero = [(P.F_down_ax_F - FaxF) / P.F_down_ax_F; (P.F_down_ax_R - FaxR) / P.F_down_ax_R];

    xg = linspace(-O.TRAVEL_REB_MM, O.TRAVEL_BUMP_MM, 51);
    mFg = mrv(S.fSpF, xg / 1000);
    mRg = mrv(S.fSpR, xg / 1000);
    aFg = mrv(S.fAbF, xg / 1000);
    aRg = mrv(S.fAbR, xg / 1000);
    act = [true; true; actF; actR];
    c_mrmin = (O.MR_MIN - [min(mFg); min(mRg); min(aFg); min(aRg)]) / O.MR_MIN;
    c_mrmax = ([max(mFg); max(mRg); max(aFg); max(aRg)] - O.MR_MAX) / O.MR_MAX;
    c_mrmin(~act) = -1; c_mrmax(~act) = -1;
    % MR = dx_kerek / dx_damper => damper loket = integral(1 / MR(x) dx)
    S_F = trapz(xg, 1 ./ mFg); S_R = trapz(xg, 1 ./ mRg);
    c_str = [(S_F - O.DAMPER_STROKE_MM) / O.DAMPER_STROKE_MM; (S_R - O.DAMPER_STROKE_MM) / O.DAMPER_STROKE_MM];

    fT = O.F_RIDE_TARGET;
    J_ride = O.W_F * (((M.fF - fT(1)) / fT(1))^2 + ((M.fR - fT(2)) / fT(2))^2);
    lutF = []; lutR = [];
    if isfield(P, 'arms_lut') && ~isempty(P.arms_lut)
        lutF = P.arms_lut.F; lutR = P.arms_lut.R;
    end
    if isfield(S, 'clickF') && ~isempty(S.clickF) && ~is_optim
        DF = damper_select(S.fSpF, S.fAbF, S.kF, S.KhvF, P.m1_F, P.m2_F, O.XI_TARGET(:, 1), P, O, S.clickF, lutF);
        DR = damper_select(S.fSpR, S.fAbR, S.kR, S.KhvR, P.m1_R, P.m2_R, O.XI_TARGET(:, 2), P, O, S.clickR, lutR);
    else
        DF = damper_select(S.fSpF, S.fAbF, S.kF, S.KhvF, P.m1_F, P.m2_F, O.XI_TARGET(:, 1), P, O, [], lutF);
        DR = damper_select(S.fSpR, S.fAbR, S.kR, S.KhvR, P.m1_R, P.m2_R, O.XI_TARGET(:, 2), P, O, [], lutR);
    end

    MR0F = mrv(S.fSpF, 0); MR0R = mrv(S.fSpR, 0);
    K0F = S.kF * vt / MR0F^2 + S.KhvF / (2 * mrv(S.fAbF, 0)^2);
    K0R = S.kR * vt / MR0R^2 + S.KhvR / (2 * mrv(S.fAbR, 0)^2);
    cwF_t = mean(O.XI_TARGET(1:2, 1)) * 2 * sqrt(K0F * P.m1_F);
    cwR_t = mean(O.XI_TARGET(1:2, 2)) * 2 * sqrt(K0R * P.m1_R);
    cwF_a = (P.C(1, DF.click(1)) + P.C(2, DF.click(2))) / 2 / MR0F^2;
    cwR_a = (P.C(1, DR.click(1)) + P.C(2, DR.click(2))) / 2 / MR0R^2;
    Rdt = roll_dynamics(M, cwF_t, cwR_t, P, O);
    Rda = roll_dynamics(M, cwF_a, cwR_a, P, O);

    J_jack  = O.W_JACK  * (1000 * M.dh_jack / O.JACK_REF_MM)^2;
    J_react = O.W_REACT * (Rdt.lag_deg / O.LAG_REF_DEG)^2;
    J_geo   = 0; J_tltd = 0; J_froll = 0;
    if isfield(O, 'W_GEO') && O.W_GEO > 0
        J_geo = O.W_GEO * (max(0, O.GEO_TARGET - M.GEO_SHARE) / O.GEO_REF)^2;
    end
    if isfield(O, 'W_TLTD') && O.W_TLTD > 0
        J_tltd = O.W_TLTD * ((M.TLTD - O.TLTD_TARGET) / O.TLTD_REF)^2;
    end
    if isfield(O, 'W_FROLL') && O.W_FROLL > 0
        J_froll = O.W_FROLL * (max(0, O.F_ROLL_REF - M.f_roll) / O.F_ROLL_REF)^2;
    end

    % --- 3-pilleres normalizalt motorsport mutatok (Aero Platform, Abszolut A_RMS Grip, Tranziens) ---
    dh_aero_F_mm = 1000 * (aero_defl(S.kF, S.fSpF, S.fAbF, S.KhvF, P.F_down_ax_F, vt) + P.F_down_ax_F / (2 * P.K_Tire));
    dh_aero_R_mm = 1000 * (aero_defl(S.kR, S.fSpR, S.fAbR, S.KhvR, P.F_down_ax_R, vt) + P.F_down_ax_R / (2 * P.K_Tire));
    dh_aero_avg  = 0.5 * (dh_aero_F_mm + dh_aero_R_mm);
    rake_chg_mm  = abs(dh_aero_F_mm - dh_aero_R_mm);
    arms_abs_avg = 0.5 * (DF.arms_abs + DR.arms_abs);
    flat_ratio   = M.fR / max(M.fF, 0.1);

    a_ref = 12;   if isfield(O, 'AERO_DROP_REF_MM'), a_ref = O.AERO_DROP_REF_MM; end
    r_ref = 4;    if isfield(O, 'RAKE_REF_MM'),      r_ref = O.RAKE_REF_MM; end
    p_ref = 0.8;  if isfield(O, 'PHI_REF_DEG'),      p_ref = O.PHI_REF_DEG; end
    g_ref = 40000; if isfield(O, 'ARMS_REF'),        g_ref = O.ARMS_REF; end

    J_aero_p  = 0.30 * (dh_aero_avg / a_ref)^2 + 0.25 * (rake_chg_mm / r_ref)^2 + ...
                0.30 * (M.phiF_deg / p_ref)^2  + 0.15 * (1000 * M.dh_jack / O.JACK_REF_MM)^2;
    J_grip_p  = 0.70 * (arms_abs_avg / g_ref)^2 + 0.30 * (0.5 * (DF.xi_err + DR.xi_err));
    J_trans_p = 0.45 * (Rdt.lag_deg / O.LAG_REF_DEG)^2 + ...
                0.30 * (max(0, O.GEO_TARGET - M.GEO_SHARE) / O.GEO_REF)^2 + ...
                0.25 * ((Rda.zeta - 0.70) / 0.25)^2;

    use_3p = is_optim && isfield(O, 'OBJ_MODE') && strcmpi(strtrim(O.OBJ_MODE), 'Pro3Pillar');
    c_flat = [];
    if is_optim
        c_frF = range_c(M.fF, O.F_RIDE_RANGE_F);
        c_frR = range_c(M.fR, O.F_RIDE_RANGE_R);
        if use_3p
            w_a = O.W_AERO_PLAT; w_g = O.W_GRIP_ARMS; w_t = O.W_TRANS_RESP;
            ws = max(w_a + w_g + w_t, 1e-6);
            J = (w_a * J_aero_p + w_g * J_grip_p + w_t * J_trans_p) / ws;
            if isfield(O, 'FLAT_RIDE_RANGE') && numel(O.FLAT_RIDE_RANGE) == 2
                c_flat = range_c(flat_ratio, O.FLAT_RIDE_RANGE);
            end
        else
            J = J_ride + DF.J + DR.J + J_jack + J_react + J_geo + J_tltd + J_froll;
        end
    else
        J = J_ride + DF.J + DR.J + J_jack + J_react;
        c_frF = []; c_frR = [];
    end
    J_best_clicks = J_ride + DF.J_best + DR.J_best + J_jack + J_react;

    c_rg   = upper_c(M.roll_grad,      O.ROLL_GRAD_MAX_DEG_G);
    c_geo  = lower_c(M.GEO_SHARE,      O.GEO_SHARE_MIN);
    c_jack = upper_c(1000 * M.dh_jack, O.JACK_MAX_MM);
    c_lag  = upper_c(Rdt.lag_deg,      O.LAG_MAX_DEG);

    c = [c_phi; c_tltd; c_mn; c_frF; c_frR; c_flat; c_aero; c_mrmin; c_mrmax; c_str; c_rg; c_geo; c_jack; c_lag];
    if is_optim
        cnames = {'dőlés < min', 'dőlés > max', 'TLTD < min', 'TLTD > max', 'MN < min', 'MN > max', ...
            'f_ride F < min', 'f_ride F > max', 'f_ride R < min', 'f_ride R > max'};
        if ~isempty(c_flat)
            cnames = [cnames, {'Flat-Ride < min', 'Flat-Ride > max'}];
        end
        cnames = [cnames, {'aero (F)', 'aero (R)', ...
            'MR < min (SpF)', 'MR < min (SpR)', 'MR < min (AbF)', 'MR < min (AbR)', ...
            'MR > max (SpF)', 'MR > max (SpR)', 'MR > max (AbF)', 'MR > max (AbR)', ...
            'löket (F)', 'löket (R)', 'dőlésgrad', 'geo átadás', 'jacking', 'fáziskésés'}];
    else
        cnames = {'egyensúlyi dőlés < min', 'egyensúlyi dőlés > max', 'TLTD < min', 'TLTD > max', 'MN < min', 'MN > max', ...
            'aero hasmagasság (első)', 'aero hasmagasság (hátsó)', ...
            'MR < min (első rugó)', 'MR < min (hátsó rugó)', 'MR < min (első stab.)', 'MR < min (hátsó stab.)', ...
            'MR > max (első rugó)', 'MR > max (hátsó rugó)', 'MR > max (első stab.)', 'MR > max (hátsó stab.)', ...
            'damper löket (első)', 'damper löket (hátsó)', 'dőlésgradiens', 'geometriai átadás', 'jacking', 'fáziskésés'};
    end

    if ~isfinite(J) || any(~isfinite(c))
        J = 1e3; c = 1e3 * ones(numel(c), 1);
    end
    E.J = J; E.c = c; E.cnames = cnames; E.maxviol = max(c);
    E.M = M; E.DF = DF; E.DR = DR; E.S_F = S_F; E.S_R = S_R;
    E.Rd = Rda; E.Rdt = Rdt; E.J_jack = J_jack; E.J_react = J_react;
    E.J_best_clicks = J_best_clicks;
    E.J_aero = J_aero_p; E.J_grip = J_grip_p; E.J_trans = J_trans_p;
    E.ARMS_abs_mean = arms_abs_avg;
    E.dh_aero_avg_mm = dh_aero_avg;
    E.rake_change_mm = rake_chg_mm;
    E.flat_ride_ratio = flat_ratio;
end

function X = solution_extras(S, P, O)
    vt = P.valtoszam;
    xgrid = linspace(0, 0.060, 601);
    KhF = 2 * (S.kF * vt) ./ mrv(S.fSpF, xgrid).^2 + S.KhvF ./ mrv(S.fAbF, xgrid).^2;
    KhR = 2 * (S.kR * vt) ./ mrv(S.fSpR, xgrid).^2 + S.KhvR ./ mrv(S.fAbR, xgrid).^2;
    xaF = interp1(cumtrapz(xgrid, KhF), xgrid, P.F_down_ax_F, 'pchip', 'extrap');
    xaR = interp1(cumtrapz(xgrid, KhR), xgrid, P.F_down_ax_R, 'pchip', 'extrap');
    xtF = P.F_down_ax_F / (2 * P.K_Tire);
    xtR = P.F_down_ax_R / (2 * P.K_Tire);
    X.xaero_F = 1000 * (xaF + xtF); X.xaero_R = 1000 * (xaR + xtR);
    X.h_min_F = P.h_static_F_mm - X.xaero_F;
    X.h_min_R = P.h_static_R_mm - X.xaero_R;

    xn = linspace(-O.TRAVEL_REB_MM, 0, 26); xp = linspace(0, O.TRAVEL_BUMP_MM, 26);
    SrebF = trapz(xn, 1 ./ mrv(S.fSpF, xn / 1000)); SbumpF = trapz(xp, 1 ./ mrv(S.fSpF, xp / 1000));
    SrebR = trapz(xn, 1 ./ mrv(S.fSpR, xn / 1000)); SbumpR = trapz(xp, 1 ./ mrv(S.fSpR, xp / 1000));
    X.S_F = SrebF + SbumpF; X.S_R = SrebR + SbumpR;
    X.L_stat_F = O.DAMPER_LMAX_MM - SrebF;
    X.L_stat_R = O.DAMPER_LMAX_MM - SrebR;

    Sb = S; Sb.hRC_F = P.h_RC_F; Sb.hRC_R = P.h_RC_R;
    Mb = model_mech(Sb, P);
    X.dh_jack_base_mm = 1000 * Mb.dh_jack;
    X.RA_incl_deg = rad2deg(atan((S.hRC_F - S.hRC_R) / P.L));
end

function [hdr, rows] = handover_table(k, S, P, O)
    vt = P.valtoszam;
    hdr = {'Rang', 'Tengely', 'Stabilizátor típus', ...
        'MR_stab(x)', 'MR_stab (x=0)', 'MR_stab min', 'MR_stab max', ...
        'CÉL K_droplink [N/mm]', 'Droplinkenkénti [N/mm]', '1 droplink (másik fix) [N/mm]', ...
        'Stab roll [Nm/deg]', 'Rugó roll [Nm/deg]', 'Össz roll [Nm/deg]', ...
        'Stab heave [N/mm]', 'Rugó heave [N/mm]', 'Megjegyzés'};
    typ = {'nincs', 'roll (ARB)', 'heave (Z-bar)'};
    rows = cell(2, numel(hdr));
    xg = linspace(-O.TRAVEL_REB_MM, O.TRAVEL_BUMP_MM, 51);
    for ax = 1:2
        if ax == 1
            name = 'Első';  mode = S.modeF; fw = S.fSpF; fa = S.fAbF; Karb = S.KarbF; Khv = S.KhvF; kk = S.kF; T = P.T_F;
        else
            name = 'Hátsó'; mode = S.modeR; fw = S.fSpR; fa = S.fAbR; Karb = S.KarbR; Khv = S.KhvR; kk = S.kR; T = P.T_R;
        end
        MR0 = mrv(fw, 0);
        Kw0 = kk * vt / MR0^2;
        Kspring_roll = Kw0 * T^2 / 2;
        if P.ARB_ROLL_T2_4, arbT = T^2 / 4; else, arbT = 1; end

        mrTxt = '-'; mr0 = '-'; mrmin = '-'; mrmax = '-';
        Kdl = '-'; Kper = '-'; Kone = '-';
        rollStab = 0; heaveStab = 0;
        note = 'nincs stabilizátor ezen a tengelyen';
        if mode > 0
            MRa0 = mrv(fa, 0);
            mA = mrv(fa, xg / 1000);
            mrTxt = mr_curve_text(fa, 'MR_stab', true, O);
            mr0 = MRa0; mrmin = min(mA); mrmax = max(mA);
            if mode == 1
                K = Karb;
                rollStab = K * arbT / MRa0^2;
                Kdl = K / 1000;
                if P.ARB_ROLL_T2_4
                    Kper = K / 2 / 1000; Kone = K / 4 / 1000;
                    note = 'ANSYS (blade-veg tangencialis!): antiszim. (+F/-F): K/2, 1 oldal fix: K/4. Ha CAD MR valtozik: K_uj = K*(MR_uj/MR)^2.';
                else
                    Kper = 'n/a'; Kone = 'n/a';
                    note = 'ARB_ROLL_T2_4 = false.';
                end
            else
                K = Khv;
                heaveStab = K / MRa0^2;
                Kdl = K / 1000; Kper = K / 2 / 1000; Kone = K / 4 / 1000;
                note = 'Heave (Z-bar) ANSYS (blade-veg tangencialis!): +F/+F szimmetrikus: K/2, 1 oldal fix: K/4.';
            end
        end
        rollTot = Kspring_roll + rollStab;
        rows(ax, :) = {k, name, typ{mode + 1}, mrTxt, mr0, mrmin, mrmax, Kdl, Kper, Kone, ...
            rollStab * pi / 180, Kspring_roll * pi / 180, rollTot * pi / 180, heaveStab / 1000, 2 * Kw0 / 1000, note};
    end
end

function write_handover_txt(file, k, S, E, ~, P, O, stamp)
    [hdr, rows] = handover_table(k, S, P, O);
    fid = fopen(file, 'w', 'n', 'UTF-8');
    if fid < 0, return; end
    fprintf(fid, 'STRUKTURÁLIS ÁTADÁSI ADATLAP - %d. rang (futás: %s)\n', k, stamp);
    fprintf(fid, '%s\n', repmat('=', 1, 72));
    fprintf(fid, 'Roll center (statikus): első = %.1f mm, hátsó = %.1f mm\n', 1000 * S.hRC_F, 1000 * S.hRC_R);
    fprintf(fid, 'Főrugók: első %g lbs/in, hátsó %g lbs/in\n', S.kF, S.kR);
    fprintf(fid, 'Dőlésgradiens: %.3f deg/g | jacking: %.2f mm | geo átadás: %.1f %%\n\n', ...
        E.M.roll_grad, 1000 * E.M.dh_jack, E.M.GEO_SHARE);
    for ax = 1:size(rows, 1)
        fprintf(fid, '--- %s tengely ---\n', rows{ax, 2});
        for c = 3:numel(hdr)
            v = rows{ax, c};
            if ischar(v)
                fprintf(fid, '  %s: %s\n', hdr{c}, v);
            else
                fprintf(fid, '  %s: %.4g\n', hdr{c}, v);
            end
        end
        fprintf(fid, '\n');
    end
    fclose(fid);
end

function R = analyze_axle_travel(m1, m2, MR_D_func, Kwh_func, C_mat, xi_target, K_Tire, f_vec, x_m)
    nx = numel(x_m);
    R.MR         = zeros(1, nx);
    R.K_wheel    = zeros(1, nx);
    R.f_ride     = zeros(1, nx);
    R.c_crit     = zeros(1, nx);
    R.xi_opt     = zeros(1, nx);
    R.ARMS_opt   = zeros(1, nx);
    R.c_opt      = zeros(1, nx);
    R.xi_actual  = zeros(4, 6, nx);
    R.ARMS       = zeros(4, 6, nx);
    R.ARMS_pen   = zeros(4, 6, nx);
    R.best_tgt   = zeros(4, nx);
    R.best_arms  = zeros(4, nx);

    xi_grid = linspace(0.1, 1.5, 60);
    for ix = 1:nx
        x   = x_m(ix);
        MR  = mrv(MR_D_func, x);
        Kwh = Kwh_func(x);
        cc  = 2 * sqrt(Kwh * m1);

        Kride = (Kwh * K_Tire) / (Kwh + K_Tire);
        R.MR(ix)      = MR;
        R.K_wheel(ix) = Kwh;
        R.f_ride(ix)  = (1 / (2 * pi)) * sqrt(Kride / m1);
        R.c_crit(ix)  = cc;

        xi_mat = C_mat ./ (MR^2 * cc);
        R.xi_actual(:, :, ix) = xi_mat;

        vals = arms_vec([xi_mat(:); xi_grid(:)], Kwh, m1, m2, K_Tire, f_vec);
        A_cl = reshape(vals(1:24), 4, 6);
        A_gr = vals(25:end);
        [A_min, min_idx] = min(A_gr);
        R.ARMS_opt(ix) = A_min;
        if min_idx > 1 && min_idx < numel(xi_grid)
            p_fit = polyfit(xi_grid(min_idx-1:min_idx+1), A_gr(min_idx-1:min_idx+1)', 2);
            if p_fit(1) > 0, R.xi_opt(ix) = -p_fit(2) / (2 * p_fit(1)); else, R.xi_opt(ix) = xi_grid(min_idx); end
        else
            R.xi_opt(ix) = xi_grid(min_idx);
        end
        R.c_opt(ix)   = R.xi_opt(ix) * cc * MR^2;
        R.ARMS(:, :, ix) = A_cl;
        R.ARMS_pen(:, :, ix) = (A_cl / A_min - 1) * 100;

        for row = 1:4
            [~, R.best_tgt(row, ix)]  = min(abs(xi_mat(row, :) - xi_target(row)));
            [~, R.best_arms(row, ix)] = min(A_cl(row, :));
        end
    end
end

function xi_at_min = calculate_ARMS_optimum(K_wheel_s, m1, m2, K_Tire, f)
    xi_grid = linspace(0.1, 1.5, 80);
    A_RMS_vec = arms_vec(xi_grid, K_wheel_s, m1, m2, K_Tire, f);
    [~, min_idx] = min(A_RMS_vec);
    if min_idx > 1 && min_idx < numel(xi_grid)
        p = polyfit(xi_grid(min_idx-1:min_idx+1), A_RMS_vec(min_idx-1:min_idx+1)', 2);
        if p(1) > 0, xi_at_min = -p(2) / (2 * p(1)); else, xi_at_min = xi_grid(min_idx); end
    else
        xi_at_min = xi_grid(min_idx);
    end
end

function Arms = get_ARMS_for_xi(xi, K_wheel_s, m1, m2, K_Tire, f)
    Arms = arms_vec(xi, K_wheel_s, m1, m2, K_Tire, f);
end
