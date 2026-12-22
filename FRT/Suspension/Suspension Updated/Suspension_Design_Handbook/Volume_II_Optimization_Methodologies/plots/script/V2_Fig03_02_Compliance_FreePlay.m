function varargout = V2_Fig03_02_Compliance_FreePlay(varargin)
%V2_FIG03_02_COMPLIANCE_FREEPLAY  Interaktív elasztokinematikai compliance és holtjáték-érzékenység.
%   II. kötet, 3. fejezet (fig_v2_3_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 3.2. ábra';
    spec.filePrefix   = 'V2_Fig03_02_Compliance_FreePlay';
    spec.title        = 'Elasztokinematikai compliance és gömbfej-holtjáték (DAA vs. ML)';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('c_toe_DAA',  'DAA kanyar toe compliance',       '°/kN',  'ctD',  0.05, 0.35, 0.14, 0.01, 1.0, '%.2f', true); ...
        make_p('c_toe_ML',   'Opt. 5-link ML toe compliance',   '°/kN',  'ctM',  0.01, 0.25, 0.05, 0.005,1.0, '%.2f', true); ...
        make_p('fp_gain_DAA','DAA első holtjáték-érzékenység',  '°/mm',  'fpD',  0.80, 3.00, 1.85, 0.1,  6.0, '%.2f', true); ...
        make_p('fp_gain_ML', '5-link ML holtjáték-érzékenység', '°/mm',  'fpM',  0.15, 1.50, 0.42, 0.05, 4.0, '%.2f', true); ...
        make_p('F_max',      'Max. kerék oldalerő, F_{y,max}',  'kN',    'Fmax', 1.0,  3.5,  2.2,  0.5,  6.0, '%.1f', false) ...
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

function r = eval_comp(p)
    r.Fy = linspace(0, p.F_max, 100);
    r.toe_DAA = p.c_toe_DAA * r.Fy;
    r.toe_ML  = p.c_toe_ML  * r.Fy;
    r.fp = linspace(0, 0.15, 80);
    r.fp_DAA_F = p.fp_gain_DAA * r.fp;
    r.fp_ML_F  = p.fp_gain_ML  * r.fp;
    r.fp_DAA_R = 0.65 * p.fp_gain_DAA * r.fp;
    r.fp_ML_R  = 0.71 * p.fp_gain_ML  * r.fp;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_comp(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_comp(ov.params);
        plot(ax1, r.Fy, r.toe_ML,  ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.fp, r.fp_ML_F, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Compliance toe vs lateral force
    plot(ax1, live.Fy, live.toe_DAA, '--', 'Color', S.red,   'LineWidth', 2.2, ...
        'DisplayName', sprintf('DAA kanyar toe (%.2f °/kN)', p.c_toe_DAA));
    plot(ax1, live.Fy, live.toe_ML,  '-',  'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Opt. 5-link ML toe (%.2f °/kN)', p.c_toe_ML));
    yline(ax1, 0.15, ':', 'Color', S.amber, 'LineWidth', 1.4, 'DisplayName', 'FS célhatár (0.15°)');
    xlabel(ax1, 'Kerék oldalerő, F_y [kN]', 'FontWeight', 'bold');
    ylabel(ax1, 'Elasztokinematikai toe-eltérés, |\Delta\delta_{toe}| [°]', 'FontWeight', 'bold');
    title(ax1, 'a) Compliance toe terhelés alatt (DAA vs. ML)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northwest', 'FontSize', 8.0);

    % Subplot (b): Ball-joint free-play sensitivity
    red_pct = (1 - p.fp_gain_ML / max(p.fp_gain_DAA, 1e-6)) * 100;
    plot(ax2, live.fp, live.fp_DAA_F, '--', 'Color', S.red,   'LineWidth', 2.1, 'DisplayName', 'DAA első toe holtjáték');
    plot(ax2, live.fp, live.fp_ML_F,  '-',  'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('5-link ML első toe (%+.0f%%)', -red_pct));
    plot(ax2, live.fp, live.fp_DAA_R, ':',  'Color', S.blue,  'LineWidth', 1.8, 'DisplayName', 'DAA hátsó toe holtjáték');
    plot(ax2, live.fp, live.fp_ML_R,  '-.', 'Color', S.navy,  'LineWidth', 1.8, 'DisplayName', '5-link ML hátsó toe');
    xlabel(ax2, 'Gömbfej-holtjáték (free-play) [mm]', 'FontWeight', 'bold');
    ylabel(ax2, 'Indukált toe-változás, |\Delta\delta_{toe}| [°]', 'FontWeight', 'bold');
    title(ax2, 'b) Holtjáték-érzékenység (Rensen, 2019 alapján)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.8);
end
