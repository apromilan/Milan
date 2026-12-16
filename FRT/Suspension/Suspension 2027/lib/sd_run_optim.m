function res = sd_run_optim(cfg, C_mat, model_type, note_str, progress_cb)
%SD_RUN_OPTIM 3-lepeses "Pro" Teljes Jarmu Optimalizalo (Suspension 2027).
%   1. Analitikus eloszures (lehetetlen rugo/stab kombinaciok kiszurese fmincon elott)
%   2. A_RMS 2D kubikus LUT + Softmin simitas + Fizikai analitikus Warm-Start
%   3. 2-lepeses Coarse-to-Fine Racing (1. kor gyors szures -> 2. kor centralis FD finom SQP)
%   4. Pontos (LUT nelkuli, 300 pontos, diszkret click) vegso ujraertekeles es MR export

    if nargin < 3 || isempty(model_type), model_type = 'DAA'; end
    if nargin < 4, note_str = ''; end
    if nargin < 5, progress_cb = []; end

    t0 = tic;
    setappdata(0, 'SD_STOP_FLAG', false);
    core = sd_core_model();
    pio  = sd_params_io();
    mio  = sd_mr_io();
    p    = sd_paths();

    [P, O] = pio.build_P_O(cfg, C_mat);
    O.F_RIDE_TARGET = [mean(O.F_RIDE_RANGE_F), mean(O.F_RIDE_RANGE_R)];

    % --- 0. 2D A_RMS LUT eloszamitasa (~0.04 s, 50-100x gyorsitas + C^2 sima gradiens!) ---
    K_min_lut = min([O.SPRING_LIST_F, O.SPRING_LIST_R]) * P.valtoszam / (O.MR_MAX^2) * 0.6;
    K_max_lut = (max([O.SPRING_LIST_F, O.SPRING_LIST_R]) * P.valtoszam / (O.MR_MIN^2) + O.K_HEAVE_MAX / (2 * O.MR_MIN^2)) * 1.2;
    P_fast = P;
    P_fast.arms_lut.F = core.build_arms_lut(P.m1_F, P.m2_F, P.K_Tire, O.F_VEC, K_min_lut, K_max_lut);
    P_fast.arms_lut.R = core.build_arms_lut(P.m1_R, P.m2_R, P.K_Tire, O.F_VEC, K_min_lut, K_max_lut);

    % --- 1. Diszkret esetek felsorolasa + ANALITIKUS ELOSZURES (Pruning) ---
    all_cases = struct('kF', {}, 'kR', {}, 'modeF', {}, 'modeR', {}, 'ord', {});
    surv_cases = all_cases;
    n_total = 0;
    for kF = O.SPRING_LIST_F
        for kR = O.SPRING_LIST_R
            for mF = O.STAB_MODES_F
                for mR = O.STAB_MODES_R
                    for ord = O.MR_ORDER_LIST
                        n_total = n_total + 1;
                        cs = struct('kF', kF, 'kR', kR, 'modeF', mF, 'modeR', mR, 'ord', ord);
                        all_cases(end+1) = cs; %#ok<AGROW>
                        if is_case_feasible_analytic(cs, P, O)
                            surv_cases(end+1) = cs; %#ok<AGROW>
                        end
                    end
                end
            end
        end
    end
    if isempty(surv_cases)
        surv_cases = all_cases; % biztonsagi fallback
    end
    nSurv = numel(surv_cases);
    nPruned = n_total - nSurv;

    if ~isempty(progress_cb)
        progress_cb(sprintf('Előszűrés kész: %d/%d eset maradt (%d megoldhatatlan kiszűrve). 1. kör (Gyors szűrés)...', ...
            nSurv, n_total, nPruned), 0, nSurv);
    end

    % --- 2. 1. KOR (Coarse Fast Screening: Fizikai Warm-Start + LUT + Softmin) ---
    O_s1 = O;
    O_s1.USE_SOFTMIN = true;
    opts_s1 = optimoptions('fmincon', 'Algorithm', 'sqp', 'Display', 'off', ...
        'MaxIterations', 25, 'MaxFunctionEvaluations', 500, ...
        'FiniteDifferenceStepSize', 1e-4, ...
        'StepTolerance', 1e-4, 'ConstraintTolerance', 1e-3, 'OptimalityTolerance', 1e-3);

    s1_sol = cell(nSurv, 1);
    stopped = false;
    for ic = 1:nSurv
        if isequal(getappdata(0, 'SD_STOP_FLAG'), true)
            stopped = true;
            if ~isempty(progress_cb)
                progress_cb(sprintf('Leállítva az 1. körben (%d/%d eset után).', ic - 1, nSurv), ic - 1, nSurv);
            end
            break;
        end
        s1_sol{ic} = solve_case(surv_cases(ic), P_fast, O_s1, opts_s1, [], 1, ic, core);
        if ~isempty(progress_cb) && (mod(ic, max(1, floor(nSurv / 20))) == 0 || ic == nSurv)
            progress_cb(sprintf('1. kör (Szűrés): %d/%d | F:%g R:%g | J=%.3f, viol=%.3f', ...
                ic, nSurv, surv_cases(ic).kF, surv_cases(ic).kR, s1_sol{ic}.E.J, s1_sol{ic}.E.maxviol), ic, nSurv);
        end
    end

    valid_s1 = [];
    for ic = 1:nSurv
        if ~isempty(s1_sol{ic}) && isfield(s1_sol{ic}, 'E')
            valid_s1 = [valid_s1; s1_sol{ic}]; %#ok<AGROW>
        end
    end
    if isempty(valid_s1)
        error('Nem született egyetlen kiértékelhető megoldás sem.');
    end

    % Top jeloltek kivalasztasa a 2. korbe
    ord_s1 = rank_solutions(valid_s1, O.FEAS_TOL);
    nTop2  = min(numel(ord_s1), max(O.N_KEEP, 12));
    top_cand = valid_s1(ord_s1(1:nTop2));

    % --- 3. 2. KOR (Fine High-Precision Racing: Centralis FD a Top 5-re + gyors finomitas a tobbire) ---
    O_s2 = O;
    O_s2.USE_SOFTMIN = true;
    opts_s2_top = optimoptions('fmincon', 'Algorithm', 'sqp', 'Display', 'off', ...
        'MaxIterations', 80, 'MaxFunctionEvaluations', 2000, ...
        'FiniteDifferenceType', 'central', 'FiniteDifferenceStepSize', 1e-4, ...
        'StepTolerance', 1e-6, 'ConstraintTolerance', 1e-4, 'OptimalityTolerance', 1e-5);
    opts_s2_fast = optimoptions('fmincon', 'Algorithm', 'sqp', 'Display', 'off', ...
        'MaxIterations', 60, 'MaxFunctionEvaluations', 1200, ...
        'FiniteDifferenceStepSize', 1e-4, ...
        'StepTolerance', 1e-5, 'ConstraintTolerance', 1e-4, 'OptimalityTolerance', 1e-4);

    if ~stopped && ~isempty(progress_cb)
        progress_cb(sprintf('2. kör (Finom SQP): Top %d jelölt finomítása (Top 5 centrális FD)...', nTop2), 0, nTop2);
    end

    all_final = top_cand;
    for k = 1:nTop2
        if isequal(getappdata(0, 'SD_STOP_FLAG'), true)
            stopped = true;
            break;
        end
        cand = top_cand(k);
        if k <= 5
            refined = solve_case(cand.cs, P_fast, O_s2, opts_s2_top, cand.p, max(2, O.N_STARTS), 5000 + k, core);
        else
            refined = solve_case(cand.cs, P_fast, O_s2, opts_s2_fast, cand.p, 1, 5000 + k, core);
        end
        if is_better(refined.E, cand.E, O.FEAS_TOL)
            all_final(k) = refined;
        end
        if ~isempty(progress_cb)
            progress_cb(sprintf('2. kör (Finomítás): %d/%d | F:%g R:%g | J=%.4f, viol=%.4f', ...
                k, nTop2, all_final(k).cs.kF, all_final(k).cs.kR, all_final(k).E.J, all_final(k).E.maxviol), k, nTop2);
        end
    end

    % --- 4. VEGSO PONTOS UJRAERTEKELES (LUT NELKUL, Softmin NELKUL, pontos 300 pontos arms_vec) ---
    O_exact = O;
    O_exact.USE_SOFTMIN = false;
    O_exact.F_VEC       = linspace(0, 50, 300);
    O_exact.XI_GRID     = linspace(0.1, 1.5, 60);

    for k = 1:numel(all_final)
        S_k = pvec_to_S(all_final(k).p, all_final(k).cs);
        all_final(k).E = core.evaluate(S_k, P, O_exact, true);
    end
    ord_fin = rank_solutions(all_final, O.FEAS_TOL);
    nKeep   = min(O.N_KEEP, numel(ord_fin));
    sol_keep = all_final(ord_fin(1:nKeep));
    n_feas_total = sum(arrayfun(@(s) s.E.maxviol <= O.FEAS_TOL, all_final));

    x_mr_mm = -30:1:30;
    ranked = repmat(struct(), nKeep, 1);
    for k = 1:nKeep
        s   = sol_keep(k);
        S_k = pvec_to_S(s.p, s.cs);
        E_k = s.E;
        X_k = core.solution_extras(S_k, P, O_exact);
        [hdr_k, rows_k] = core.handover_table(k, S_k, P, O_exact);

        ranked(k).rank   = k;
        ranked(k).cs     = s.cs;
        ranked(k).p      = s.p;
        ranked(k).E      = E_k;
        ranked(k).E.M    = rmfield(E_k.M, 'S0');
        ranked(k).X      = X_k;
        ranked(k).feas   = (E_k.maxviol <= O.FEAS_TOL);
        ranked(k).handover_hdr  = hdr_k;
        ranked(k).handover_rows = rows_k;
        ranked(k).mr_curves = struct( ...
            'x', x_mr_mm, ...
            'Spring_F', core.polyv(s.p(1:3),   x_mr_mm), ...
            'Spring_R', core.polyv(s.p(4:6),   x_mr_mm), ...
            'ARB_F',    core.polyv(s.p(7:9),   x_mr_mm), ...
            'ARB_R',    core.polyv(s.p(10:12), x_mr_mm));
    end

    % Verziozott mentes Output mappaba
    stamp = datestr(now, 'yyyymmdd_HHMMSS'); %#ok<TNOW1,DATST>
    base_nm = sprintf('Optim_%s', model_type);
    mat_name = mio.next_version_name(p.output, base_nm, '.mat');
    [~, stem, ~] = fileparts(mat_name);
    mat_path = fullfile(p.output, mat_name);
    xlsx_path = fullfile(p.output, [stem '.xlsx']);

    hdr = {'Rang', 'Megfelel', 'J', 'J_aero', 'J_grip', 'J_trans', 'MaxViol', ...
           'K_F [lb]', 'K_R [lb]', 'Stab_F', 'Stab_R', ...
           'K_ARB_F', 'K_ARB_R', 'RC_F [mm]', 'RC_R [mm]', 'Phi [deg]', 'MN [%]', 'TLTD [%]', ...
           'f_F [Hz]', 'f_R [Hz]', 'R/F', 'Aero [mm]', 'Rake [mm]', 'A_RMS [kN/m]', 'Jack [mm]', 'Lag [deg]', ...
           'Click_F', 'Click_R'};
    stab_lbl = {'none', 'roll', 'heave'};
    tbl_out = cell(nKeep + 1, numel(hdr));
    tbl_out(1, :) = hdr;
    for k = 1:nKeep
        rk = ranked(k); M = rk.E.M;
        tbl_out(k+1, :) = {k, core.ternary(rk.feas, 'IGEN', 'NEM'), rk.E.J, rk.E.J_aero, rk.E.J_grip, rk.E.J_trans, rk.E.maxviol, ...
            rk.cs.kF, rk.cs.kR, stab_lbl{rk.cs.modeF+1}, stab_lbl{rk.cs.modeR+1}, ...
            round(rk.p(13)), round(rk.p(14)), ...
            round(1000*rk.p(17),1), round(1000*rk.p(18),1), round(M.phiF_deg,3), round(M.MN,1), round(M.TLTD,1), ...
            round(M.fF,2), round(M.fR,2), round(rk.E.flat_ride_ratio,2), ...
            round(rk.E.dh_aero_avg_mm,1), round(rk.E.rake_change_mm,2), round(rk.E.ARMS_abs_mean/1000,2), ...
            round(1000*M.dh_jack,2), round(rk.E.Rd.lag_deg,2), ...
            sprintf('%d %d %d %d', rk.E.DF.click), sprintf('%d %d %d %d', rk.E.DR.click)};
    end
    try
        writecell(tbl_out, xlsx_path, 'Sheet', 'Optimalis_beallitasok');
        writecell([ranked(1).handover_hdr; ranked(1).handover_rows], xlsx_path, 'Sheet', 'Strukturalis_atadas_Rang1');
    catch
    end

    mr1 = ranked(1).mr_curves;
    mr_files = mio.write_all_four(p.output, model_type, mr1.x, ...
        mr1.Spring_F, mr1.Spring_R, mr1.ARB_F, mr1.ARB_R, true);
    S1 = pvec_to_S(ranked(1).p, ranked(1).cs);
    core.write_handover_txt(fullfile(p.output, [stem '_Handover_Rang1.txt']), 1, S1, ranked(1).E, ranked(1).X, P, O_exact, stamp);

    res = struct();
    res.kind         = 'Optim';
    res.model_type   = model_type;
    res.note         = note_str;
    res.timestamp    = datestr(now, 'yyyy-mm-dd HH:MM:SS'); %#ok<TNOW1,DATST>
    res.elapsed      = toc(t0);
    res.stopped      = stopped;
    res.n_cases      = n_total;
    res.n_pruned     = nPruned;
    res.n_feasible   = n_feas_total;
    res.cfg          = cfg;
    res.C_mat        = C_mat;
    res.ranked       = ranked;
    res.summary_hdr  = hdr;
    res.summary_rows = tbl_out(2:end, :);
    res.out_files    = struct('mat', mat_path, 'xlsx', xlsx_path, 'mr', mr_files);

    save(mat_path, 'res');
