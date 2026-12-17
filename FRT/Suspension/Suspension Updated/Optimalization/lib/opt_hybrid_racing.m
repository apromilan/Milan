function [x_best, fval_best, exitflag, solver_meta] = opt_hybrid_racing(prob, settings, progress_cb)
%OPT_HYBRID_RACING Tobblepcsos Parhuzamos Hibrid Optimalizalo (Gauss-Newton quadprog + fmincon SQP).
%   18 kulonbozo iranybol indul (strukturalt + Latin Hypercube), utkozben szuri a
%   legigeretesebb medenceket (Successive Halving / Racing: N -> 6 -> 3 -> 1 polish),
%   parfeval + fetchNext segitsegevel pedig a GUI es a Stop gomb vegig azonnal reagál.

    if nargin < 3, progress_cb = []; end

    x0 = prob.x0(:);
    lb = min(prob.lb(:), x0);
    ub = max(prob.ub(:), x0);
    obj_fine = @(x) sum(prob.res_fine(x).^2);
    nonlcon  = prob.nonlcon;
    def_alg  = 'sqp';
    if isfield(prob, 'default_alg') && ~isempty(prob.default_alg)
        def_alg = prob.default_alg;
    end

    free_mask = (ub - lb) > 1e-9;
    n_free = sum(free_mask);

    strat = 'hybrid';
    if isfield(settings, 'OptimizerStrategy') && ~isempty(settings.OptimizerStrategy)
        strat = lower(strtrim(char(settings.OptimizerStrategy)));
    end

    % Gyors 1-startos ag: ha 'fast' van kivalasztva, nagyon kis MaxFunEvals (pl. teszt), vagy nincs szabad valtozo
    if strcmp(strat, 'fast') || settings.MaxFunEvals <= 60 || n_free == 0
        ensure_pool(settings, progress_cb);
        [out_fcn, get_meta] = opt_make_output_fcn(progress_cb);
        options = opt_solver_options(settings, def_alg, out_fcn);
        [x_best, fval_best, exitflag] = fmincon(obj_fine, x0, [], [], [], [], lb, ub, nonlcon, options);
        solver_meta = get_meta();
        return;
    end

    % --- TOBBLEPCSOS HIBRID RACING ---
    pool = ensure_pool(settings, progress_cb);
    meta = struct('stopped', false, 'iterations', 0, 'funccount', 0, ...
        'constrviolation', 0, 'firstorderopt', 0, 'stepsize', 0, 'log_lines', {{}});

    show_cmd = ~strcmpi(strtrim(char(settings.SolverDisplay)), 'off');

    % Kezdo iranyok generalasa (x0 + strukturalt iranyok + Latin Hypercube)
    n_start = max(4, round(settings.MultiStartCount));
    if isfield(prob, 'max_starts') && ~isempty(prob.max_starts)
        n_start = min(n_start, prob.max_starts);
    end
    X_pool = build_initial_directions(x0, lb, ub, free_mask, n_start, prob);

    % Kezdeti incumbent = x0
    [f0, v0] = eval_point(x0, obj_fine, nonlcon);
    x_best = x0; fval_best = f0; viol_best = v0; exitflag = 1;
    meta.funccount = meta.funccount + 1;
    meta.constrviolation = viol_best;

    k1 = max(2, min(6, ceil(n_start / 3)));
    k2 = max(1, min(3, ceil(k1 / 2)));

    emit_stage_header(sprintf('--- 1. Lepcso: %d irany -> Top %d (Gauss-Newton quadprog, durva racs) ---', n_start, k1));

    % ==================== 1. LEPCSO: N -> K1 (Durva racs QP) ====================
    qp1_fn = @(xs) solve_seq_qp(xs, lb, ub, prob.res_coarse, nonlcon, 8, settings.ScaleProblem);
    [X1, F1, V1, fc1, stopped] = run_parallel_jobs(pool, qp1_fn, X_pool, 1, 'L1-QP');
    meta.funccount = meta.funccount + fc1;
    M1 = F1 + 1e5 * (V1.^2);
    [~, ord1] = sort(M1, 'ascend');
    if isfinite(M1(ord1(1))), update_incumbent(X1(:, ord1(1))); end
    if stopped
        meta.stopped = true; meta.constrviolation = viol_best; solver_meta = meta; return;
    end

    % ==================== 2. LEPCSO: K1 -> K2 (Kozepes racs QP) ====================
    emit_stage_header(sprintf('--- 2. Lepcso: Top %d -> Top %d (Gauss-Newton quadprog, kozepes racs) ---', k1, k2));
    X2_in = X1(:, ord1(1:k1));
    qp2_fn = @(xs) solve_seq_qp(xs, lb, ub, prob.res_medium, nonlcon, 12, settings.ScaleProblem);
    [X2, F2, V2, fc2, stopped] = run_parallel_jobs(pool, qp2_fn, X2_in, 2, 'L2-QP');
    meta.funccount = meta.funccount + fc2;
    M2 = F2 + 1e5 * (V2.^2);
    [~, ord2] = sort(M2, 'ascend');
    if isfinite(M2(ord2(1))), update_incumbent(X2(:, ord2(1))); end
    if stopped
        meta.stopped = true; meta.constrviolation = viol_best; solver_meta = meta; return;
    end

    % ==================== 3. LEPCSO: K2 -> Top 1 (Parhuzamos fmincon SQP) ====================
    s3_budget = min(1500, max(250, round(0.5 * settings.MaxFunEvals)));
    emit_stage_header(sprintf('--- 3. Lepcso: Top %d medence versenye (fmincon SQP, MaxFunEvals=%d) ---', k2, s3_budget));
    X3_in = X2(:, ord2(1:k2));
    st_s3 = settings;
    st_s3.MaxFunEvals   = s3_budget;
    st_s3.MaxIterations = min(300, max(80, round(0.5 * settings.MaxIterations)));
    st_s3.SolverDisplay = 'off';
    opts_s3 = opt_solver_options(st_s3, def_alg, [], false);
    sqp3_fn = @(xs) run_fmincon_worker(obj_fine, xs, lb, ub, nonlcon, opts_s3);
    [X3, F3, ~, fc3, stopped] = run_parallel_jobs(pool, sqp3_fn, X3_in, 3, 'L3-SQP');
    meta.funccount = meta.funccount + fc3;
    for j = 1:size(X3, 2)
        if isfinite(F3(j)), update_incumbent(X3(:, j)); end
    end
    if stopped
        meta.stopped = true; meta.constrviolation = viol_best; solver_meta = meta; return;
    end

    % ==================== 4. LEPCSO: Gyoztes vegso finomitasa (UseParallel=true) ====================
    emit_stage_header(sprintf('--- 4. Lepcso: Gyoztes vegso finomitasa (MaxFunEvals=%d, UseParallel=%d) ---', ...
        round(settings.MaxFunEvals), ~isempty(pool)));

    base_iter = meta.iterations;
    base_fc   = meta.funccount;

    function bridged_progress(info)
        info.iteration = base_iter + info.iteration;
        info.funccount = base_fc   + info.funccount;
        info.line = sprintf('%4d   %6d   %12.4f   %10.3e   %10.3e   %10.3e', ...
            info.iteration, info.funccount, info.fval, ...
            info.constrviolation, info.firstorderopt, info.stepsize);
        meta.iterations      = info.iteration;
        meta.funccount       = info.funccount;
        meta.constrviolation = info.constrviolation;
        meta.firstorderopt   = info.firstorderopt;
        meta.stepsize        = info.stepsize;
        meta.log_lines{end+1} = info.line;
        if ~isempty(progress_cb)
            try, progress_cb(info); catch, end
        end
    end

    [out_fcn4, get_m4] = opt_make_output_fcn(@bridged_progress);
    opts_s4 = opt_solver_options(settings, def_alg, out_fcn4, true);
    [x_pol, ~, ef4] = fmincon(obj_fine, x_best, [], [], [], [], lb, ub, nonlcon, opts_s4);
    m4 = get_m4();
    meta.stopped = m4.stopped;
    exitflag = ef4;
    update_incumbent(x_pol);
    meta.constrviolation = viol_best;
    solver_meta = meta;

    %% --- Belso segedfuggvenyek ---
    function update_incumbent(x_cand)
        if isempty(x_cand) || any(~isfinite(x_cand)), return; end
        [fc, vc] = eval_point(x_cand, obj_fine, nonlcon);
        tol_c = max(1e-5, settings.ConstraintTolerance);
        cur_feas  = viol_best <= tol_c;
        cand_feas = vc <= tol_c;
        better = false;
        if cand_feas && ~cur_feas
            better = true;
        elseif cand_feas && cur_feas
            better = (fc < fval_best);
        elseif ~cand_feas && ~cur_feas
            better = (vc < viol_best - 1e-6) || (abs(vc - viol_best) <= 1e-6 && fc < fval_best);
        end
        if better
            x_best    = x_cand(:);
            fval_best = fc;
            viol_best = vc;
        end
    end

    function emit_stage_header(hdr)
        meta.log_lines{end+1} = hdr;
        if show_cmd, fprintf('%s\n', hdr); end
        if ~isempty(progress_cb)
            info = struct('state', 'iter', 'iteration', meta.iterations, ...
                'funccount', meta.funccount, 'fval', fval_best, ...
                'constrviolation', viol_best, 'firstorderopt', 0, 'stepsize', 0, ...
                'line', hdr);
            try, progress_cb(info); catch, end
        end
        drawnow;
    end

    function [X_out, F_out, V_out, fc_sum, was_stopped] = run_parallel_jobs(pl, worker_fn, X_in, stage_id, tag)
        n_jobs = size(X_in, 2);
        X_out = X_in;
        F_out = inf(1, n_jobs);
        V_out = inf(1, n_jobs);
        fc_sum = 0;
        was_stopped = false;

        if ~isempty(pl) && n_jobs > 1
            futures = parallel.FevalFuture.empty(n_jobs, 0);
            for jj = 1:n_jobs
                futures(jj) = parfeval(pl, worker_fn, 4, X_in(:, jj));
            end
            done_cnt = 0;
            while done_cnt < n_jobs
                drawnow;
                if check_stop_flag()
                    cancel(futures);
                    was_stopped = true;
                    break;
                end
                [idx, x_res, f_res, v_res, fc_res] = fetchNext(futures, 0.12);
                if isempty(idx), continue; end
                done_cnt = done_cnt + 1;
                X_out(:, idx) = x_res;
                F_out(idx)    = f_res;
                V_out(idx)    = v_res;
                fc_sum        = fc_sum + fc_res;
                meta.iterations = meta.iterations + 1;
                report_job_done(tag, done_cnt, n_jobs, f_res, v_res, meta.funccount + fc_sum, stage_id);
            end
        else
            for jj = 1:n_jobs
                drawnow;
                if check_stop_flag()
                    was_stopped = true;
                    break;
                end
                [x_res, f_res, v_res, fc_res] = worker_fn(X_in(:, jj));
                X_out(:, jj) = x_res;
                F_out(jj)    = f_res;
                V_out(jj)    = v_res;
                fc_sum       = fc_sum + fc_res;
                meta.iterations = meta.iterations + 1;
                report_job_done(tag, jj, n_jobs, f_res, v_res, meta.funccount + fc_sum, stage_id);
            end
        end
    end

    function report_job_done(tag, done_i, total_n, f_i, v_i, fc_tot, ~)
        best_disp = min(fval_best, f_i);
        ln = sprintf('%4d   %6d   %12.4f   %10.3e   [%s %d/%d]', ...
            meta.iterations, fc_tot, f_i, v_i, tag, done_i, total_n);
        meta.log_lines{end+1} = ln;
        if show_cmd, fprintf('%s\n', ln); end
        if ~isempty(progress_cb)
            info = struct('state', 'iter', 'iteration', meta.iterations, ...
                'funccount', fc_tot, 'fval', best_disp, ...
                'constrviolation', v_i, 'firstorderopt', 0, 'stepsize', 0, ...
                'line', ln);
            try, progress_cb(info); catch, end
        end
    end
