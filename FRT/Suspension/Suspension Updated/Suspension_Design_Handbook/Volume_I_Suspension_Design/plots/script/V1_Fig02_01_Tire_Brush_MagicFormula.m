function varargout = V1_Fig02_01_Tire_Brush_MagicFormula(varargin)
%V1_FIG02_01_TIRE_BRUSH_MAGICFORMULA  Interaktív kefe-modell, Magic Formula Fy/Mz és súrlódási ellipszis.
%   I. kötet, 2. fejezet (fig_2_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 2.1. ábra';
    spec.filePrefix   = 'V1_Fig02_01_Tire_Brush_MF';
    spec.title        = 'Kefe-modell, F_y/M_z(\alpha) és súrlódási ellipszis';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 3];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('mu_p',  'Tapadási tényező, \mu',          '-',   'mu',  1.10, 2.30, 1.60, 0.4, 3.0, '%.2f', true); ...
        make_p('xt',    'Tapadás–csúszás határ, x_t/a',   '-',   'xt', -0.85, 0.85,-0.15,-0.95,0.95,'%.2f', true); ...
        make_p('Fz',    'Kerékterhelés, F_z',             'N',   'Fz',  250,  1500, 800,  100, 2500,'%.0f', true); ...
        make_p('B_mf',  'Magic Formula merevség, B',      '1/°', 'B',   0.10, 0.40, 0.22, 0.05,0.80,'%.2f', true); ...
        make_p('C_mf',  'Magic Formula alaktényező, C',   '-',   'C',   1.20, 2.10, 1.65, 1.0, 2.6, '%.2f', false); ...
        make_p('tp0',   'Pneumatikus utánfutás, t_{p,0}', 'mm',  'tp',  15,   50,   32.0, 5,   80,  '%.1f', false) ...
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

