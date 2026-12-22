function varargout = V1_Fig08_01_QuarterCar_FRF_ARMS(varargin)
%V1_FIG08_01_QUARTERCAR_FRF_ARMS  Interaktív 2-DOF negyedautó FRF és A_RMS(zeta) optimum.
%   I. kötet, 8. fejezet (fig_8_1) — Valós Suspension 2027 negyedautó-egyenletek alapján.
%   Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    engineDir = fullfile(scriptDir, '..', '..', '..', '_interactive_engine');
    exportDir = fullfile(scriptDir, '..', 'plots');
    addpath(engineDir);

    spec = struct();
    spec.figId        = 'V1 — 8.1. ábra';
    spec.filePrefix   = 'V1_Fig08_01_QuarterCar_FRF_ARMS';
    spec.title        = '2-DOF negyedautó FRF és A_{RMS}(\zeta) optimum';
    spec.exportDir    = exportDir;
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Kw',    'Kerékmerevség, K_w',            'N/mm', 'Kw',   15,   100,   35.03, 1,   500, '%.2f', true); ...
        make_p('Kt',    'Gumiabroncs-merevség, K_{tire}','N/mm', 'Kt',   60,   160,  103.0,  10,  500, '%.1f', true); ...
        make_p('zeta',  'Relatív csillapítás, \zeta',    '-',    'z',    0.15, 1.80,  0.60,  0.05, 5.0,'%.2f', true); ...
        make_p('m1',    'Rugózott saroktömeg, m_1',      'kg',   'm1',   30,   90,    53.17, 5,   300, '%.2f', true); ...
        make_p('m2',    'Rugózatlan saroktömeg, m_2',    'kg',   'm2',   5,    20,    10.45, 1,   60,  '%.2f', false); ...
        make_p('f_max', 'Felső frekvenciahatár, f_{max}','Hz',   'fmax', 25,   80,    50.0,  15,  150, '%.0f', false) ...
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

function out = eval_quarter_car(p)
    Kw = p.Kw * 1000;   % N/m
    Kt = p.Kt * 1000;   % N/m
    m1 = p.m1;          % kg
    m2 = p.m2;          % kg
    z  = p.zeta;        % -

    % Ride & unsprung natural frequencies (series ride rate)
    Kr = (Kw * Kt) / (Kw + Kt);
    out.f_ride  = (1 / (2*pi)) * sqrt(Kr / m1);
    out.f_unspr = (1 / (2*pi)) * sqrt((Kw + Kt) / m2);

    % Frequency vector for Bode FRF
    out.f = linspace(0.2, p.f_max, 500);
    w = 2 * pi * out.f;
    cw = z * 2 * sqrt(Kw * m1);
    out.G = compute_G(Kw, Kt, m1, m2, cw, w);

    % U-shaped A_RMS(zeta) sweep
    out.zv = linspace(0.15, 2.0, 110);
    w_a = 2 * pi * linspace(0.1, p.f_max, 360);
    av = zeros(size(out.zv));
    for i = 1:numel(out.zv)
        ci = out.zv(i) * 2 * sqrt(Kw * m1);
        Ga = compute_G(Kw, Kt, m1, m2, ci, w_a);
        av(i) = sqrt(mean(Ga.^2));
    end
    out.av = av;
    [out.arms_min, idxMin] = min(av);
    out.zeta_opt = out.zv(idxMin);

    % Exact A_RMS at current live zeta
    Ga_live = compute_G(Kw, Kt, m1, m2, cw, w_a);
    out.arms_live = sqrt(mean(Ga_live.^2));
end

function G = compute_G(Kw, Kt, m1, m2, cw, w)
    A11 = Kw - m1 * w.^2 + 1j * w * cw;
    A22 = Kw + Kt - m2 * w.^2 + 1j * w * cw;
    A12 = -(Kw + 1j * w * cw);
    Hz2 = (A11 * Kt) ./ (A11 .* A22 - A12.^2);
    G   = abs(Kt * (Hz2 - 1)) / 1000; % N/mm