end

function ok = is_case_feasible_analytic(cs, P, O)
%IS_CASE_FEASIBLE_ANALYTIC Analitikus eloszures: ha az MR tartomanybol sem erheti el
%   az f_ride korlatot, felesleges fmincon-t inditani ra.
    vt = P.valtoszam; Kt = P.K_Tire;
    mr_lo = max(O.MR_M0_SPRING(1), O.MR_MIN);
    mr_hi = min(O.MR_M0_SPRING(2), O.MR_MAX);

    % Elso tengely elerheto f_ride sav
    KwF_min = cs.kF * vt / mr_hi^2;
    KwF_max = cs.kF * vt / mr_lo^2;
    if cs.modeF == 2
        KwF_max = KwF_max + O.K_HEAVE_MAX / (2 * max(O.MR_M0_ARB(1), 0.1)^2);
    end
    fF_min = (1 / (2*pi)) * sqrt((KwF_min * Kt / (KwF_min + Kt)) / P.m1_F);
    fF_max = (1 / (2*pi)) * sqrt((KwF_max * Kt / (KwF_max + Kt)) / P.m1_F);

    % Hatso tengely elerheto f_ride sav
    KwR_min = cs.kR * vt / mr_hi^2;
    KwR_max = cs.kR * vt / mr_lo^2;
    if cs.modeR == 2
        KwR_max = KwR_max + O.K_HEAVE_MAX / (2 * max(O.MR_M0_ARB(1), 0.1)^2);
    end
    fR_min = (1 / (2*pi)) * sqrt((KwR_min * Kt / (KwR_min + Kt)) / P.m1_R);
    fR_max = (1 / (2*pi)) * sqrt((KwR_max * Kt / (KwR_max + Kt)) / P.m1_R);

    tol = 0.05;
    ok = (fF_max >= O.F_RIDE_RANGE_F(1) - tol) && (fF_min <= O.F_RIDE_RANGE_F(2) + tol) && ...
         (fR_max >= O.F_RIDE_RANGE_R(1) - tol) && (fR_min <= O.F_RIDE_RANGE_R(2) + tol);
