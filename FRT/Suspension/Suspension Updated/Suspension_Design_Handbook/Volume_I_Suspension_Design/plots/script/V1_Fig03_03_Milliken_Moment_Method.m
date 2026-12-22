function varargout = V1_Fig03_03_Milliken_Moment_Method(varargin)
%V1_FIG03_03_MILLIKEN_MOMENT_METHOD  Interaktív Milliken Moment Method (MMM) diagram.
%   I. kötet, 3. fejezet (fig_3_3) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 3.3. ábra';
    spec.filePrefix   = 'V1_Fig03_03_MMM_Diagram';
    spec.title        = 'Milliken Moment Method (MMM): Grip, Balance, Control, Stability';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 1];
    spec.allowOverlay = false;

    spec.params = [ ...
        make_p('mu_F', 'Első tengely csúcstapadás, \mu_F',   'g',   'muF', 1.30, 2.50, 1.95, 0.5, 3.5, '%.2f', true); ...
        make_p('mu_R', 'Hátsó tengely csúcstapadás, \mu_R',  'g',   'muR', 1.30, 2.50, 2.05, 0.5, 3.5, '%.2f', true); ...
        make_p('B_F',  'Első kanyarodási merevség, B_F',     '1/°', 'BF',  0.10, 0.35, 0.20, 0.05,0.60,'%.2f', true); ...
        make_p('B_R',  'Hátsó kanyarodási merevség, B_R',    '1/°', 'BR',  0.10, 0.35, 0.21, 0.05,0.60,'%.2f', true); ...
        make_p('C_mf', 'Gumi alaktényező, C',                '-',   'C',   1.20, 2.00, 1.55, 1.0, 2.4, '%.2f', false); ...
        make_p('w_F',  'Első súlyeloszlás (erőkar), w_F',    '-',   'wF',  0.40, 0.60, 0.50, 0.30,0.70,'%.2f', false) ...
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
    ax = axList(1);
    hold(ax, 'on');

    beta_vec  = linspace(-8, 8, 9);
    delta_vec = linspace(-12, 12, 11);
    [B, D] = meshgrid(beta_vec, delta_vec);

    aF  = D - B;
    aR  = -B;
    FyF = p.mu_F * sin(p.C_mf * atan(p.B_F * aF));
    FyR = p.mu_R * sin(p.C_mf * atan(p.B_R * aR));

    Ay = p.w_F * FyF + (1 - p.w_F) * FyR;
    CN = (p.w_F * FyF - (1 - p.w_F) * FyR) * 0.50;

    for j = 1:size(Ay, 2)
        plot(ax, Ay(:,j), CN(:,j), '-', 'Color', [0.15 0.39 0.92 0.55], 'LineWidth', 1.1, 'HandleVisibility', 'off');
    end
    for i = 1:size(Ay, 1)
        plot(ax, Ay(i,:), CN(i,:), '-', 'Color', [0.45 0.50 0.56 0.45], 'LineWidth', 1.0, 'HandleVisibility', 'off');
    end

    plot(ax, Ay(:,5), CN(:,5), '-', 'Color', S.green, 'LineWidth', 2.5, ...
        'DisplayName', '\beta = 0° (Control: \partialC_N/\partial\delta)');
    plot(ax, Ay(6,:), CN(6,:), '-', 'Color', S.red, 'LineWidth', 2.5, ...
        'DisplayName', '\delta = 0° (Stability: \partialC_N/\partial\beta)');

    [Ay_max, idx_m] = max(Ay(:));
    CN_tip = CN(idx_m);
    if CN_tip < -0.005
        balTxt = 'alulkorm.';
    elseif CN_tip > 0.005
        balTxt = 'túlkorm.';
    else
        balTxt = 'semleges';
    end

    plot(ax, Ay_max, CN_tip, 'o', 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'k', 'MarkerSize', 10, ...
        'DisplayName', sprintf('Csúcs: Grip = %.2f g, Balance = %+.3f (%s)', Ay_max, CN_tip, balTxt));
    yline(ax, 0, '--', 'Color', S.slate, 'LineWidth', 1.3, 'DisplayName', 'Állandósult egyensúly (C_N = 0)');
    xline(ax, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');

    text(ax, 0.2, 0.32, 'Túlkormányozott zóna (C_N > 0)', 'Color', S.red, 'FontName', S.font, 'FontSize', 9.5, 'FontWeight', 'bold');
    text(ax, 0.2, -0.32, 'Alulkormányozott zóna (C_N < 0)', 'Color', S.blue, 'FontName', S.font, 'FontSize', 9.5, 'FontWeight', 'bold');

    xlabel(ax, 'Oldalgyorsulás, A_y [g]', 'FontWeight', 'bold');
    ylabel(ax, 'Normalizált legyezési nyomaték, C_N [-]', 'FontWeight', 'bold');
    title(ax, 'Milliken Moment Method (MMM) diagram: Grip, Balance, Control és Stability', ...
        'FontWeight', 'bold', 'Color', S.navy);
    legend(ax, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.8);
end