end

%% ==================== STATIKUS SEGEDFUGGVENYEK ====================

function pool = ensure_pool(settings, progress_cb)
    pool = [];
    if ~isfield(settings, 'UseParallel') || ~logical(settings.UseParallel)
        return;
    end
    pool = gcp('nocreate');
    if isempty(pool)
        if isempty(ver('parallel')), return; end
        try
            if ~isempty(progress_cb)
                info = struct('state', 'init', 'iteration', 0, 'funccount', 0, ...
                    'fval', 0, 'constrviolation', 0, 'firstorderopt', 0, 'stepsize', 0, ...
                    'line', 'Parhuzamos worker pool inditasa...');
                try, progress_cb(info); catch, end
                drawnow;
            end
            n_w = min(6, max(2, feature('numcores')));
            pool = parpool('Processes', n_w);
        catch
            pool = [];
        end
    end
    if ~isempty(pool)
        try
            lib_dir = fileparts(mfilename('fullpath'));
            wait(parfevalOnAll(pool, @addpath, 0, lib_dir));
        catch
        end
    end
end

function tf = check_stop_flag()
    tf = false;
    if exist('stop_opt.txt', 'file') == 2
        tf = true; return;
    end
    flag = getappdata(0, 'OPT_STOP_FLAG');
    if ~isempty(flag) && islogical(flag) && flag
        tf = true;
    end