end

function draw_figure(axList, pLive, overlays, S)
    ax1 = axList(1);
    ax2 = axList(2);
    hold(ax1, 'on');
    hold(ax2, 'on');

    live = eval_quarter_car(pLive);

    % --- Draw pinned (+) overlays first so the live curve stays visually on top ---
    for k = 1:numel(overlays)
        ov  = overlays(k);
        res = eval_quarter_car(ov.params);

        plot(ax1, res.f, res.G, ov.lineStyle, ...
            'Color', ov.color, 'LineWidth', 1.8, ...
            'DisplayName', ov.tag);

        plot(ax2, res.zv, res.av, ov.lineStyle, ...
            'Color', ov.color, 'LineWidth', 1.8, ...
            'DisplayName', ov.tag);
        plot(ax2, ov.params.zeta, res.arms_live, 'o', ...
            'MarkerFaceColor', ov.color, 'MarkerEdgeColor', 'w', ...
            'MarkerSize', 6.5, 'HandleVisibility', 'off');
    end

    % --- Subplot (a): 2-DOF Quarter-Car FRF ---
    liveTag1 = sprintf('Aktuális (\\zeta=%.2f, A_{RMS}=%.1f N/mm)', pLive.zeta, live.arms_live);
    plot(ax1, live.f, live.G, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', liveTag1);

    % Reference vertical markers for live ride & unsprung frequencies
    xline(ax1, live.f_ride, ':', 'Color', S.green, 'LineWidth', 1.3, 'HandleVisibility', 'off');
    xline(ax1, live.f_unspr, ':', 'Color', S.red, 'LineWidth', 1.3, 'HandleVisibility', 'off');

    yMax1 = max(260, ceil(max(live.G) * 1.15 / 20) * 20);
    text(ax1, live.f_ride + 0.6, yMax1 * 0.90, sprintf('f_r = %.2f Hz', live.f_ride), ...
        'FontName', S.font, 'FontSize', 9, 'FontWeight', 'bold', 'Color', S.green);
    text(ax1, live.f_unspr + 0.6, yMax1 * 0.82, sprintf('f_u = %.1f Hz', live.f_unspr), ...
        'FontName', S.font, 'FontSize', 9, 'FontWeight', 'bold', 'Color', S.red);

    xlabel(ax1, 'Útgerjesztési frekvencia, f [Hz]', 'FontWeight', 'bold');
    ylabel(ax1, 'Dinamikus erőátvitel, |G_{F_z}(j\omega)| [N/mm]', 'FontWeight', 'bold');
    title(ax1, 'a) 2-DOF negyedautó átviteli függvény', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0, pLive.f_max]);
    ylim(ax1, [0, yMax1]);
    legend(ax1, 'Location', 'northeast', 'FontSize', 8.5, 'Box', 'on');

    % --- Subplot (b): U-shaped A_RMS(zeta) Optimum Curve ---
    plot(ax2, live.zv, live.av, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', 'Aktuális A_{RMS}(\zeta)');
    plot(ax2, live.zeta_opt, live.arms_min, 'o', ...
        'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8.5, ...
        'DisplayName', sprintf('Optimum: \\zeta_{opt}=%.2f (%.1f N/mm)', live.zeta_opt, live.arms_min));
    plot(ax2, pLive.zeta, live.arms_live, 's', ...
        'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'k', 'MarkerSize', 8, ...
        'DisplayName', sprintf('Aktuális pont: \\zeta=%.2f (%.1f N/mm)', pLive.zeta, live.arms_live));

    xlabel(ax2, 'Relatív csillapítási tényező, \zeta [-]', 'FontWeight', 'bold');
    ylabel(ax2, 'Tapadási mutató, A_{RMS} [N/mm]', 'FontWeight', 'bold');
    title(ax2, 'b) U-alakú A_{RMS}(\zeta) optimumgörbe', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0.15, max(2.0, pLive.zeta + 0.1)]);
    legend(ax2, 'Location', 'north', 'FontSize', 8.5, 'Box', 'on');
end
