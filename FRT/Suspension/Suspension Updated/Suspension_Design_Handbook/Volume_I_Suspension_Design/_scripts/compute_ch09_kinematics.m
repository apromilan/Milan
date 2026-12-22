% COMPUTE_CH09_KINEMATICS  Run KinematicTools on real DAA_Front_Points.xlsx & Multilink_Front_Points.xlsx
%   Saves exact numerical tables to Suspension_Design_Handbook/_research/ch09_kinematics_numbers.txt

function compute_ch09_kinematics()
    root = pwd;
    kt_dir = fullfile(root, 'KinematicTools');
    addpath(kt_dir, fullfile(kt_dir, 'lib'));

    out_txt = fullfile(root, 'Suspension_Design_Handbook', '_research', 'ch09_kinematics_numbers.txt');
    fid = fopen(out_txt, 'w', 'n', 'UTF-8');

    % Common settings matching Axle_DAA_Front / Axle_Multilink_Front
    base_settings = struct( ...
        'AxlePosition',     'Front', ...
        'WheelTravel',      '-30:10:30', ...
        'Steering',         '-25:5:25', ...
        'Roll',             '-3:1:3', ...
        'WheelRadius',      203.2, ...
        'RimDiameter',      254, ...
        'TireWidth',        190, ...
        'TireAlpha',        0.35, ...
        'RimAlpha',         0.85, ...
        'MotorAlpha',       1.0, ...
        'Wheelbase',        1540, ...
        'CGHeight',         273, ...
        'StaticRideHeight', 30, ...
        'AntiPitchMode',    'dive', ...
        'AntiPitchPercent', 50, ...
        'PushrodForce',     1000, ...
        'ARBType',          'U');

    % --- 1. DAA Front ---
    fprintf('Solving DAA Front...\n');
    st_daa = base_settings;
    st_daa.SuspensionType = 'DAA';
    st_daa.PushrodMount   = 'upper';
    f_daa = struct('points', 'DAA_Front_Points.xlsx', 'arb', 'DAA_Front_ARB.xlsx', 'rocker', 'DAA_Front_Rocker.xlsx');
    cfg_daa = kt_load_split_config('DAA_Front', 'Axle', 'DAA', 'Front', f_daa, st_daa);
    res_daa = kt_daa_axle(cfg_daa);

    % --- 2. Multilink Front ---
    fprintf('Solving Multilink Front...\n');
    st_ml = base_settings;
    st_ml.SuspensionType = 'MULTILINK';
    st_ml.PushrodMount   = 'upright';
    f_ml = struct('points', 'Multilink_Front_Points.xlsx', 'arb', 'Multilink_Front_ARB.xlsx', 'rocker', 'Multilink_Front_Rocker.xlsx');
    cfg_ml = kt_load_split_config('Multilink_Front', 'Axle', 'MULTILINK', 'Front', f_ml, st_ml);
    res_ml = kt_ml_axle(cfg_ml);

    % --- Write full report ---
    write_report(fid, 'DAA FRONT (DAA_Front_Points.xlsx)', res_daa, 'DAA', cfg_daa);
    write_report(fid, 'MULTILINK FRONT (Multilink_Front_Points.xlsx)', res_ml, 'MULTILINK', cfg_ml);

    fclose(fid);
    fprintf('Saved Ch09 kinematic numbers to: %s\n', out_txt);
end