end

function X_pool = build_initial_directions(x0, lb, ub, free_mask, n_start, prob)
    X_pool = repmat(x0, 1, n_start);
    span = ub - lb;
    col = 2;

    if isfield(prob, 'struct_dirs') && ~isempty(prob.struct_dirs)
        dirs = prob.struct_dirs;
        for d_i = 1:size(dirs, 1)
            if col > n_start, break; end
            ii = dirs{d_i, 1};
            sh = dirs{d_i, 2};
            xc = x0;
            xc(ii) = min(ub(ii), max(lb(ii), x0(ii) + sh * 0.5 .* span(ii)));
            X_pool(:, col) = xc;
            col = col + 1;
        end
    end

    n_rem = n_start - col + 1;
    if n_rem > 0
        n_free = sum(free_mask);
        U = lhs_pure(n_rem, n_free);
        for j = 1:n_rem
            xc = x0;
            xc(free_mask) = lb(free_mask) + U(j, :)' .* span(free_mask);
            X_pool(:, col) = xc;
            col = col + 1;
        end
    end
end

function U = lhs_pure(n_samples, n_dims)
    % Toolbox-fuggetlen Latin Hypercube mintavetelezes [0, 1]^d-ben
    rng_state = rng; %#ok<NASGU>
    U = zeros(n_samples, n_dims);
    for d = 1:n_dims
        perm = randperm(n_samples)';
        U(:, d) = (perm - rand(n_samples, 1)) / n_samples;
    end
