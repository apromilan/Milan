function varargout = V1_Fig04_04_ARMS_vs_AeroSquat_Pareto(varargin)
%V1_FIG04_04_ARMS_VS_AEROSQUAT_PARETO  Interaktív A_RMS vs. Aero squat Pareto-kompromisszum.
%   I. kötet, 4. fejezet (fig_4_4) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 4.4. ábra';
    spec.filePrefix   = 'V1_Fig04_04_ARMS_AeroSquat_Pareto';
    spec.title        = 'Mechanikai tapadás (A_{RMS}) vs. Aero squat Pareto-görbe';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 1];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Khv',  'Z-bar / 3. heave rugó, K_{heave,3}', 'N/mm', 'Khv',  10,   140,  65.0,  0,   300, '%.0f', true); ...
        make_p('zeta', 'Csillapítási tényező, \zeta',        '-',    'z',    0.25, 1.20, 0.60,  0.1, 2.5, '%.2f', true); ...
        make_p('Kt',   'Gumiabroncs-merevség, K_{tire}',     'N/mm', 'Kt',   65,   155,  103.0, 20,  300, '%.1f', true); ...
        make_p('CLA',  'Leszorítófelület, C_LA',             'm²',   'CLA',  2.0,  7.0,  5.0,   0.5, 12.0,'%.2f', true); ...
        make_p('m1',   'Rugózott saroktömeg, m_1',           'kg',   'm1',   35,   80,   53.17, 10,  200, '%.1f', false); ...
        make_p('m2',   'Rugózatlan saroktömeg, m_2',         'kg',   'm2',   6,    18,   10.45, 2,   40,  '%.2f', false) ...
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

function r = eval_pareto(p)
    Ks_vec = linspace(120, 450, 28); % lbs/in
    valtoszam = 175.128;
    Kt = p.Kt * 1000;
    Fa_F = 0.5 * 1.2 * p.CLA * (120/3.6)^2 * 0.50;
    w_f = 2 * pi * linspace(0.1, 50, 350);

    r.arms_2s = zeros(size(Ks_vec));
    r.drop_2s = zeros(size(Ks_vec));
    r.drop_3s = zeros(size(Ks_vec));

    for i = 1:numel(Ks_vec)
        Kw = Ks_vec(i) * valtoszam;
        cw = p.zeta * 2 * sqrt(Kw * p.m1);
        A11 = Kw - p.m1 * w_f.^2 + 1j * w_f * cw;
        A22 = Kw + Kt - p.m2 * w_f.^2 + 1j * w_f * cw;
        A12 = -(Kw + 1j * w_f * cw);
        G = abs(Kt * ((A11 * Kt) ./ (A11 .* A22 - A12.^2) - 1)) / 1000;
        r.arms_2s(i) = sqrt(mean(G.^2));
        r.drop_2s(i) = (Fa_F / (2 * Kw) + Fa_F / (2 * Kt)) * 1000;
        r.drop_3s(i) = (Fa_F / (2 * Kw + p.Khv * 1000) + Fa_F / (2 * Kt)) * 1000;
    end
    r.arms_3s = r.arms_2s;
end

function draw_figure(axList, p, overlays, S)
    ax = axList(1);
    hold(ax, 'on');

    live = eval_pareto(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_pareto(ov.params);
        plot(ax, r.drop_3s, r.arms_3s, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.8, ...
            'DisplayName', [ov.tag ' (3-rugós)']);
        plot(ax, r.drop_2s, r.arms_2s, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.2, ...
            'HandleVisibility', 'off');
    end

    plot(ax, live.drop_2s, live.arms_2s, '-o', 'Color', S.red, 'MarkerSize', 4.5, 'LineWidth', 2.3, ...
        'DisplayName', '2-rugós hagyományos (K_s = 120→450 lbs/in)');
    plot(ax, live.drop_3s, live.arms_3s, '-s', 'Color', S.green, 'MarkerSize', 4.5, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális 3-rugós / Z-bar (+%.0f N/mm heave)', p.Khv));
    xline(ax, 20, '--', 'Color', S.slate, 'LineWidth', 1.5, 'DisplayName', 'H_{min} = 10 mm korlát (\Deltah = 20 mm)');

    xlabel(ax, 'Aerodinamikai süllyedés 120 km/h-nál, \Deltah_{aero,F} [mm]', 'FontWeight', 'bold');
    ylabel(ax, 'Mechanikai tapadási mutató, A_{RMS,F} [N/mm]', 'FontWeight', 'bold');
    title(ax, 'Mechanikai tapadás (A_{RMS}) vs. aerodinamikai platformstabilitás Pareto-görbe', ...
        'FontWeight', 'bold', 'Color', S.navy);
    legend(ax, 'Location', 'northeast', 'FontSize', 8.5);
end