end

function pn = physics_warm_start(cs, O, P)
%PHYSICS_WARM_START Analitikus fizikai kezdopont (MR0 az f_ride celbol, K_ARB a phi/MN celbol).
    pn = zeros(18, 1);
    vt = P.valtoszam; Kt = P.K_Tire;

    % 1. MR0_F es MR0_R a cel ride frekvenciabol (gumi soros merevseggel!)
    fTF = mean(O.F_RIDE_RANGE_F);
    fTR = mean(O.F_RIDE_RANGE_R);
    KrF_tgt = (2*pi*fTF)^2 * P.m1_F;
    KrR_tgt = (2*pi*fTR)^2 * P.m1_R;
    KwF_tgt = (KrF_tgt * Kt) / max(Kt - KrF_tgt, 500);
    KwR_tgt = (KrR_tgt * Kt) / max(Kt - KrR_tgt, 500);

    pn(1) = min(max(sqrt(cs.kF * vt / KwF_tgt), O.MR_M0_SPRING(1)), O.MR_M0_SPRING(2));
    pn(4) = min(max(sqrt(cs.kR * vt / KwR_tgt), O.MR_M0_SPRING(1)), O.MR_M0_SPRING(2));
    pn(7) = mean(O.MR_M0_ARB);
    pn(10) = mean(O.MR_M0_ARB);

    % 2. Roll Center kezdopont (kozeppont az RC tartomanyban)
    if O.OPT_RC
        pn(17) = mean(O.RC_RANGE_F);
        pn(18) = mean(O.RC_RANGE_R);
    else
        pn(17) = P.h_RC_F;
        pn(18) = P.h_RC_R;
    end

    % 3. K_ARB becsles a cel dolesszogbol es Magic Numberbol
    phi_tgt = deg2rad(mean(O.PHI_RANGE_DEG));
    mn_tgt  = mean(O.MN_RANGE) / 100;
    h_ra    = pn(18) + (pn(17) - pn(18)) * (P.b / P.L);
    M_roll  = P.m_SM * P.a_lat * max(P.h_CG_SM - h_ra, 0.05);
    K_roll_tot_need = M_roll / max(phi_tgt, 1e-3);

    KwF_act = cs.kF * vt / pn(1)^2;
    KwR_act = cs.kR * vt / pn(4)^2;
    KrF_sp  = KwF_act * P.T_F^2 / 2;
    KrR_sp  = KwR_act * P.T_R^2 / 2;
    if P.ARB_ROLL_T2_4, arbF = P.T_F^2 / 4; arbR = P.T_R^2 / 4; else, arbF = 1; arbR = 1; end

    if cs.modeF == 1
        needF = max(0, mn_tgt * K_roll_tot_need - KrF_sp);
        pn(13) = min(max(needF * pn(7)^2 / arbF, O.K_MIN_FRAC*O.K_ARB_MAX), O.K_ARB_MAX);
    elseif cs.modeF == 2
        pn(15) = 0.15 * O.K_HEAVE_MAX;
    end
    if cs.modeR == 1
        needR = max(0, (1 - mn_tgt) * K_roll_tot_need - KrR_sp);
        pn(14) = min(max(needR * pn(10)^2 / arbR, O.K_MIN_FRAC*O.K_ARB_MAX), O.K_ARB_MAX);
    elseif cs.modeR == 2
        pn(16) = 0.15 * O.K_HEAVE_MAX;
    end