end

function [f, viol] = eval_point(x, obj_fn, nonlcon)
    f = obj_fn(x);
    [c, ceq] = nonlcon(x);
    v_ineq = 0; v_eq = 0;
    if ~isempty(c),   v_ineq = max(0, max(c(:))); end
    if ~isempty(ceq), v_eq   = max(abs(ceq(:)));  end
    viol = max(v_ineq, v_eq);
end

function [x_opt, f_opt, viol, fcount] = run_fmincon_worker(obj_fn, x0, lb, ub, nonlcon, opts)
    [x_opt, f_opt, ~, output] = fmincon(obj_fn, x0, [], [], [], [], lb, ub, nonlcon, opts);
    [~, viol] = eval_point(x_opt, obj_fn, nonlcon);
    fcount = output.funcCount;
end

function [x, f_pure, viol, fcount] = solve_seq_qp(x, lb, ub, res_fn, nonlcon, max_iters, use_scaling)
    % Szekvencialis Gauss-Newton + quadprog Levenberg-Marquardt csillapitassal
    h_step = 1e-3;
    lambda = 1e-2;
    qp_opts = optimoptions('quadprog', 'Display', 'off');
    free_idx = find((ub - lb) > 1e-9);
    n_free = numel(free_idx);
    fcount = 0;

    r0 = res_fn(x);
    [c0, ceq0] = nonlcon(x);
    fcount = fcount + 1;
    f_cur = calc_merit(r0, c0, ceq0);

    for it = 1:max_iters %#ok<NASGU>
        J_r   = zeros(numel(r0), n_free);
        J_c   = zeros(numel(c0), n_free);
        J_ceq = zeros(numel(ceq0), n_free);

        for k = 1:n_free
            xp = x; fi = free_idx(k);
            xp(fi) = min(ub(fi), x(fi) + h_step);
            dh = xp(fi) - x(fi);
            if abs(dh) < 1e-9
                xp(fi) = max(lb(fi), x(fi) - h_step);
                dh = xp(fi) - x(fi);
            end
            rp = res_fn(xp);
            [cp, ceqp] = nonlcon(xp);
            fcount = fcount + 1;
            if numel(rp) == numel(r0)
                J_r(:, k) = (rp(:) - r0(:)) / dh;
            end
            if ~isempty(c0),   J_c(:, k)   = (cp(:) - c0(:)) / dh;     end
            if ~isempty(ceq0), J_ceq(:, k) = (ceqp(:) - ceq0(:)) / dh; end
        end

        if use_scaling
            col_sc = max(1, vecnorm(J_r, 2, 1));
        else
            col_sc = ones(1, n_free);
        end
        Js = J_r ./ col_sc;
        H = Js' * Js + lambda * eye(n_free);
        H = 0.5 * (H + H');
        g = Js' * r0(:);

        if isempty(c0),   A_in = []; b_in = []; else, A_in = J_c ./ col_sc;   b_in = -c0(:);   end
        if isempty(ceq0), A_eq = []; b_eq = []; else, A_eq = J_ceq ./ col_sc; b_eq = -ceq0(:); end
        dl = (lb(free_idx) - x(free_idx)) .* col_sc';
        du = (ub(free_idx) - x(free_idx)) .* col_sc';

        [ds, ~, ef] = quadprog(H, g, A_in, b_in, A_eq, b_eq, dl, du, [], qp_opts);
        if ef <= 0 || isempty(ds)
            % Ha a linearizalt kenyszerek miatt nem megoldhato, buntetett doboz-QP fallback
            H_p = H; g_p = g;
            if ~isempty(c0)
                act = c0(:) > -1e-3;
                if any(act)
                    Ja = A_in(act, :); ca = c0(act);
                    H_p = H_p + 1e3 * (Ja' * Ja);
                    g_p = g_p + 1e3 * (Ja' * ca(:));
                end
            end
            if ~isempty(ceq0)
                H_p = H_p + 1e3 * (A_eq' * A_eq);
                g_p = g_p + 1e3 * (A_eq' * ceq0(:));
            end
            H_p = 0.5 * (H_p + H_p');
            [ds, ~, ef] = quadprog(H_p, g_p, [], [], [], [], dl, du, [], qp_opts);
        end

        if ef <= 0 || isempty(ds)
            lambda = lambda * 10;
            if lambda > 1e6, break; end
            continue;
        end
        d = ds ./ col_sc';

        accepted = false;
        alpha = 1.0;
        for ls = 1:6
            x_try = x;
            x_try(free_idx) = min(ub(free_idx), max(lb(free_idx), x(free_idx) + alpha * d));
            r_try = res_fn(x_try);
            [c_try, ceq_try] = nonlcon(x_try);
            fcount = fcount + 1;
            f_try = calc_merit(r_try, c_try, ceq_try);
            if f_try < f_cur
                x = x_try; r0 = r_try; c0 = c_try; ceq0 = ceq_try; f_cur = f_try;
                lambda = max(1e-5, lambda * 0.5);
                accepted = true;
                break;
            end
            alpha = alpha * 0.5;
        end
        if ~accepted
            lambda = lambda * 5;
            if lambda > 1e6, break; end
        end
        if norm(d) < 1e-4, break; end
    end

    f_pure = sum(r0.^2);
    v_in = 0; v_eq = 0;
    if ~isempty(c0),   v_in = max(0, max(c0(:))); end
    if ~isempty(ceq0), v_eq = max(abs(ceq0(:)));  end
    viol = max(v_in, v_eq);
end

function m = calc_merit(r, c, ceq)
    m = sum(r.^2);
    if ~isempty(c),   m = m + 1e5 * sum(max(0, c(:)).^2); end
    if ~isempty(ceq), m = m + 1e5 * sum(ceq(:).^2);       end
end
