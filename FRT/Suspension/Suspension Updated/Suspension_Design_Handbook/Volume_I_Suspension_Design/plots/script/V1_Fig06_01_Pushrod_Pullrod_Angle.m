function varargout = V1_Fig06_01_Pushrod_Pullrod_Angle(varargin)
%V1_FIG06_01_PUSHROD_PULLROD_ANGLE  Interaktív Pushrod/Pullrod belépési szög, rúderő és kihajlás.
%   I. kötet, 6. fejezet (fig_6_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 6.1. ábra';
    spec.filePrefix   = 'V1_Fig06_01_Pushrod_Pullrod';
    spec.title        = 'Pushrod vs. Pullrod: belépési szög, rúderő és Euler-kihajlás';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Fw_max',    'Maximális kerékerő, F_{w,max}',   'N',   'Fw',   1500, 6000, 3500, 500, 15000,'%.0f', true); ...
        make_p('P_cr_kN',   'Euler kritikus erő, P_{cr}',      'kN',  'Pcr',  10,   45,   22.0, 2,   120,  '%.1f', true); ...
        make_p('beta_push', 'Pushrod szög, \beta_{push}',      '°',   'bPu',  30,   60,   45.0, 15,  75,   '%.1f', true); ...
        make_p('beta_pull', 'Pullrod szög, \beta_{pull}',      '°',   'bPl',  18,   45,   28.0, 10,  70,   '%.1f', true) ...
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

function r = eval_rod(p)
    r.beta = linspace(18, 65, 200);
    r.mult = 1 ./ sind(r.beta);
    r.Frod = (p.Fw_max * r.mult) / 1000; % kN
    r.SF   = (p.P_cr_kN * 1000) ./ (p.Fw_max * r.mult);
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_rod(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_rod(ov.params);
        plot(ax1, r.beta, r.Frod, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.beta, r.SF,   ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Rod force F_rod(beta) & multiplier
    yyaxis(ax1, 'left');
    plot(ax1, live.beta, live.Frod, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális rúderő F_{rod} (F_w=%.0f N)', p.Fw_max));
    ylabel(ax1, 'Rúderő, F_{rod} [kN]', 'Color', S.navy, 'FontWeight', 'bold');
    ax1.YColor = S.navy;

    yyaxis(ax1, 'right');
    plot(ax1, live.beta, live.mult, '--', 'Color', S.blue, 'LineWidth', 1.8, ...
        'DisplayName', 'Rúderő-szorzó 1/sin(\beta) [-]');
    ylabel(ax1, 'Rúderő-szorzó, F_{rod}/F_w [-]', 'Color', S.blue, 'FontWeight', 'bold');
    ax1.YColor = S.blue; ylim(ax1, [1 3.6]);

    xline(ax1, p.beta_pull, ':', 'Color', S.amber, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('Pullrod (%.0f°, %.2f×)', p.beta_pull, 1/sind(p.beta_pull)));
    xline(ax1, p.beta_push, ':', 'Color', S.green, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('Pushrod (%.0f°, %.2f×)', p.beta_push, 1/sind(p.beta_push)));
    xlabel(ax1, 'Belépési szög, \beta_{rod} [°]', 'FontWeight', 'bold');
    title(ax1, 'a) Belépési szög hatása a rúderőre', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northeast', 'FontSize', 7.8);

    % Subplot (b): Euler buckling safety factor
    plot(ax2, live.beta, live.SF, '-', 'Color', S.red, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális Euler SF (P_{cr}=%.0f kN)', p.P_cr_kN));
    yline(ax2, 2.0, '--', 'Color', S.navy, 'LineWidth', 1.4, 'DisplayName', 'Min. biztonsági határ (SF = 2.0)');
    sf_push = (p.P_cr_kN * 1000) / (p.Fw_max / sind(p.beta_push));
    plot(ax2, p.beta_push, sf_push, 'o', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8.5, ...
        'DisplayName', sprintf('Pushrod (%.0f°): SF = %.2f', p.beta_push, sf_push));
    xlabel(ax2, 'Belépési szög, \beta_{rod} [°]', 'FontWeight', 'bold');
    ylabel(ax2, 'Euler-kihajlási biztonsági tényező, SF [-]', 'FontWeight', 'bold');
    title(ax2, 'b) Pushrod Euler-kihajlási tartalék', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [0, max(6.5, max(live.SF)*1.12)]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 8.0);
end
