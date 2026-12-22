function varargout = V2_Fig02_02_ParetoFront_MMM_Envelopes(varargin)
%V2_FIG02_02_PARETOFRONT_MMM_ENVELOPES  Interaktív többkritériumú Pareto-front és MMM burkolók.
%   II. kötet, 2. fejezet (fig_v2_2_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 2.2. ábra';
    spec.filePrefix   = 'V2_Fig02_02_Pareto_MMM';
    spec.title        = 'Többkritériumú Pareto-front és Milliken (MMM) burkolók';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('pareto_k',   'Pareto kompromisszum-tényező, k_p', '-', 'kp',   0.08, 0.35, 0.18, 0.03, 0.80, '%.2f', true); ...
        make_p('lambda_rob', 'Robusztussági súly, \lambda',       '-', 'lam',  0.0,  3.0,  1.0,  0.0,  6.0,  '%.2f', true); ...
        make_p('Ay_mech',    'Mechanikai MMM határ (12 m/s)',     'g', 'AyM',  1.20, 2.20, 1.65, 0.6,  3.2,  '%.2f', true); ...
        make_p('Ay_aero',    'Aero MMM határ (25 m/s)',           'g', 'AyA',  1.60, 2.90, 2.15, 0.8,  4.0,  '%.2f', true); ...
        make_p('CN_bal',     'Csúcs balance eltolás, C_{N,tip}',  '-', 'CNb', -0.12, 0.12,-0.02,-0.30, 0.30, '%.3f', false) ...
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

function r = eval_pm(p)
    r.x_p = linspace(0.15, 0.95, 100);
    r.y_p = p.pareto_k ./ (r.x_p + 0.05) + 0.05;
    % Deterministic vs Robust operating point shift along front
    r.x_det = 0.42;
    r.y_det = p.pareto_k / (r.x_det + 0.05) + 0.05;
    r.x_rob = min(0.85, 0.42 + 0.06 * p.lambda_rob);
    r.y_rob = p.pareto_k / (r.x_rob + 0.05) + 0.05;

    th = linspace(0, 2*pi, 220);
    r.Ay1 = p.Ay_mech * cos(th);
    r.CN1 = (0.255 * p.Ay_mech) * sin(th) + (p.CN_bal - 0.02) * cos(th).^2;
    r.Ay2 = p.Ay_aero * cos(th);
    r.CN2 = (0.256 * p.Ay_aero) * sin(th) + p.CN_bal * cos(th).^2;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_pm(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_pm(ov.params);
        plot(ax1, r.x_p, r.y_p, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.Ay2, r.CN2, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Pareto Front
    rng(7);
    xd = live.x_p + 0.06 + 0.16 * rand(size(live.x_p));
    yd = live.y_p + 0.07 + 0.22 * rand(size(live.y_p));
    scatter(ax1, xd, yd, 18, S.gray, 'filled', 'MarkerFaceAlpha', 0.40, 'DisplayName', 'DOE mintapontok (LHS)');
    plot(ax1, live.x_p, live.y_p, '-', 'Color', S.navy, 'LineWidth', 2.4, 'DisplayName', 'Aktuális Pareto-front (NSGA-II)');
    plot(ax1, live.x_det, live.y_det, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 8.5, ...
        'DisplayName', 'Determinisztikus optimum');
    plot(ax1, live.x_rob, live.y_rob, 's', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8.5, ...
        'DisplayName', sprintf('Robusztus (E + %.1f\\sigma)', p.lambda_rob));
    xlabel(ax1, 'Normalizált tapadásveszteség, J_{mech} [-]', 'FontWeight', 'bold');
    ylabel(ax1, 'Platform- és fázisveszteség, J_{aero+trans} [-]', 'FontWeight', 'bold');
    title(ax1, 'a) Többkritériumú Pareto-front', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0.1 1.1]); ylim(ax1, [0.1 1.3]);
    legend(ax1, 'Location', 'northeast', 'FontSize', 7.8);

    % Subplot (b): MMM Envelopes
    fill(ax2, live.Ay2, live.CN2, S.blue, 'FaceAlpha', 0.12, 'EdgeColor', S.blue, 'LineWidth', 2.1, ...
        'DisplayName', sprintf('Aero MMM (v=25 m/s, %.2fg)', p.Ay_aero));
    fill(ax2, live.Ay1, live.CN1, S.red,  'FaceAlpha', 0.14, 'EdgeColor', S.red,  'LineWidth', 2.0, ...
        'DisplayName', sprintf('Mech. MMM (v=12 m/s, %.2fg)', p.Ay_mech));
    yline(ax2, 0, '--', 'Color', S.slate, 'HandleVisibility', 'off');
    xline(ax2, 0, '--', 'Color', S.slate, 'HandleVisibility', 'off');
    plot(ax2, p.Ay_aero, p.CN_bal, 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 11, ...
        'DisplayName', sprintf('Csúcs (C_N = %+.3f)', p.CN_bal));
    xlabel(ax2, 'Oldalgyorsulás, A_y [g]', 'FontWeight', 'bold');
    ylabel(ax2, 'Legyezési nyomatéktényező, C_N [-]', 'FontWeight', 'bold');
    title(ax2, 'b) Milliken Moment Method (MMM) burkolók', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.8);
end
