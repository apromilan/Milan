function varargout = V2_Fig01_01_ISO8608_RoadPSD(varargin)
%V2_FIG01_01_ISO8608_ROADPSD  Interaktív ISO 8608 térbeli és időbeli útfelület-spektrum.
%   II. kötet, 1. fejezet (fig_v2_1_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 1.1. ábra';
    spec.filePrefix   = 'V2_Fig01_01_ISO8608_RoadPSD';
    spec.title        = 'ISO 8608 térbeli G_d(n) és sebességfüggő időbeli S_h(f) spektrum';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Gd0_u', 'Referencia érdesség, G_d(n_0) [×10^{-6}]', '10^{-6} m³', 'Gd0', 16,  1024, 256,  4,   4096,'%.0f', true); ...
        make_p('w_exp', 'Hullámossági kitevő, w',                   '-',          'w',   1.5, 2.5,  2.0,  1.0, 3.5, '%.2f', true); ...
        make_p('v_ms',  'Haladási sebesség, v',                     'm/s',        'v',   5,   40,   20.0, 1,   90,  '%.1f', true); ...
        make_p('f_r',   'Ride sajátfrekvencia sávközép, f_r',       'Hz',         'fr',  1.5, 6.0,  3.5,  0.5, 10.0,'%.2f', false); ...
        make_p('f_u',   'Kerék-hop sajátfrekvencia, f_{unspr}',     'Hz',         'fu',  10,  24,   15.5, 5,   35,  '%.1f', false) ...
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

function r = eval_psd(p)
    n0 = 0.1;
    r.n  = logspace(-2, 1, 300);
    r.f  = logspace(-0.5, 1.8, 300);
    Gd0  = p.Gd0_u * 1e-6;
    r.Gd = Gd0 * (r.n / n0).^(-p.w_exp);
    r.Sh = Gd0 * (n0^p.w_exp) * (p.v_ms^(p.w_exp - 1)) * (r.f.^(-p.w_exp));
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_psd(p);
    n0 = 0.1;

    % Reference ISO A-D bands on ax1
    refGd = [16e-6, 64e-6, 256e-6, 1024e-6];
    refLab = {'ISO A (16)', 'ISO B (64)', 'ISO C (256)', 'ISO D (1024)'};
    refCol = {S.green, S.blue, S.amber, S.red};
    for i = 1:4
        loglog(ax1, live.n, refGd(i)*(live.n/n0).^(-2), ':', 'Color', refCol{i}, 'LineWidth', 1.2, ...
            'DisplayName', refLab{i});
    end

    % Frequency bands on ax2
    patch(ax2, [p.f_r-1, p.f_r+1, p.f_r+1, p.f_r-1], [1e-10 1e-10 1e-1 1e-1], S.blue, ...
        'FaceAlpha', 0.10, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    patch(ax2, [p.f_u-2.5, p.f_u+2.5, p.f_u+2.5, p.f_u-2.5], [1e-10 1e-10 1e-1 1e-1], S.red, ...
        'FaceAlpha', 0.10, 'EdgeColor', 'none', 'HandleVisibility', 'off');

    % Overlays
    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_psd(ov.params);
        loglog(ax1, r.n, r.Gd, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.8, 'DisplayName', ov.tag);
        loglog(ax2, r.f, r.Sh, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.8, 'DisplayName', ov.tag);
    end

    % Live curves
    loglog(ax1, live.n, live.Gd, '-', 'Color', S.navy, 'LineWidth', 2.5, ...
        'DisplayName', sprintf('Aktuális (G_{d0}=%.0f×10^{-6}, w=%.2f)', p.Gd0_u, p.w_exp));
    set(ax1, 'XScale', 'log', 'YScale', 'log');
    xline(ax1, 0.02, '--', 'Color', S.gray, 'HandleVisibility', 'off');
    xline(ax1, 1.0,  '--', 'Color', S.gray, 'HandleVisibility', 'off');
    xlabel(ax1, 'Térbeli frekvencia, n [ciklus/m]', 'FontWeight', 'bold');
    ylabel(ax1, 'Térbeli PSD, G_d(n) [m³]', 'FontWeight', 'bold');
    title(ax1, 'a) ISO 8608 térbeli útfelület-spektrum', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [1e-2 1e1]); ylim(ax1, [1e-8 1e-1]);
    legend(ax1, 'Location', 'southwest', 'FontSize', 7.8);

    loglog(ax2, live.f, (64e-6*n0^2)*p.v_ms.*live.f.^(-2), '--', 'Color', S.blue, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('Ref ISO B (v=%.0f m/s)', p.v_ms));
    loglog(ax2, live.f, live.Sh, '-', 'Color', S.navy, 'LineWidth', 2.5, ...
        'DisplayName', sprintf('Aktuális S_h(f) (v=%.0f m/s)', p.v_ms));
    set(ax2, 'XScale', 'log', 'YScale', 'log');
    text(ax2, p.f_r, 2e-2, sprintf('f_r=%.1f Hz', p.f_r), 'FontSize', 8.2, 'Color', S.blue, ...
        'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    text(ax2, p.f_u, 2e-2, sprintf('f_u=%.1f Hz', p.f_u), 'FontSize', 8.2, 'Color', S.red, ...
        'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    xlabel(ax2, 'Időbeli frekvencia, f [Hz]', 'FontWeight', 'bold');
    ylabel(ax2, 'Időbeli PSD, S_h(f) [m²/Hz]', 'FontWeight', 'bold');
    title(ax2, 'b) Sebességfüggő időbeli gerjesztési spektrum', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0.3 60]); ylim(ax2, [1e-10 1e-1]);
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.8);
end
