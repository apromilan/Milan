function varargout = V2_Fig10_02_FixedPoint_MonteCarlo(varargin)
%V2_FIG10_02_FIXEDPOINT_MONTECARLO  Interaktív fixpont-konvergencia és Monte Carlo robusztusság.
%   II. kötet, 10. fejezet (fig_v2_10_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 10.2. ábra';
    spec.filePrefix   = 'V2_Fig10_02_FixedPoint_MC';
    spec.title        = 'Fixpont-konvergencia és Monte Carlo robusztussági eloszlás';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = false;

    spec.params = [ ...
        make_p('alpha_rel', 'Relaxációs tényező, \alpha',        '-', 'alp',  0.20, 1.00, 0.60, 0.05, 1.5, '%.2f', true); ...
        make_p('p_stall',   'Determinisztikus stall valósz., p', '%', 'pSt',  0,    70,   36.0, 0,    95,  '%.0f', true); ...
        make_p('J_pen',     'Aero stall büntetés, \DeltaJ',      '-', 'Jpn',  1.0,  8.0,  4.2,  0.0,  15.0,'%.1f', true); ...
        make_p('sigma_rob', 'Robusztus szórás, \sigma_{rob}',    '-', 'sRb',  0.10, 0.90, 0.28, 0.05, 3.0, '%.2f', true) ...
    ];

    spec.drawFn = @draw_figure;

    if nargout > 0
        varargout{1} = ihb_launch(spec, varargin{:});
    else
        ihb_launch(spec, varargin{:});
    end
end

function d = make_p(name, label, unit, shortTag, mn, mx, def, hMin, hMax, fmt, isKey)
    d = struct('name', name, 'label', label, 'unit', unit, 'shortTag', shortTag, ...
        'min', mn, 'max', mx, 'default', def, ...
        'hardMin', hMin, 'hardMax', hMax, 'displayFmt', fmt, 'isKey', isKey);
end

function draw_figure(axList, p, ~, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    % (a) Fixed-point convergence
    iter = 0:8;
    J_seq = [10.0, 5.8, 5.1, 5.35, 5.20, 5.30, 5.25, 5.28, 5.26];
    J_star = 3.328;
    % Damped geometric convergence rate controlled by relaxation alpha
    rate = max(0.15, min(0.92, 1 - 0.95 * p.alpha_rel));
    osc  = max(0, p.alpha_rel - 0.85) * 2.5 * ((-1).^iter) .* (0.75.^iter);
    J_coup = J_star + (10.0 - J_star) * (rate.^iter) + osc;

    plot(ax1, iter, J_seq,  '--s', 'Color', S.red,   'LineWidth', 1.9, 'MarkerSize', 6, ...
        'DisplayName', 'Szekvenciális (csatolatlan) tervezés');
    plot(ax1, iter, J_coup, '-o',  'Color', S.green, 'LineWidth', 2.4, 'MarkerSize', 6, ...
        'MarkerFaceColor', S.green, 'DisplayName', sprintf('Csatolt fixpont (\\alpha = %.2f)', p.alpha_rel));
    yline(ax1, J_star, ':', 'Color', S.navy, 'LineWidth', 1.3, 'DisplayName', 'Globális optimum (J^* = 3.33)');
    xlabel(ax1, 'Csatolási iterációk száma, k [-]', 'FontWeight', 'bold');
    ylabel(ax1, 'Összetett célfüggvény, J(x_k) [-]', 'FontWeight', 'bold');
    title(ax1, 'a) Szekvenciális vs. csatolt fixpont-konvergencia', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0 8]); ylim(ax1, [2.5 10.6]);
    legend(ax1, 'Location', 'northeast', 'FontSize', 8.0);

    % (b) Monte Carlo robustness histogram (N = 4000)
    rng(42);
    N = 4000;
    stall_mask = rand(N, 1) < (p.p_stall / 100);
    J_det = 3.15 + 0.35 * randn(N, 1) + stall_mask .* (p.J_pen + 1.4 * abs(randn(N, 1)));
    J_rob = 3.33 + p.sigma_rob * randn(N, 1);

    edges = linspace(2.0, max(11.0, 4.0 + p.J_pen + 3.0), 45);
    histogram(ax2, J_det, edges, 'Normalization', 'pdf', 'FaceColor', S.red, ...
        'FaceAlpha', 0.38, 'EdgeColor', S.red, ...
        'DisplayName', sprintf('Determinisztikus (E=%.2f; \\sigma=%.2f)', mean(J_det), std(J_det)));
    histogram(ax2, J_rob, edges, 'Normalization', 'pdf', 'FaceColor', S.green, ...
        'FaceAlpha', 0.55, 'EdgeColor', S.green, ...
        'DisplayName', sprintf('Robusztus (E=%.2f; \\sigma=%.2f)', mean(J_rob), std(J_rob)));
    xline(ax2, mean(J_rob), '-',  'Color', S.green, 'LineWidth', 1.8, 'HandleVisibility', 'off');
    xline(ax2, mean(J_det), '--', 'Color', S.red,   'LineWidth', 1.8, 'HandleVisibility', 'off');
    xlabel(ax2, 'Realizált célfüggvény-érték, J(x, \xi) [-]', 'FontWeight', 'bold');
    ylabel(ax2, 'Valószínűségi sűrűség, p(J) [-]', 'FontWeight', 'bold');
    title(ax2, sprintf('b) Monte Carlo robusztusság (N = 4000, stall = %.0f%%)', p.p_stall), ...
        'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.8);
end
