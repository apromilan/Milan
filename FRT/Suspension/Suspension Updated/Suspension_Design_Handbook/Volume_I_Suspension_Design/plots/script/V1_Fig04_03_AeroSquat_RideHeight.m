function varargout = V1_Fig04_03_AeroSquat_RideHeight(varargin)
%V1_FIG04_03_AEROSQUAT_RIDEHEIGHT  Interaktív aero squat 0-120 km/h és Z-bar platformkontroll.
%   I. kötet, 4. fejezet (fig_4_3) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 4.3. ábra';
    spec.filePrefix   = 'V1_Fig04_03_AeroSquat_Zbar';
    spec.title        = 'Aerodinamikai süllyedés (0–120 km/h) és Z-bar kontroll';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Kw',       'Első kerékmerevség, K_w',         'N/mm', 'Kw',   18,   85,   35.03, 5,   250, '%.2f', true); ...
        make_p('Khv',      'Z-bar / Heave rugó, K_{heave,3}', 'N/mm', 'Khv',  0,    150,  60.0,  0,   400, '%.0f', true); ...
        make_p('Kt',       'Gumiabroncs-merevség, K_{tire}',  'N/mm', 'Kt',   60,   160,  103.0, 20,  400, '%.1f', true); ...
        make_p('CLA',      'Leszorítófelület, C_LA',          'm²',   'CLA',  1.5,  7.5,  5.0,   0.0, 12.0,'%.2f', true); ...
        make_p('aero_F',   'Első aero-hányad, CoP_F',         '%',    'aF',   35,   65,   50.0,  10,  90,  '%.1f', false); ...
        make_p('h_stat',   'Statikus hasmagasság, h_{0,F}',   'mm',   'h0',   20,   45,   30.0,  10,  80,  '%.1f', false) ...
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

function r = eval_squat(p)
    r.v_kmh = linspace(0, 120, 150);
    v = r.v_kmh / 3.6;
    Fa_F = 0.5 * 1.2 * p.CLA * (v.^2) * (p.aero_F / 100); % N
    r.xs_0 = Fa_F / (2 * p.Kw);               % mm (2-spring, no Z-bar)
    r.xs_z = Fa_F / (2 * p.Kw + p.Khv);       % mm (with Z-bar/heave)
    r.xt   = Fa_F / (2 * p.Kt);               % mm (tire compression)
    r.tot0 = r.xs_0 + r.xt;
    r.totz = r.xs_z + r.xt;
    r.h_0  = p.h_stat - r.tot0;
    r.h_z  = p.h_stat - r.totz;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_squat(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_squat(ov.params);
        plot(ax1, r.v_kmh, r.tot0, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.v_kmh, r.h_z,  ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.8, 'DisplayName', ov.tag);
    end

    % Subplot (a): Squat breakdown (2-spring)
    area(ax1, live.v_kmh, live.tot0, 'FaceColor', S.red, 'FaceAlpha', 0.20, 'EdgeColor', S.red, ...
        'LineWidth', 2.1, 'DisplayName', 'Teljes süllyedés (x_{susp} + x_{tire})');
    area(ax1, live.v_kmh, live.xs_0, 'FaceColor', S.navy, 'FaceAlpha', 0.28, 'EdgeColor', S.navy, ...
        'LineWidth', 1.9, 'DisplayName', 'Felfüggesztés (x_{susp})');
    plot(ax1, live.v_kmh, live.xt, '--', 'Color', S.amber, 'LineWidth', 2.0, ...
        'DisplayName', 'Gumiabroncs squat (x_{tire})');
    yline(ax1, p.h_stat - 10, ':', 'Color', S.red, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('H_{min}=10 mm korlát (\\Deltah=%.0f mm)', p.h_stat - 10));
    xlabel(ax1, 'Sebesség, v [km/h]', 'FontWeight', 'bold');
    ylabel(ax1, 'Aerodinamikai süllyedés, \Deltah_{aero,F} [mm]', 'FontWeight', 'bold');
    title(ax1, 'a) Aero squat bontása (2-rugós, Z-bar nélkül)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northwest', 'FontSize', 8.0);

    % Subplot (b): Dynamic ride height (no Z-bar vs with Z-bar)
    plot(ax2, live.v_kmh, live.h_0, '-', 'Color', S.red, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('2-rugós alap (K_{heave}=%.0f N/mm)', 2*p.Kw));
    plot(ax2, live.v_kmh, live.h_z, '-', 'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális Z-barral (K_{heave}=%.0f N/mm)', 2*p.Kw + p.Khv));
    yline(ax2, 10, '--', 'Color', 'k', 'LineWidth', 1.6, 'DisplayName', 'Biztonsági határ H_{min} = 10 mm');
    xlabel(ax2, 'Sebesség, v [km/h]', 'FontWeight', 'bold');
    ylabel(ax2, 'Dinamikus első hasmagasság, h_{ride,F} [mm]', 'FontWeight', 'bold');
    title(ax2, 'b) Dinamikus hasmagasság: Z-bar platformkontroll', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [min(-4, min(live.h_0)-2), p.h_stat + 4]);
    legend(ax2, 'Location', 'southwest', 'FontSize', 8.2);
end
