function varargout = V1_Fig08_02_DamperFV_SlalomTransient(varargin)
%V1_FIG08_02_DAMPERFV_SLALOMTRANSIENT  Interaktív 4-utas damper F(v) és szlalom tranziens válasz.
%   I. kötet, 8. fejezet (fig_8_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 8.2. ábra';
    spec.filePrefix   = 'V1_Fig08_02_DamperFV_Slalom';
    spec.title        = '4-utas damper F(v) és FSG szlalom tranziens válasz';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('c_LSR',     'Low-Speed húzó, c_{LSR}',           'Ns/m', 'LSR',  1000, 7000, 3900, 200, 15000,'%.0f', true); ...
        make_p('c_LSC',     'Low-Speed nyomó, c_{LSC}',          'Ns/m', 'LSC',  800,  6000, 2900, 200, 15000,'%.0f', true); ...
        make_p('c_HSR',     'High-Speed húzó, c_{HSR}',          'Ns/m', 'HSR',  400,  3500, 1400, 100, 8000, '%.0f', false); ...
        make_p('c_HSC',     'High-Speed nyomó, c_{HSC}',         'Ns/m', 'HSC',  400,  3500, 1200, 100, 8000, '%.0f', false); ...
        make_p('v_knee',    'Térdpont sebesség, v_{knee}',       'mm/s', 'vk',   20,   120,  50.0, 5,   250,  '%.0f', false); ...
        make_p('f_sl',      'Szlalom frekvencia, f_{sl}',        'Hz',   'fsl',  0.40, 1.80, 0.833,0.1, 4.0,  '%.3f', true); ...
        make_p('f_roll',    'Roll sajátfrekvencia, f_{roll}',    'Hz',   'fR',   3.5,  12.0, 6.94, 1.5, 20.0, '%.2f', false); ...
        make_p('zeta_roll', 'Roll csillapítási tényező, \zeta_r','-',    'zr',   0.25, 1.60, 0.949,0.05,3.0,  '%.3f', true); ...
        make_p('g_s',       'Azonnali (NSM+Geo) hányad, g_s',    '-',    'gs',   0.05, 0.55, 0.268,0.0, 0.90, '%.3f', false) ...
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

function r = eval_damper(p)
    v_pos = linspace(0, 0.25, 120); % m/s
    vk = p.v_knee / 1000;
    F_reb = (v_pos <= vk) .* (p.c_LSR * v_pos) + (v_pos > vk) .* (p.c_LSR * vk + p.c_HSR * (v_pos - vk));
    F_cmp = (v_pos <= vk) .* (p.c_LSC * v_pos) + (v_pos > vk) .* (p.c_LSC * vk + p.c_HSC * (v_pos - vk));
    r.vd_mm = [-fliplr(v_pos), v_pos] * 1000;
    r.Fd    = [-fliplr(F_cmp), F_reb];

    r.t = linspace(0, 2.4, 500);
    w = 2 * pi * p.f_sl;
    r.M_in = sin(w * r.t);
    rat = p.f_sl / p.f_roll;
    z   = p.zeta_roll;
    gs  = p.g_s;
    H_c   = gs + (1 - gs) * (1 + 2j*z*rat) / (1 - rat^2 + 2j*z*rat);
    H_noc = gs + (1 - gs) * (1)            / (1 - rat^2 + 2j*z*rat);
    r.y_c    = abs(H_c)   * sin(w * r.t + angle(H_c));
    r.y_noc  = abs(H_noc) * sin(w * r.t + angle(H_noc));
    r.lag_c   = -rad2deg(angle(H_c));
    r.lag_noc = -rad2deg(angle(H_noc));
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_damper(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_damper(ov.params);
        plot(ax1, r.vd_mm, r.Fd,  ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.t,     r.y_c, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): 4-way bilinear damper F(v)
    plot(ax1, live.vd_mm, live.Fd, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális (LSR=%.0f, LSC=%.0f Ns/m)', p.c_LSR, p.c_LSC));
    xline(ax1, 0, 'Color', S.slate, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    yline(ax1, 0, 'Color', S.slate, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    xline(ax1,  p.v_knee, ':', 'Color', S.amber, 'LineWidth', 1.3, 'DisplayName', sprintf('Térdpont (±%.0f mm/s)', p.v_knee));
    xline(ax1, -p.v_knee, ':', 'Color', S.amber, 'LineWidth', 1.3, 'HandleVisibility', 'off');
    xlabel(ax1, 'Dugattyúsebesség, v_d [mm/s] (- nyomó, + húzó)', 'FontWeight', 'bold');
    ylabel(ax1, 'Csillapítóerő, F_d [N]', 'FontWeight', 'bold');
    title(ax1, 'a) 4-utas bilineáris damper karakterisztika', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northwest', 'FontSize', 8.0);

    % Subplot (b): Slalom transient roll-moment transfer
    plot(ax2, live.t, live.M_in, '--', 'Color', S.slate, 'LineWidth', 1.4, ...
        'DisplayName', sprintf('Gerjesztés M_{roll}(t) (f_{sl} = %.2f Hz)', p.f_sl));
    plot(ax2, live.t, live.y_c, '-', 'Color', S.green, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Aktuális valós H_{tot} (\\phi_{lag} = %.2f°)', live.lag_c));
    plot(ax2, live.t, live.y_noc, '-.', 'Color', S.red, 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Csillapító-nyomaték nélkül (\\phi_{lag} = %.1f°)', live.lag_noc));
    xlabel(ax2, 'Idő, t [s]', 'FontWeight', 'bold');
    ylabel(ax2, 'Normalizált terhelésátadás [-]', 'FontWeight', 'bold');
    title(ax2, 'b) FSG szlalom tranziens válasz', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 1, 'FontSize', 8.0);
end
