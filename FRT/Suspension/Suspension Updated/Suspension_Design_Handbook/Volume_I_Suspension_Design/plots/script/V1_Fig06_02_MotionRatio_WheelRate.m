function varargout = V1_Fig06_02_MotionRatio_WheelRate(varargin)
%V1_FIG06_02_MOTIONRATIO_WHEELRATE  Interaktív MR(z_w) és K_w(z_w) (geometriai taggal).
%   I. kötet, 6. fejezet (fig_6_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 6.2. ábra';
    spec.filePrefix   = 'V1_Fig06_02_MotionRatio_Kw';
    spec.title        = 'Rising / Linear / Falling MR(z_w) és K_w(z_w) (geometriai tag)';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Ks',     'Rugómerevség, K_s',                    'N/mm',    'Ks',   15,    80,    35.0,  5,   200,  '%.1f', true); ...
        make_p('F0',     'Statikus rugó-előterhelés, F_0',       'N',       'F0',   200,   1500,  650,   0,   4000, '%.0f', true); ...
        make_p('MR0',    'Statikus áttétel, MR_0 = dz_w/dx_s',   '-',       'MR0',  0.70,  1.45,  1.00,  0.4, 2.5,  '%.2f', true); ...
        make_p('dMR_dz', 'MR meredekség, dMR/dz (<0: rising)',   '1/m',     'dMR', -10.0,  10.0, -4.5, -20,   20,   '%.2f', true) ...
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

function r = eval_mr(p)
    r.z = linspace(-25, 25, 200); % mm
    dMR_mm = p.dMR_dz / 1000;     % 1/mm
    r.MR = max(0.25, p.MR0 + dMR_mm * r.z);
    Fs = p.F0 + p.Ks * (r.z ./ r.MR);
    r.Kw_noG = p.Ks ./ (r.MR.^2);
    r.Kw_tot = r.Kw_noG - Fs .* dMR_mm ./ (r.MR.^3);
    r.Kw_lin = (p.Ks / p.MR0^2) * ones(size(r.z));
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_mr(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_mr(ov.params);
        plot(ax1, r.z, r.MR,     ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.z, r.Kw_tot, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): MR(z)
    plot(ax1, live.z, p.MR0 * ones(size(live.z)), '--', 'Color', S.slate, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('Lineáris (MR = %.2f)', p.MR0));
    plot(ax1, live.z, live.MR, '-', 'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális MR(z_w) (dMR/dz = %+.1f /m)', p.dMR_dz));
    xlabel(ax1, 'Kerékút, z_w [mm] (+ berugózás)', 'FontWeight', 'bold');
    ylabel(ax1, 'Motion Ratio, MR = dz_w / dx_s [-]', 'FontWeight', 'bold');
    title(ax1, 'a) Áttételi görbeforma MR(z_w)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'southwest', 'FontSize', 8.2);

    % Subplot (b): Kw(z) with and without geometric term
    plot(ax2, live.z, live.Kw_lin, '--', 'Color', S.slate, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('Lineáris K_w = %.1f N/mm', p.Ks/p.MR0^2));
    plot(ax2, live.z, live.Kw_noG, ':', 'Color', S.blue, 'LineWidth', 1.9, ...
        'DisplayName', 'Csak K_s/MR^2 (geometriai tag nélkül)');
    plot(ax2, live.z, live.Kw_tot, '-', 'Color', S.green, 'LineWidth', 2.5, ...
        'DisplayName', 'Aktuális teljes K_w(z_w) (geometriai taggal)');
    xlabel(ax2, 'Kerékút, z_w [mm] (+ berugózás)', 'FontWeight', 'bold');
    ylabel(ax2, 'Effektív kerékmerevség, K_w(z_w) [N/mm]', 'FontWeight', 'bold');
    title(ax2, 'b) Kerékmerevség és a geometriai tag hatása', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northwest', 'FontSize', 8.0);
end
