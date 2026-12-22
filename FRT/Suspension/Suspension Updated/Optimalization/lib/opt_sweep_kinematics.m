function res = opt_sweep_kinematics(model_type, C, K, WC_init, rk_pts, arb_pts, settings, dz_vec, dy_vec, droll_vec)
%OPT_SWEEP_KINEMATICS Teljes Heave / Steer / Roll sweep + opcionalis Rocker & ARB.

    if nargin < 8 || isempty(dz_vec),    dz_vec    = -30:2:30; end
    if nargin < 9 || isempty(dy_vec),    dy_vec    = -30:2:30; end
    if nargin < 10 || isempty(droll_vec), droll_vec = -2:0.2:2; end

    u = opt_math_utils();
    opts = optimoptions('fsolve', 'Display', 'off', 'MaxIterations', 300, ...
        'FunctionTolerance', 1e-12, 'StepTolerance', 1e-12, 'Algorithm', 'levenberg-marquardt');

    nW = numel(dz_vec);
    nS = numel(dy_vec);
    nR = numel(droll_vec);
    zw = find(abs(dz_vec) == min(abs(dz_vec)), 1);
    zs = find(abs(dy_vec) == min(abs(dy_vec)), 1);
    zr = find(abs(droll_vec) == min(abs(droll_vec)), 1);

    res = struct();
    res.model_type = model_type;
    res.dz = dz_vec; res.dy = dy_vec; res.droll = droll_vec;
    res.zero_wheel = zw; res.zero_steer = zs; res.zero_roll = zr;

    % Heave tombok
    res.Camber = nan(1, nW); res.Toe = nan(1, nW); res.RC_Z = nan(1, nW);
    res.AntiPitch = nan(1, nW); res.PhiPitch = nan(1, nW);
    res.MR = nan(1, nW); res.WheelRate = nan(1, nW); res.RideFreq = nan(1, nW);
    res.DamperLen = nan(1, nW); res.RockerAngle = nan(1, nW);
    res.ARB_MR = nan(1, nW); res.ARB_Angle = nan(1, nW); res.ARB_Twist = nan(1, nW);

    % Steer tombok
    res.Camber_Steer = nan(1, nS); res.Toe_Steer = nan(1, nS);
    res.KPI = nan(1, nS); res.Caster = nan(1, nS);
    res.MechTrail = nan(1, nS); res.Scrub = nan(1, nS);
    res.Ackermann = nan(1, nS); res.Ackermann_OptG = nan(1, nS);

    % Roll tombok
    res.Camber_Roll = nan(1, nR); res.Toe_Roll = nan(1, nR);

    % 3D tengely allapotok tarolasa (Bal + Jobb oldal: Heave, Steer, Roll)
    res.states_heave   = cell(1, nW);
    res.states_heave_R = cell(1, nW);
    res.states_steer   = cell(1, nS);
    res.states_steer_R = cell(1, nS);
    res.states_roll_L  = cell(1, nR);
    res.states_roll_R  = cell(1, nR);
    res.rocker_heave   = cell(1, nW);
    res.rocker_heave_R = cell(1, nW);
    res.rocker_roll_L  = cell(1, nR);
    res.rocker_roll_R  = cell(1, nR);
    res.arb_heave      = cell(1, nW);
    res.arb_roll       = cell(1, nR);
    res.RC_heave       = zeros(nW, 3);
    res.RC_roll        = zeros(nR, 3);

    C_R = C; C_R(:,2) = -C(:,2);
    K_R = K; K_R(:,2) = -K(:,2);
    WC_R = WC_init; WC_R(2) = -WC_init(2);

    has_rk  = ~isempty(rk_pts);
    has_arb = has_rk && ~isempty(arb_pts);
    if has_rk
        L_push = norm(rk_pts.PushrodRocker - rk_pts.PushrodUpright);
        % Pushrod upright helyi koordinataban (WC-hez vagy elso upright ponthoz)
        s0 = opt_eval_state(model_type, C, K, WC_init, 0, 0, 0, settings, opts, 0);
        push_loc = (s0.R' * (rk_pts.PushrodUpright(:) - s0.WC(:)))';
        rk_axis_dir = rk_pts.RockerCenter - rk_pts.RockerAxis;
    end
    if has_arb
        arb_L_drop = norm(arb_pts.ARBDroplinkRocker - arb_pts.ARBDroplinkBlade);
        arb_ax = u.mirror_y(arb_pts.ARBBladeTorsionBar) - arb_pts.ARBBladeTorsionBar;
        arb_ax = arb_ax / max(norm(arb_ax), 1e-12);
        dl_loc = rk_pts.RockerCenter; % referencia
    end

    % --- HEAVE SWEEP (warm-start zw-bol kifele) ---
    [st0_L, q0_L] = opt_eval_state(model_type, C,   K,   WC_init, 0, 0, 0, settings, opts, 0);
    [st0_R, q0_R] = opt_eval_state(model_type, C_R, K_R, WC_R,    0, 0, 0, settings, opts, 0);
    toeL0 = 0; if st0_L.ok, toeL0 = st0_L.toe; end
    toeR0 = 0; if st0_R.ok, toeR0 = st0_R.toe; end
    h_orders = {zw:nW, zw-1:-1:1};
    for br = 1:2
        q_cur = q0_L;
        for k = h_orders{br}
            dz = dz_vec(k);
            [st, q_next] = opt_eval_state(model_type, C, K, WC_init, dz, 0, 0, settings, opts, 0, q_cur);
            if st.ok, q_cur = q_next; end
            res.states_heave{k} = st;
            if st.ok
                stR_h = st;
                stR_h.C_cur(:,2) = -st.C_cur(:,2);
                stR_h.K_cur(:,2) = -st.K_cur(:,2);
                stR_h.WC(2)      = -st.WC(2);
                stR_h.CP(2)      = -st.CP(2);
                stR_h.R          = diag([1 -1 1]) * st.R * diag([1 -1 1]);
                res.states_heave_R{k} = stR_h;
                res.RC_heave(k, :) = [st.CP(1), 0, st.rc_z];
            end
            if ~st.ok, continue; end
            res.Camber(k)    = st.camber;
            res.Toe(k)       = st.toe;
            res.RC_Z(k)      = st.rc_z;
            res.AntiPitch(k) = st.anti_pitch;
            res.PhiPitch(k)  = st.phi_pitch;

            if has_rk
                pm_set = ''; if isfield(settings, 'PushrodMount'), pm_set = settings.PushrodMount; end
                P10 = opt_pushrod_point(model_type, s0, st, rk_pts.PushrodUpright, pm_set);
                A   = rk_pts.RockerAxis     - [0 0 dz];
                Rc  = rk_pts.RockerCenter   - [0 0 dz];
                P90 = rk_pts.PushrodRocker  - [0 0 dz];
                P130= rk_pts.DamperRocker   - [0 0 dz];
                P14 = rk_pts.DamperChassis  - [0 0 dz];
                th  = u.circle_angle(P90, Rc, rk_axis_dir, P10, L_push, 0);
                P9  = Rc + u.rodrigues(P90  - Rc, rk_axis_dir, th);
                P13 = Rc + u.rodrigues(P130 - Rc, rk_axis_dir, th);
                res.DamperLen(k)   = norm(P13 - P14);
                res.RockerAngle(k) = rad2deg(th);
                rk_L = struct('A', A, 'C', Rc, 'P9', P9, 'P10', P10, 'P13', P13, 'P14', P14);
                res.rocker_heave{k} = rk_L;
                res.rocker_heave_R{k} = struct('A', u.mirror_y(A), 'C', u.mirror_y(Rc), ...
                    'P9', u.mirror_y(P9), 'P10', u.mirror_y(P10), 'P13', u.mirror_y(P13), 'P14', u.mirror_y(P14));

                if has_arb
                    D0  = arb_pts.ARBDroplinkRocker - [0 0 dz];
                    DL  = Rc + u.rodrigues(D0 - Rc, rk_axis_dir, th);
                    TL  = arb_pts.ARBBladeTorsionBar - [0 0 dz];
                    TR  = u.mirror_y(arb_pts.ARBBladeTorsionBar) - [0 0 dz];
                    BL0 = arb_pts.ARBDroplinkBlade - [0 0 dz];
                    pL  = u.circle_angle(BL0, TL, arb_ax, DL, arb_L_drop, 0);
                    BL  = TL + u.rodrigues(BL0 - TL, arb_ax, pL);
                    BR  = u.mirror_y(BL);
                    res.ARB_Angle(k) = rad2deg(pL);
                    res.ARB_Twist(k) = 0;
                    res.arb_heave{k} = struct('DL', DL, 'BL', BL, 'TL', TL, 'DR', u.mirror_y(DL), 'BR', BR, 'TR', TR);
                end
            end
        end
    end

    % Motion Ratio szamitasa kozponti differenciaval
    if has_rk && nW >= 2
        for k = 1:nW
            m = max(1, k - 1); p = min(nW, k + 1);
            dL = res.DamperLen(p) - res.DamperLen(m);
            if isfinite(dL) && abs(dL) > 1e-9
                mr_val = -(dz_vec(p) - dz_vec(m)) / dL;
                res.MR(k) = mr_val;
                k_w = (settings.SpringRate / (mr_val^2)) / 1000; % N/mm
                k_eff = (k_w * (settings.TireRate / 1000)) / (k_w + (settings.TireRate / 1000));
                res.WheelRate(k) = k_w;
                res.RideFreq(k)  = (1 / (2 * pi)) * sqrt((k_eff * 1000) / (settings.SprungMass / 4));
            end
        end
    end
    if has_arb && nW >= 2
        for k = 1:nW
            m = max(1, k - 1); p = min(nW, k + 1);
            dAng = deg2rad(res.ARB_Angle(p) - res.ARB_Angle(m));
            if isfinite(dAng) && abs(dAng) > 1e-9
                % Droplink tangencialis ivhossz a torzios tengelyre meroleges erokarral
                b_vec0 = arb_pts.ARBDroplinkBlade - arb_pts.ARBBladeTorsionBar;
                r_blade = norm(b_vec0 - dot(b_vec0, arb_ax) * arb_ax);
                d_dl = abs(dAng) * r_blade;
                res.ARB_MR(k) = abs(dz_vec(p) - dz_vec(m)) / max(d_dl, 1e-9);
            end
        end
    end

    % --- STEER SWEEP (warm-start zs-bol kifele) ---
    s_orders = {zs:nS, zs-1:-1:1};
    for br = 1:2
        qL = q0_L; qR = q0_R;
        for k = s_orders{br}
            dy = dy_vec(k);
            [stL, qL_n] = opt_eval_state(model_type, C, K, WC_init, 0, dy, 0, settings, opts, 0, qL);
            if stL.ok, qL = qL_n; end
            res.states_steer{k} = stL;
            if ~stL.ok, continue; end
            res.Camber_Steer(k) = stL.camber;
            res.Toe_Steer(k)    = stL.toe;
            res.KPI(k)          = stL.kpi;
            res.Caster(k)       = stL.caster;
            res.MechTrail(k)    = stL.trail;
            res.Scrub(k)        = stL.scrub;

            [stR, qR_n] = opt_eval_state(model_type, C_R, K_R, WC_R, 0, dy, 0, settings, opts, 0, qR);
            if stR.ok, qR = qR_n; end
            res.states_steer_R{k} = stR;
            if abs(dy) > 1e-4 && stR.ok
                [res.Ackermann(k), res.Ackermann_OptG(k)] = u.ackermann_pct(stL.toe, stR.toe, settings.Wheelbase, settings.Trackwidth, toeL0, toeR0);
            elseif abs(dy) <= 1e-4
                res.Ackermann(k) = 100;
                res.Ackermann_OptG(k) = 100;
            end
        end
    end

    % --- ROLL SWEEP (Bal + Jobb oldal, warm-start zr-bol kifele) ---
    rc_static_z = res.RC_Z(zw);
    if ~isfinite(rc_static_z), rc_static_z = 50; end
    r_orders = {zr:nR, zr-1:-1:1};
    for br = 1:2
        qL = q0_L; qR = q0_R;
        for k = r_orders{br}
            dr = droll_vec(k);
            [stL_r, qL_n] = opt_eval_state(model_type, C,   K,   WC_init, 0, 0, dr, settings, opts, rc_static_z, qL);
            [stR_r, qR_n] = opt_eval_state(model_type, C_R, K_R, WC_R,    0, 0, dr, settings, opts, rc_static_z, qR);
            if stL_r.ok, qL = qL_n; end
            if stR_r.ok, qR = qR_n; end
            res.states_roll_L{k} = stL_r;
            res.states_roll_R{k} = stR_r;
            if stL_r.ok
                res.Camber_Roll(k) = stL_r.camber;
                res.Toe_Roll(k)    = stL_r.toe;
                if stR_r.ok && all(isfinite([stL_r.front_ic stL_r.side_ic stR_r.front_ic stR_r.side_ic]))
                    res.RC_roll(k, :) = u.rc_3d(stL_r.CP, stL_r.front_ic, stL_r.side_ic, ...
                                                stR_r.CP, stR_r.front_ic, stR_r.side_ic);
                elseif stR_r.ok && isfinite(stL_r.rc_z) && isfinite(stR_r.rc_z)
                    res.RC_roll(k, :) = [0.5 * (stL_r.CP(1) + stR_r.CP(1)), 0, 0.5 * (stL_r.rc_z + stR_r.rc_z)];
                else
                    res.RC_roll(k, :) = [stL_r.CP(1), 0, stL_r.rc_z];
                end
            end
            if has_rk && stL_r.ok && stR_r.ok
                rr = deg2rad(dr);
                Rroll = [1 0 0; 0 cos(rr) -sin(rr); 0 sin(rr) cos(rr)];
                piv = [0; 0; rc_static_z];
                tf_r = @(p) (Rroll * (p(:) - piv) + piv)';

                pm_set = ''; if isfield(settings, 'PushrodMount'), pm_set = settings.PushrodMount; end
                P10L = opt_pushrod_point(model_type, s0, stL_r, rk_pts.PushrodUpright, pm_set);
                AL = tf_r(rk_pts.RockerAxis); RcL = tf_r(rk_pts.RockerCenter);
                P90L = tf_r(rk_pts.PushrodRocker); P130L = tf_r(rk_pts.DamperRocker); P14L = tf_r(rk_pts.DamperChassis);
                axL = RcL - AL;
                thL = u.circle_angle(P90L, RcL, axL, P10L, L_push, 0);
                P9L = RcL + u.rodrigues(P90L - RcL, axL, thL);
                P13L = RcL + u.rodrigues(P130L - RcL, axL, thL);
                res.rocker_roll_L{k} = struct('A', AL, 'C', RcL, 'P9', P9L, 'P10', P10L, 'P13', P13L, 'P14', P14L);

                s0R = s0; s0R.C_cur(:,2) = -s0.C_cur(:,2); s0R.K_cur(:,2) = -s0.K_cur(:,2);
                s0R.WC(2) = -s0.WC(2); s0R.R = diag([1 -1 1]) * s0.R * diag([1 -1 1]);
                P10R = opt_pushrod_point(model_type, s0R, stR_r, u.mirror_y(rk_pts.PushrodUpright), pm_set);
                AR = tf_r(u.mirror_y(rk_pts.RockerAxis)); RcR = tf_r(u.mirror_y(rk_pts.RockerCenter));
                P90R = tf_r(u.mirror_y(rk_pts.PushrodRocker)); P130R = tf_r(u.mirror_y(rk_pts.DamperRocker)); P14R = tf_r(u.mirror_y(rk_pts.DamperChassis));
                axR = RcR - AR;
                thR = u.circle_angle(P90R, RcR, axR, P10R, L_push, 0);
                P9R = RcR + u.rodrigues(P90R - RcR, axR, thR);
                P13R = RcR + u.rodrigues(P130R - RcR, axR, thR);
                res.rocker_roll_R{k} = struct('A', AR, 'C', RcR, 'P9', P9R, 'P10', P10R, 'P13', P13R, 'P14', P14R);

                if has_arb
                    D0L = tf_r(arb_pts.ARBDroplinkRocker);
                    D0R = tf_r(u.mirror_y(arb_pts.ARBDroplinkRocker));
                    DL  = RcL + u.rodrigues(D0L - RcL, axL, thL);
                    DR  = RcR + u.rodrigues(D0R - RcR, axR, thR);
                    TL  = tf_r(arb_pts.ARBBladeTorsionBar);
                    TR  = tf_r(u.mirror_y(arb_pts.ARBBladeTorsionBar));
                    BL0 = tf_r(arb_pts.ARBDroplinkBlade);
                    BR0 = tf_r(u.mirror_y(arb_pts.ARBDroplinkBlade));
                    ax_arb = (Rroll * arb_ax(:))';
                    pL = u.circle_angle(BL0, TL, ax_arb, DL, arb_L_drop, 0);
                    pR = u.circle_angle(BR0, TR, ax_arb, DR, arb_L_drop, 0);
                    BL = TL + u.rodrigues(BL0 - TL, ax_arb, pL);
                    BR = TR + u.rodrigues(BR0 - TR, ax_arb, pR);
                    res.arb_roll{k} = struct('DL', DL, 'BL', BL, 'TL', TL, 'DR', DR, 'BR', BR, 'TR', TR);
                end
            end
        end
    end
end