end

function out = solve_case(cs, P, O, opts, p_init, n_starts, seed, core)
    [lb, ub, free, pfix] = build_bounds(cs, O, P);
    rng(1000 + seed);
    nf = numel(free);
    sc = max(ub - lb, 1e-6);

    if isempty(p_init)
        pn = physics_warm_start(cs, O, P);
    else
        pn = p_init;
    end

    best_p = pn;
    best_E = core.evaluate(pvec_to_S(pn, cs), P, O, true);
    last_z = nan(nf, 1); last_E = [];

    for st = 1:n_starts
        if isequal(getappdata(0, 'SD_STOP_FLAG'), true), break; end
        if st == 1
            x0 = max(lb, min(ub, pn(free)));
        else
            % Perturbalt fizikai kezdes (nem teljesen vak random)
            z_base = (max(lb, min(ub, pn(free))) - lb) ./ sc;
            z_pert = max(0, min(1, z_base + 0.25 * (2*rand(nf, 1) - 1)));
            x0 = lb + z_pert .* sc;
        end
        z0 = (x0 - lb) ./ sc;
        last_z = nan(nf, 1); last_E = [];

        try
            z_opt = fmincon(@obj_fn, z0, [], [], [], [], zeros(nf,1), ones(nf,1), @con_fn, opts);
            pv = pfix; pv(free) = lb + z_opt .* sc;
            E_opt = core.evaluate(pvec_to_S(pv, cs), P, O, true);
        catch
            pv = pfix; pv(free) = x0;
            E_opt = core.evaluate(pvec_to_S(pv, cs), P, O, true);
        end

        if is_better(E_opt, best_E, O.FEAS_TOL)
            best_p = pv; best_E = E_opt;
        end
    end
    out = struct('cs', cs, 'p', best_p, 'E', best_E);

    function E = eval_cached(z)
        if isequal(z, last_z) && ~isempty(last_E)
            E = last_E; return;
        end
        pv_l = pfix; pv_l(free) = lb + z .* sc;
        E = core.evaluate(pvec_to_S(pv_l, cs), P, O, true);
        last_z = z; last_E = E;
    end
    function f = obj_fn(z)
        E = eval_cached(z);
        f = E.J;
    end
    function [c, ceq] = con_fn(z)
        E = eval_cached(z);
        c = E.c; ceq = [];
    end
