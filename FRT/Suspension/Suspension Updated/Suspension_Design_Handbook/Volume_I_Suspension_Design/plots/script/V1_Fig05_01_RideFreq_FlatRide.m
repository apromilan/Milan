function varargout = V1_Fig05_01_RideFreq_FlatRide(varargin)
%V1_FIG05_01_RIDEFREQ_FLATRIDE  Interaktív soros ride frekvencia-telítődés és Olley Flat Ride.
%   I. kötet, 5. fejezet (fig_5_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 5.1. ábra';
    spec.filePrefix   = 'V1_Fig05_01_RideFreq_FlatRide';
    spec.title        = 'Soros ride frekvencia-telítődés és Olley Flat Ride';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Kt',       'Gumiabroncs-merevség, K_{tire}',     'N/mm', 'Kt',   65,   155,  103.0, 20,  350, '%.1f', true); ...
        make_p('m1',       'Rugózott saroktömeg, m_1',           'kg',   'm1',   30,   85,   53.17, 10,  200, '%.2f', true); ...
        make_p('f_F',      'Első ride frekvencia, f_{r,F}',      'Hz',   'fF',   2.0,  5.5,  3.53,  0.8, 10.0,'%.2f', true); ...
        make_p('fR_ratio', 'Hátsó/első frekvenciaarány, f_R/f_F','-',    'rat',  0.80, 1.35, 1.12,  0.5, 2.0, '%.2f', true); ...
        make_p('zeta',     'Csillapítási tényező, \zeta',        '-',    'z',    0.15, 0.85, 0.35,  0.05,1.5, '%.2f', false); ...
        make_p('v_kmh',    'Haladási sebesség, v',               'km/h', 'v',    30,   120,  64.8,  10,  220, '%.1f', false); ...
        make_p('L',        'Tengelytáv, L',                      'm',    'L',    1.525,1.70, 1.54,  1.2, 2.5, '%.3f', false) ...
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

function r = eval_ride(p)
    r.Kw = linspace(10, 150, 200);
    Kr = (r.Kw .* p.Kt) ./ (r.Kw + p.Kt);
    r.fr = (1 / (2*pi)) * sqrt((Kr * 1000) / p.m1);
    r.fr_asymp = (1 / (2*pi)) * sqrt((p.Kt * 1000) / p.m1);

    r.t = linspace(0, 0.85, 400);
    dt = p.L / max(p.v_kmh / 3.6, 1.0);
    z  = min(0.98, p.zeta);
    wF = 2 * pi * p.f_F;
    wR = 2 * pi * (p.f_F * p.fR_ratio);
    wR_bad = 2 * pi * (p.f_F * 0.90);

    zF = exp(-z*wF*r.t) .* sin(wF*sqrt(1-z^2)*r.t);
    zR = zeros(size(r.t));
    zR_bad = zeros(size(r.t));
    idx = r.t >= dt;
    zR(idx)     = exp(-z*wR*(r.t(idx)-dt))     .* sin(wR*sqrt(1-z^2)*(r.t(idx)-dt));
    zR_bad(idx) = exp(-z*wR_bad*(r.t(idx)-dt)) .* sin(wR_bad*sqrt(1-z^2)*(r.t(idx)-dt));
    r.pitch     = zF - zR;
    r.pitch_bad = zF - zR_bad;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_ride(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_ride(ov.params);
        plot(ax1, r.Kw, r.fr, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.t*1000, r.pitch, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Ride frequency saturation
    plot(ax1, live.Kw, live.fr, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális (K_{tire}=%.0f N/mm, m_1=%.1f kg)', p.Kt, p.m1));
    yline(ax1, live.fr_asymp, ':', 'Color', S.navy, 'LineWidth', 1.3, ...
        'DisplayName', sprintf('Gumi aszimptota (%.2f Hz)', live.fr_asymp));
    xline(ax1, 35.03, '--', 'Color', S.red, 'LineWidth', 1.5, 'DisplayName', 'Alapmodell K_{w,F} = 35.0 N/mm');
    xlabel(ax1, 'Kerékmerevség, K_w [N/mm]', 'FontWeight', 'bold');
    ylabel(ax1, 'Ride sajátfrekvencia, f_r [Hz]', 'FontWeight', 'bold');
    title(ax1, 'a) Aszimptotikus ride frekvencia-telítődés', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax1, [1.2, max(8.5, live.fr_asymp + 0.8)]);
    legend(ax1, 'Location', 'southeast', 'FontSize', 8.0);

    % Subplot (b): Olley Flat Ride pitch decay
    plot(ax2, live.t*1000, live.pitch_bad, '--', 'Color', S.red, 'LineWidth', 1.7, ...
        'DisplayName', 'Referencia rossz arány (f_{r,R}/f_{r,F} = 0.90)');
    plot(ax2, live.t*1000, live.pitch, '-', 'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális (f_{r,R}/f_{r,F} = %.2f, v = %.0f km/h)', p.fR_ratio, p.v_kmh));
    yline(ax2, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    xlabel(ax2, 'Idő, t [ms]', 'FontWeight', 'bold');
    ylabel(ax2, 'Normalizált bólintás, (z_F - z_R) [-]', 'FontWeight', 'bold');
    title(ax2, 'b) Olley Flat Ride bólintás-lecsengés', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northeast', 'FontSize', 8.0);
end
