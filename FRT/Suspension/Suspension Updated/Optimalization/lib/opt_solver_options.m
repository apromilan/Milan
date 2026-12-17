function opts = opt_solver_options(settings, default_alg, out_fcn, use_par_override)
%OPT_SOLVER_OPTIONS Kozos fmincon optimoptions epito a Settings tablazat alapjan.

    alg = strtrim(char(settings.SolverAlgorithm));
    if isempty(alg) || strcmpi(alg, 'auto')
        alg = default_alg;
    end
    valid_algs = {'interior-point', 'sqp', 'active-set', 'trust-region-reflective'};
    if ~any(strcmpi(alg, valid_algs))
        alg = default_alg;
    end
    alg = lower(alg);

    disp_mode = strtrim(char(settings.SolverDisplay));
    if ~any(strcmpi(disp_mode, {'off', 'iter', 'iter-detailed', 'final', 'final-detailed', 'notify'}))
        disp_mode = 'iter';
    end

    use_par = false;
    if isfield(settings, 'UseParallel') && logical(settings.UseParallel)
        use_par = ~isempty(gcp('nocreate'));
    end
    if nargin >= 4 && ~isempty(use_par_override)
        use_par = logical(use_par_override) && ~isempty(gcp('nocreate'));
    end

    opts = optimoptions('fmincon', ...
        'Display',                  disp_mode, ...
        'Algorithm',                alg, ...
        'MaxFunctionEvaluations',   max(1, round(settings.MaxFunEvals)), ...
        'MaxIterations',            max(1, round(settings.MaxIterations)), ...
        'StepTolerance',            settings.StepTolerance, ...
        'OptimalityTolerance',      settings.OptimalityTolerance, ...
        'ConstraintTolerance',      settings.ConstraintTolerance, ...
        'FiniteDifferenceStepSize', settings.FiniteDiffStepSize, ...
        'UseParallel',              use_par);

    if ~isempty(out_fcn)
        opts = optimoptions(opts, 'OutputFcn', out_fcn);
    end

    if isfield(settings, 'ScaleProblem') && logical(settings.ScaleProblem)
        if any(strcmp(alg, {'sqp', 'interior-point'}))
            opts = optimoptions(opts, 'ScaleProblem', true);
        end
    end
end