function write_report(fid, title_str, res, susp_type, cfg)
    fprintf(fid, '\n=======================================================================\n');
    fprintf(fid, ' %s\n', title_str);
    fprintf(fid, '=======================================================================\n');

    % 1. Hardpoints table
    fprintf(fid, '\n--- 1. STATIKUS HARDPOINTOK (Bal oldal, mm) ---\n');
    fprintf(fid, '%-4s %-32s %10s %10s %10s\n', 'Idx', 'Point Name', 'X [mm]', 'Y [mm]', 'Z [mm]');
    Tpts = cfg.points;
    for i = 1:height(Tpts)
        fprintf(fid, '%-4d %-32s %10.3f %10.3f %10.3f\n', i, char(Tpts.Name(i)), Tpts.X(i), Tpts.Y(i), Tpts.Z(i));
    end

    zw = res.zero_wheel; zs = res.zero_steer; zr = res.zero_roll;
    L = res.L; R = res.R;
    wt = res.wheel_travel_range;
    sr = res.steering_range;
    rr = res.roll_range;

    % Link lengths
    P0 = L.positions(:, :, zw, zs, zr);
    fprintf(fid, '\n--- 2. RUDHOSSZAK (Statikus, mm) ---\n');
    if strcmpi(susp_type, 'DAA')
        pairs = [1 3; 2 3; 4 6; 5 6; 7 8; 9 10];
        pnames = {'UF_arm (1-3)', 'UR_arm (2-3)', 'LF_arm (4-6)', 'LR_arm (5-6)', 'TieRod (7-8)', 'Pushrod (9-10)'};
    else
        pairs = [1 2; 3 4; 5 6; 7 8; 9 10; 13 14];
        pnames = {'Link1_UF (1-2)', 'Link2_UR (3-4)', 'Link3_LF (5-6)', 'Link4_LR (7-8)', 'Link5_TieRod (9-10)', 'Pushrod (13-14)'};
    end
    for k = 1:size(pairs, 1)
        if pairs(k, 2) <= size(P0, 1)
            dL = norm(P0(pairs(k, 1), :) - P0(pairs(k, 2), :));
            fprintf(fid, '  %-22s: %8.3f mm\n', pnames{k}, dL);
        end
    end

    % 3. Static summary
    cp0  = squeeze(L.contact_patch(zw, zs, zr, :))';
    fic0 = squeeze(L.front_ic(zw, zs, zr, :))';
    sic0 = squeeze(L.side_ic(zw, zs, zr, :))';
    rc0  = squeeze(res.roll_center(zw, zs, zr, :))';
    % RC 2D (YZ projection) vs 3D
    cpR0 = squeeze(R.contact_patch(zw, zs, zr, :))';
    ficR0 = squeeze(R.front_ic(zw, zs, zr, :))';
    dL2 = fic0(2:3) - cp0(2:3); dR2 = ficR0(2:3) - cpR0(2:3);
    t2 = [dL2(:), -dR2(:)] \ (cpR0(2:3) - cp0(2:3))';
    rc2d = [0.5*(cp0(1)+cpR0(1)), cp0(2:3) + t2(1)*dL2];

    fprintf(fid, '\n--- 3. STATIKUS KINEMATIKAI OSSZEFOGLALO (z=0, steer=0, roll=0) ---\n');
    fprintf(fid, '  Camber [deg]          : %8.4f\n', L.camber(zw, zs, zr));
    fprintf(fid, '  Toe [deg]             : %8.4f\n', L.toe(zw, zs, zr));
    fprintf(fid, '  KPI [deg]             : %8.4f\n', L.kpi(zw, zs, zr));
    fprintf(fid, '  Caster [deg]          : %8.4f\n', L.caster(zw, zs, zr));
    fprintf(fid, '  Scrub Radius [mm]     : %8.4f\n', L.scrub_radius(zw, zs, zr));
    fprintf(fid, '  Mechanical Trail [mm] : %8.4f\n', L.mechanical_trail(zw, zs, zr));
    fprintf(fid, '  Half Track [mm]       : %8.3f  (Full Track = %.3f mm)\n', L.half_track(zw, zs, zr), 2*L.half_track(zw, zs, zr));
    fprintf(fid, '  CP_L [mm]             : [%.3f, %.3f, %.3f]\n', cp0(1), cp0(2), cp0(3));
    fprintf(fid, '  FVIC_L [mm]           : [%.3f, %.3f, %.3f]  (FVSA = %.2f mm)\n', fic0(1), fic0(2), fic0(3), L.front_vsa(zw, zs, zr));
    fprintf(fid, '  SVIC_L [mm]           : [%.3f, %.3f, %.3f]  (SVSA = %.2f mm)\n', sic0(1), sic0(2), sic0(3), L.side_vsa(zw, zs, zr));
    fprintf(fid, '  3D RC [mm]            : [%.3f, %.3f, %.3f]\n', rc0(1), rc0(2), rc0(3));
    fprintf(fid, '  2D RC [mm]            : [%.3f, %.3f, %.3f]\n', rc2d(1), rc2d(2), rc2d(3));
    fprintf(fid, '  Anti-Dive (50%% FBB)   : %8.3f %%  (phi_SVIC = %.4f deg)\n', L.anti_pitch(zw, zs, zr), L.phi_side(zw, zs, zr));
    fprintf(fid, '  Anti-Dive (65%% FBB)   : %8.3f %%\n', L.anti_pitch(zw, zs, zr) * (65/50));

    % Check b_nokp effect at static and +20mm heave
    fprintf(fid, '\n--- 3b. b_nokp LECSATOLAS HATASA (Raw v_cp vs b_nokp-korrigalt) ---\n');
    for iz_chk = [zw, find(wt == 20, 1)]
        if isempty(iz_chk), continue; end
        PL = L.positions(:, :, iz_chk, zs, zr);
        cpL = squeeze(L.contact_patch(iz_chk, zs, zr, :))';
        [fic_raw, fic_cor, b_val] = check_bnokp(PL, cpL, susp_type, squeeze(L.R_hist(iz_chk, zs, zr, :, :)));
        fprintf(fid, '  Heave %+3.0f mm: b_nokp = %+.5f | Raw FVIC=[%.1f, %.1f, %.1f] | Corr FVIC=[%.1f, %.1f, %.1f]\n', ...
            wt(iz_chk), b_val, fic_raw(1), fic_raw(2), fic_raw(3), fic_cor(1), fic_cor(2), fic_cor(3));
    end

    % 4. Pure Heave Sweep
    fprintf(fid, '\n--- 4. TISZTA HEAVE SWEEP (steer=0, roll=0) ---\n');
    fprintf(fid, '%7s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s\n', ...
        'Heave', 'Camber', 'Toe', 'dHalfTrk', 'FVSA', 'RC_Z', 'AntiDive', 'KPI', 'Caster', 'Scrub', 'Trail');
    for iz = 1:numel(wt)
        fprintf(fid, '%+7.1f %9.4f %9.4f %+9.3f %9.1f %9.3f %9.3f %9.3f %9.3f %9.3f %9.3f\n', ...
            wt(iz), L.camber(iz, zs, zr), L.toe(iz, zs, zr), ...
            L.half_track(iz, zs, zr) - L.half_track(zw, zs, zr), ...
            L.front_vsa(iz, zs, zr), res.roll_center(iz, zs, zr, 3), ...
            L.anti_pitch(iz, zs, zr), L.kpi(iz, zs, zr), L.caster(iz, zs, zr), ...
            L.scrub_radius(iz, zs, zr), L.mechanical_trail(iz, zs, zr));
    end
    % Camber gain & k_RC slopes around static (-10..+10 mm)
    im = find(wt == -10, 1); ip = find(wt == 10, 1);
    cg_stat = (L.camber(ip, zs, zr) - L.camber(im, zs, zr)) / (wt(ip) - wt(im)); % deg/mm
    krc_stat = (res.roll_center(ip, zs, zr, 3) - res.roll_center(im, zs, zr, 3)) / (-(wt(ip) - wt(im))); % dh_RC / dh_chassis
    bs_stat = (L.toe(ip, zs, zr) - L.toe(im, zs, zr)) / (wt(ip) - wt(im)); % deg/mm
    fprintf(fid, '  Camber gain (-10..+10 mm): %.5f deg/mm (%.3f deg/10mm; -1/FVSA = %.5f deg/mm)\n', ...
        cg_stat, cg_stat*10, -rad2deg(1/L.front_vsa(zw, zs, zr)));
    fprintf(fid, '  Bump steer  (-10..+10 mm): %.5f deg/mm (%.4f deg/10mm; total -30..+30 = %.4f deg)\n', ...
        bs_stat, bs_stat*10, max(L.toe(:, zs, zr)) - min(L.toe(:, zs, zr)));
    fprintf(fid, '  k_RC = dh_RC/dh_chassis  : %.4f (dRC_Z/dHeave = %.4f)\n', krc_stat, -krc_stat);

    % 5. Pure Roll Sweep
    fprintf(fid, '\n--- 5. TISZTA ROLL SWEEP (heave=0, steer=0) ---\n');
    fprintf(fid, '%7s %9s %9s %9s %9s %9s %9s\n', ...
        'Roll', 'Camb_L', 'Camb_R', 'Toe_L', 'Toe_R', 'RC_Y', 'RC_Z');
    for iroll = 1:numel(rr)
        fprintf(fid, '%+7.1f %9.4f %9.4f %9.4f %9.4f %+9.3f %9.3f\n', ...
            rr(iroll), L.camber(zw, zs, iroll), R.camber(zw, zs, iroll), ...
            L.toe(zw, zs, iroll), R.toe(zw, zs, iroll), ...
            res.roll_center(zw, zs, iroll, 2), res.roll_center(zw, zs, iroll, 3));
    end

    % 6. Pure Steer Sweep + Ackermann (Signed Milliken & OptimumKinematics)
    fprintf(fid, '\n--- 6. TISZTA KORMANYZAS SWEEP (heave=0, roll=0, +Rack => Jobb kanyar: R=Belso, L=Kulso) ---\n');
    fprintf(fid, '%7s %9s %9s %9s %9s %9s %9s %9s %9s %9s %9s\n', ...
        'Rack', 'dSteer_L', 'dSteer_R', 'Ack_Mill%', 'Ack_OK%', 'Camb_L', 'Camb_R', 'KPI_L', 'Cast_L', 'Scrub_L', 'Trail_L');
    W_wb = cfg.S.Wheelbase;
    T_f  = 2 * L.half_track(zw, zs, zr);
    toeL0 = L.toe(zw, zs, zr);
    toeR0 = R.toe(zw, zs, zr);
    for ir = 1:numel(sr)
        % Relative steer angles (positive = right turn for +Rack)
        % For right turn (+Rack): Left wheel turns right (toe-in => toe becomes more negative), Right wheel turns right (toe-out => toe becomes more positive)
        dL = -(L.toe(zw, ir, zr) - toeL0); % positive = right turn
        dR =  (R.toe(zw, ir, zr) - toeR0); % positive = right turn
        ack_mill = NaN; ack_ok = NaN;
        if abs(sr(ir)) > 0.5
            if sr(ir) > 0
                d_in = abs(dR); d_out = abs(dL);
            else
                d_in = abs(dL); d_out = abs(dR);
            end
            % Parallel: d_in == d_out; Ideal 100% Ackermann (given d_out):
            d_in_ideal = atand(W_wb / (W_wb / tand(d_out) - T_f));
            ack_mill = (d_in - d_out) / (d_in_ideal - d_out) * 100;
            % OptimumKinematics definition: atan(W/(W/tan(d_out) - T)) vs actual using average or d_in:
            % OK formula: (d_in - d_out) / (atan(1/(cot(d_out) - T/W)) - d_out) * 100  (same if using d_out)
            % Also compute OK static-angle form: (atan(W/(W/tan(d_out)-T)) -> standard) vs (d_in - d_out)/(d_in_ideal - d_out)
            % Note: in Optimalization, let's check both using d_out as ref and d_in as ref!
            d_out_ideal = atand(W_wb / (W_wb / tand(d_in) + T_f));
            ack_ok = (d_in - d_out) / (d_in - d_out_ideal) * 100;
        end
        fprintf(fid, '%+7.1f %+9.4f %+9.4f %9.2f %9.2f %9.4f %9.4f %9.3f %9.3f %9.3f %9.3f\n', ...
            sr(ir), dL, dR, ack_mill, ack_ok, ...
            L.camber(zw, ir, zr), R.camber(zw, ir, zr), ...
            L.kpi(zw, ir, zr), L.caster(zw, ir, zr), ...
            L.scrub_radius(zw, ir, zr), L.mechanical_trail(zw, ir, zr));
    end

    % 7. Collision Check across Heave x Steer (roll = 0)
    fprintf(fid, '\n--- 7. UTKOZESVIZSGALAT (kt_collision_check, teljes Heave x Steer racson, roll=0) ---\n');
    spec = kt_draw_spec(susp_type, size(P0, 1), false, cfg.S.PushrodMount);
    min_d_motor = inf; min_d_rim = inf; min_d_rod = inf;
    n_coll_states = 0; total_states = numel(wt) * numel(sr);
    worst_motor = ''; worst_rim = ''; worst_rod = '';
    for iz = 1:numel(wt)
        for ir = 1:numel(sr)
            Pcur = L.positions(:, :, iz, ir, zr);
            ncur = reshape(L.R_hist(iz, ir, zr, :, :), 3, 3) * [0; 1; 0];
            cout = kt_collision_check(Pcur, ncur, spec);
            any_c = false;
            for i = 1:numel(cout)
                if cout(i).collided, any_c = true; end
                if cout(i).d_motor - cout(i).radius < min_d_motor
                    min_d_motor = cout(i).d_motor - cout(i).radius;
                    worst_motor = sprintf('%s (heave=%+.0f, rack=%+.0f)', cout(i).name, wt(iz), sr(ir));
                end
                if cout(i).d_rim - cout(i).radius < min_d_rim
                    min_d_rim = cout(i).d_rim - cout(i).radius;
                    worst_rim = sprintf('%s (heave=%+.0f, rack=%+.0f)', cout(i).name, wt(iz), sr(ir));
                end
            end
            % Rod-rod min gap
            C_pts = Pcur(spec.collision_C, :);
            K_pts = Pcur(spec.collision_K, :);
            skip = spec.collision_skip;
            for i = 1:numel(cout)
                for j = i+1:numel(cout)
                    if ~isempty(skip) && any(skip(:,1)==i & skip(:,2)==j), continue; end
                    d = kt_segment_distance(C_pts(i,:), K_pts(i,:), C_pts(j,:), K_pts(j,:));
                    gap = d - cout(i).radius - cout(j).radius;
                    if gap < min_d_rod
                        min_d_rod = gap;
                        worst_rod = sprintf('%s <-> %s (heave=%+.0f, rack=%+.0f)', cout(i).name, cout(j).name, wt(iz), sr(ir));
                    end
                end
            end
            if any_c, n_coll_states = n_coll_states + 1; end
        end
    end
    fprintf(fid, '  Utkozo allapotok (min_clearance = 3.0 mm): %d / %d\n', n_coll_states, total_states);
    fprintf(fid, '  Min. rud-rud hezag   : %+.3f mm  [%s]\n', min_d_rod, worst_rod);
    fprintf(fid, '  Min. rud-motor hezag : %+.3f mm  [%s]\n', min_d_motor, worst_motor);
    fprintf(fid, '  Min. rud-felni hezag : %+.3f mm  [%s]\n', min_d_rim, worst_rim);