function res = eval_tire(p)
    res.x = linspace(-1, 1, 200);
    q_z = 1.5 * (1 - res.x.^2);
    res.mu_q = p.mu_p * q_z;
    res.idx_adh = res.x >= p.xt;
    tau_y = zeros(size(res.x));
    iFirst = find(res.idx_adh, 1, 'first');
    if ~isempty(iFirst) && (1 - p.xt) > 1e-6
        tau_y(res.idx_adh) = (res.mu_q(iFirst) / (1 - p.xt)) * (1 - res.x(res.idx_adh));
    end
    tau_y(~res.idx_adh) = res.mu_q(~res.idx_adh);
    res.tau_y = tau_y;

    res.al = linspace(0, 16, 200);
    % Load-sensitive peak Fy scaling around Fz=800 N -> 1480 N at mu=1.6
    D_fy = (p.mu_p / 1.60) * 1.85 * p.Fz * (1 - 2.0e-4 * (p.Fz - 800));
    D_fy = max(100, D_fy);
    E_mf = -0.55;
    Bx = p.B_mf * res.al;
    res.Fy = D_fy * sin(p.C_mf * atan(Bx - E_mf * (Bx - atan(Bx))));
    tp = (p.tp0 / 1000) * cos(1.35 * atan(0.18 * res.al));
    res.Mz = res.Fy .* tp;

    res.th = linspace(0, 2*pi, 300);
    res.Fy_max = max(res.Fy);
    res.Fx_max = res.Fy_max * 0.96;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2); ax3 = axList(3);
    hold(ax1, 'on'); hold(ax2, 'on'); hold(ax3, 'on');

    live = eval_tire(p);

    % --- Overlays across all 3 subplots ---
    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_tire(ov.params);
        plot(ax1, r.x, r.tau_y, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        yyaxis(ax2, 'left');
        plot(ax2, r.al, r.Fy, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        yyaxis(ax2, 'right');
        plot(ax2, r.al, r.Mz, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.3, 'HandleVisibility', 'off');
        plot(ax3, r.Fy_max * cos(r.th), r.Fx_max * sin(r.th), ov.lineStyle, ...
            'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % --- Subplot (a): Brush Model ---
    plot(ax1, live.x, live.mu_q, '--', 'Color', S.slate, 'LineWidth', 1.4, 'DisplayName', '\mu·p(x) tapadási határ');
    area(ax1, live.x(live.idx_adh), live.tau_y(live.idx_adh), 'FaceColor', S.blue, ...
        'FaceAlpha', 0.22, 'EdgeColor', S.blue, 'LineWidth', 1.9, 'DisplayName', 'Tapadási zóna');
    area(ax1, live.x(~live.idx_adh), live.tau_y(~live.idx_adh), 'FaceColor', S.red, ...
        'FaceAlpha', 0.22, 'EdgeColor', S.red, 'LineWidth', 1.9, 'DisplayName', 'Csúszási zóna');
    xline(ax1, p.xt, ':', 'Color', S.red, 'LineWidth', 1.5, 'HandleVisibility', 'off');
    xlabel(ax1, 'Kontaktfolt koordináta, x/a [-]', 'FontWeight', 'bold');
    ylabel(ax1, 'Nyírófeszültség, \tau_y (norm.)', 'FontWeight', 'bold');
    title(ax1, 'a) Kefe-modell kontaktfolt', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'north', 'FontSize', 7.8);

    % --- Subplot (b): Magic Formula Fy & Mz ---
    yyaxis(ax2, 'left');
    plot(ax2, live.al, live.Fy, '-', 'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Aktuális F_y (F_z=%.0f N)', p.Fz));
    ylabel(ax2, 'Oldalerő, F_y [N]', 'Color', S.navy, 'FontWeight', 'bold');
    ax2.YColor = S.navy;

    yyaxis(ax2, 'right');
    plot(ax2, live.al, live.Mz, '-', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Visszaállító nyomaték M_z [Nm]');
    yline(ax2, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    ylabel(ax2, 'Visszaállító nyomaték, M_z [Nm]', 'Color', S.red, 'FontWeight', 'bold');
    ax2.YColor = S.red;

    [~, i_fy] = max(live.Fy); [~, i_mz] = max(live.Mz);
    xline(ax2, live.al(i_mz), '--', 'Color', S.red,  'LineWidth', 1.1, 'HandleVisibility', 'off');
    xline(ax2, live.al(i_fy), '--', 'Color', S.navy, 'LineWidth', 1.1, 'HandleVisibility', 'off');
    xlabel(ax2, 'Kúszási szög, \alpha [°]', 'FontWeight', 'bold');
    title(ax2, 'b) F_y(\alpha) és M_z(\alpha) fáziseltolódása', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 1, 'FontSize', 7.8);

    % --- Subplot (c): Friction Ellipse ---
    plot(ax3, live.Fy_max * cos(live.th), live.Fx_max * sin(live.th), '-', 'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Aktuális (F_z=%.0f N, F_{y,max}=%.0f N)', p.Fz, live.Fy_max));
    xline(ax3, 0, 'Color', S.slate, 'LineWidth', 0.7, 'HandleVisibility', 'off');
    yline(ax3, 0, 'Color', S.slate, 'LineWidth', 0.7, 'HandleVisibility', 'off');
    lim3 = max(2300, ceil(live.Fy_max * 1.18 / 200) * 200);
    xlabel(ax3, 'Oldalerő, F_y [N]', 'FontWeight', 'bold');
    ylabel(ax3, 'Hosszirányú erő, F_x [N]', 'FontWeight', 'bold');
    title(ax3, 'c) Súrlódási ellipszis', 'FontWeight', 'bold', 'Color', S.navy);
    axis(ax3, 'equal'); xlim(ax3, [-lim3 lim3]); ylim(ax3, [-lim3 lim3]);
    legend(ax3, 'Location', 'southoutside', 'NumColumns', 1, 'FontSize', 7.8);
end