end

function tf = is_better(E_new, E_old, feas_tol)
    f_new = E_new.maxviol <= feas_tol;
    f_old = E_old.maxviol <= feas_tol;
    if f_new && ~f_old
        tf = true;
    elseif f_new && f_old
        tf = E_new.J < E_old.J;
    elseif ~f_new && ~f_old
        tf = E_new.maxviol < E_old.maxviol;
    else
        tf = false;
    end
end

function order = rank_solutions(sols, feas_tol)
    viols = arrayfun(@(s) s.E.maxviol, sols);
    Js    = arrayfun(@(s) s.E.J,       sols);
    feas  = viols <= feas_tol;
    if any(feas)
        fi = find(feas);   [~, of]  = sort(Js(fi));
        ni = find(~feas);  [~, onf] = sort(viols(ni));
        order = [fi(of); ni(onf)];
    else
        [~, order] = sort(viols);
    end
end

function S = pvec_to_S(p, cs)
    S = struct('kF', cs.kF, 'kR', cs.kR, ...
        'modeF', cs.modeF, 'modeR', cs.modeR, ...
        'KarbF', p(13), 'KarbR', p(14), 'KhvF', p(15), 'KhvR', p(16), ...
        'hRC_F', p(17), 'hRC_R', p(18), ...
        'fSpF', p(1:3), 'fSpR', p(4:6), 'fAbF', p(7:9), 'fAbR', p(10:12));