end

function [fic_raw, fic_cor, b_nokp] = check_bnokp(P, cp, susp_type, Rm)
    is_daa = strcmpi(susp_type, 'DAA');
    if is_daa
        c_idx = [1 2 4 5 7]; k_idx = [3 3 6 6 8]; wc_idx = 15;
    else
        c_idx = [1 3 5 7 9]; k_idx = [2 4 6 8 10]; wc_idx = 11;
    end
    wc = P(wc_idx, :);
    J = zeros(5, 6);
    for i = 1:5
        u = P(k_idx(i), :) - P(c_idx(i), :);
        u = u / norm(u);
        J(i, 1:3) = cross(P(k_idx(i), :) - wc, u);
        J(i, 4:6) = u;
    end
    [~, ~, V] = svd(J);
    xi = V(:, 6); if xi(6) < 0, xi = -xi; end
    w = xi(1:3)' / xi(6); v_wc = xi(4:6)' / xi(6);
    v_cp = v_wc + cross(w, cp - wc);
    nw = (Rm * [0; 1; 0])'; nw = nw / norm(nw);
    if is_daa
        kp = P(3, :) - P(6, :);
    else
        [~, ~, V4] = svd(J(1:4, :));
        N4 = V4(:, 5:6);
        kp = (N4(1:3, :) * [-N4(6, 2); N4(6, 1)])';
        if kp(3) < 0, kp = -kp; end
    end
    kp = kp / norm(kp);
    b_nokp = -dot(w, kp) * dot(cross(kp, cp - wc), nw);
    N2 = v_cp + b_nokp * nw;
    Af_raw = [v_wc; v_cp; 1 0 0];
    fic_raw = (Af_raw \ [dot(v_wc, wc); dot(v_cp, cp); cp(1)])';
    Af_cor = [v_wc; N2; 1 0 0];
    fic_cor = (Af_cor \ [dot(v_wc, wc); dot(N2, cp); cp(1)])';
end
