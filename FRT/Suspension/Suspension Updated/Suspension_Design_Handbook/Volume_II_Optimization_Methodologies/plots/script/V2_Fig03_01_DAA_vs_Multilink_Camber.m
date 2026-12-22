function varargout = V2_Fig03_01_DAA_vs_Multilink_Camber(varargin)
%V2_FIG03_01_DAA_VS_MULTILINK_CAMBER  Interaktív DAA vs. 5-link Multilink (KPI, r_s) és kormányzási camber.
%   II. kötet, 3. fejezet (fig_v2_3_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 3.1. ábra';
    spec.filePrefix   = 'V2_Fig03_01_DAA_vs_ML_Camber';
    spec.title        = 'DAA vs. 5-linkes Multilink: (KPI, r_s) tér és kormányzási camber';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('KPI_DAA',   'DAA királycsapszeg-dőlés, KPI_{DAA}',   '°',  'kDAA', 8.0,  16.0, 12.2, 2, 22, '%.1f', true); ...
        make_p('KPI_ML',    '5-link ML királycsapszeg, KPI_{ML}',    '°',  'kML',  3.0,  12.0,  6.0, 0, 20, '%.1f', true); ...
        make_p('cas_DAA',   'DAA utánfutás, Caster_{DAA}',           '°',  'cDAA', 2.0,  11.0,  6.0, 0, 18, '%.1f', true); ...
        make_p('cas_ML',    '5-link ML utánfutás, Caster_{ML}',      '°',  'cML',  2.0,  11.0,  6.5, 0, 18, '%.1f', true); ...
        make_p('scrub_DAA', 'DAA kormánylegördülési sugár, r_{s,DAA}','mm','rsD', -2.0,  22.0,  8.5,-15,40, '%.1f', false); ...
        make_p('scrub_ML',  'ML kormánylegördülési sugár, r_{s,ML}', 'mm', 'rsM',  0.0,  18.0, 10.0,-15,40, '%.1f', false) ...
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

function r = eval_cam(p)
    r.d = linspace(0, 25, 120);
    r.g_out_daa = -p.cas_DAA * sind(r.d) + p.KPI_DAA * (1 - cosd(r.d));
    r.g_in_daa  = +p.cas_DAA * sind(r.d) + p.KPI_DAA * (1 - cosd(r.d));
    r.g_out_ml  = -p.cas_ML  * sind(r.d) + p.KPI_ML  * (1 - cosd(r.d));
    r.g_in_ml   = +p.cas_ML  * sind(r.d) + p.KPI_ML  * (1 - cosd(r.d));
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_cam(p);

    % Subplot (a): Feasible (KPI, r_s) space in 10" 4WD rim
    patch(ax1, [11 16 16 11], [-2 14 26 8], S.red, 'FaceAlpha', 0.20, 'EdgeColor', S.red, 'LineWidth', 1.6, ...
        'DisplayName', '4WD DAA (korlátozott)');
    patch(ax1, [5 11 11 5], [2 2 18 18], S.amber, 'FaceAlpha', 0.18, 'EdgeColor', S.amber, 'LineWidth', 1.4, ...
        'DisplayName', '4-linkes osztott alsó');
    patch(ax1, [3.5 9.5 9.5 3.5], [4 4 16 16], S.green, 'FaceAlpha', 0.22, 'EdgeColor', S.green, 'LineWidth', 1.7, ...
        'DisplayName', '5-linkes Multilink (ISA)');

    for k = 1:numel(overlays)
        ov = overlays(k); po = ov.params; r = eval_cam(po);
        plot(ax1, po.KPI_ML, po.scrub_ML, 'd', 'MarkerFaceColor', ov.color, 'MarkerEdgeColor', 'k', ...
            'MarkerSize', 7.5, 'DisplayName', ov.tag);
        plot(ax2, r.d, r.g_out_ml, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    plot(ax1, p.KPI_ML,  p.scrub_ML,  'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 11, ...
        'DisplayName', sprintf('Aktuális ML (%.1f°, %.1f mm)', p.KPI_ML, p.scrub_ML));
    plot(ax1, p.KPI_DAA, p.scrub_DAA, 'o', 'MarkerFaceColor', S.red,   'MarkerEdgeColor', 'w', 'MarkerSize', 8.5, ...
        'DisplayName', sprintf('Aktuális DAA (%.1f°, %.1f mm)', p.KPI_DAA, p.scrub_DAA));
    xlabel(ax1, 'Királycsapszeg-dőlés, KPI [°]', 'FontWeight', 'bold');
    ylabel(ax1, 'Kormánylegördülési sugár, r_s [mm]', 'FontWeight', 'bold');
    title(ax1, 'a) Elérhető (KPI, r_s) tér 10" agymotoros felniben', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [2 17]); ylim(ax1, [-4 28]);
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.6);

    % Subplot (b): Steer camber curves
    plot(ax2, live.d, live.g_out_daa, '--', 'Color', S.red,   'LineWidth', 2.0, ...
        'DisplayName', sprintf('DAA külső (KPI=%.1f°, \\tau=%.1f°)', p.KPI_DAA, p.cas_DAA));
    plot(ax2, live.d, live.g_out_ml,  '-',  'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('5-link ML külső (KPI=%.1f°, \\tau=%.1f°)', p.KPI_ML, p.cas_ML));
    plot(ax2, live.d, live.g_in_daa,  ':',  'Color', S.red,   'LineWidth', 1.5, 'DisplayName', 'DAA belső kerék');
    plot(ax2, live.d, live.g_in_ml,   '-.', 'Color', S.green, 'LineWidth', 1.5, 'DisplayName', '5-link ML belső kerék');
    yline(ax2, 0, '-', 'Color', S.gray, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    xlabel(ax2, 'Kormányzott kerékszög, \delta [°]', 'FontWeight', 'bold');
    ylabel(ax2, 'Kormányzási camber-változás, \Delta\gamma [°]', 'FontWeight', 'bold');
    title(ax2, 'b) Kormányzási camber-nyereség: DAA vs. ML', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.8);
end