end

function [lb, ub, free, pfix] = build_bounds(cs, O, P)
    pfix = zeros(18, 1);
    mr_arb_ref = mean(O.MR_M0_ARB);
    pfix([7 10]) = mr_arb_ref;
    pfix(17) = P.h_RC_F;
    pfix(18) = P.h_RC_R;

    LB = zeros(18, 1); UB = zeros(18, 1);
    act = false(18, 1);

    idx_sp = {[1 2 3], [4 5 6]};
    for k = 1:2
        ii = idx_sp{k};
        act(ii(1)) = true; LB(ii(1)) = O.MR_M0_SPRING(1); UB(ii(1)) = O.MR_M0_SPRING(2);
        act(ii(2)) = true; LB(ii(2)) = O.MR_M1_RANGE(1);  UB(ii(2)) = O.MR_M1_RANGE(2);
        if cs.ord >= 2
            act(ii(3)) = true; LB(ii(3)) = O.MR_M2_RANGE(1); UB(ii(3)) = O.MR_M2_RANGE(2);
        end
    end

    modes = [cs.modeF, cs.modeR];
    idx_ab = {[7 8 9], [10 11 12]};
    idx_ka = [13, 14];
    idx_kh = [15, 16];
    for k = 1:2
        if modes(k) > 0
            ii = idx_ab{k};
            % Redundancia megszuntetese: K_ARB / MR_ARB^2 csak hanyadoskent szerepel x=0-ban,
            % ezert MR_ARB m0 fix referencia (mean(MR_M0_ARB)).
            % Roll ARB-nal (mode==1) MR_ARB lapos konstans -> egyertelmu K_roll_ARB es tiszta celgorbe!
            % Heave Z-bar-nal (mode==2) m1 (es m2) szabad maradhat a progressziv aero/heave miatt.
            if modes(k) == 1
                act(idx_ka(k)) = true; LB(idx_ka(k)) = O.K_MIN_FRAC * O.K_ARB_MAX; UB(idx_ka(k)) = O.K_ARB_MAX;
            else
                act(ii(2)) = true; LB(ii(2)) = O.MR_M1_RANGE(1); UB(ii(2)) = O.MR_M1_RANGE(2);
                if cs.ord >= 2
                    act(ii(3)) = true; LB(ii(3)) = O.MR_M2_RANGE(1); UB(ii(3)) = O.MR_M2_RANGE(2);
                end
                act(idx_kh(k)) = true; LB(idx_kh(k)) = O.K_MIN_FRAC * O.K_HEAVE_MAX; UB(idx_kh(k)) = O.K_HEAVE_MAX;
            end
        end
    end

    if O.OPT_RC
        act(17) = true; LB(17) = O.RC_RANGE_F(1); UB(17) = O.RC_RANGE_F(2);
        act(18) = true; LB(18) = O.RC_RANGE_R(1); UB(18) = O.RC_RANGE_R(2);
    end

    free = find(act);
    lb = LB(free);
    ub = UB(free);
end
