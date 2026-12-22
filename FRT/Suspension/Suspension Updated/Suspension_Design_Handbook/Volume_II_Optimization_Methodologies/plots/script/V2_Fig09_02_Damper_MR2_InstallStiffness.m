function varargout = V2_Fig09_02_Damper_MR2_InstallStiffness(varargin)
%V2_FIG09_02_DAMPER_MR2_INSTALLSTIFFNESS  Interaktív MR^2 csillapítási skálázás és K_install HF-hatás.
%   II. kötet, 9. fejezet (fig_v2_9_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 9.2. ábra';
    spec.filePrefix   = 'V2_Fig09_02_Damper_MR2_Kinst';
    spec.title        = 'MR² csillapítási skálázás és bekötési merevség (K_{install}) HF-vesztesége';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('MR',      'Motion Ratio, MR = v_d / v_w',      '-',    'MR',   0.55, 1.40, 0.95, 0.3, 2.0,  '%.2f', true); ...
        make_p('c_ls',    'Low-Speed csillapítás, c_{LS}',     'Ns/m', 'cLS',  1500, 7500, 4200, 200, 15000,'%.0f', true); ...
        make_p('c_hs',    'High-Speed csillapítás, c_{HS}',    'Ns/m', 'cHS',  400,  3500, 1350, 100, 8000, '%.0f', false); ...
        make_p('v_knee',  'Damper térdpont, v_{d,knee}',       'mm/s', 'vk',   20,   120,  55.0, 5,   250,  '%.0f', false); ...
        make_p('K_inst',  'Bekötési merevség, K_{install}',    'N/mm', 'Kins', 30,   500,  150,  10,  2000, '%.0f', true); ...
        make_p('c_d_hf',  'HF referencia csillapítás, c_d',    'Ns/m', 'cd',   1000, 6500, 3500, 200, 15000,'%.0f', true) ...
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

function r = eval_dmr(p)
    r.vw = linspace(0, 0.40, 250);
    vk = p.v_knee / 1000;
    vd = p.MR * r.vw;
    Fd = (vd <= vk) .* (p.c_ls * vd) + (vd > vk) .* (p.c_ls * vk + p.c_hs * (vd - vk));
    r.Fw = p.MR * Fd;
    r.vk_w = (vk / p.MR) * 1000;
    r.Fk_w = p.MR * p.c_ls * vk;

    r.f = logspace(0, 2, 250);
    w = 2 * pi * r.f;
    Ki = p.K_inst * 1000; % N/m
    r.c_eff_pct = 100 ./ (1 + (w * p.c_d_hf / Ki).^2);
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_dmr(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_dmr(ov.params);
        plot(ax1, r.vw*1000, r.Fw, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        semilogx(ax2, r.f, r.c_eff_pct, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): MR^2 wheel-level damper force
    plot(ax1, live.vw*1000, live.Fw, '-', 'Color', S.navy, 'LineWidth', 2.5, ...
        'DisplayName', sprintf('Aktuális MR=%.2f (v_{w,knee}=%.0f mm/s)', p.MR, live.vk_w));
    plot(ax1, live.vk_w, live.Fk_w, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 8, ...
        'DisplayName', sprintf('Térdpont (%.0f mm/s, %.0f N)', live.vk_w, live.Fk_w));
    xlabel(ax1, 'Kerék függőleges sebesség, v_w [mm/s]', 'FontWeight', 'bold');
    ylabel(ax1, 'Kerékszintű csillapítóerő, F_{d,w} [N]', 'FontWeight', 'bold');
    title(ax1, 'a) MR² skálázás és a v_{w,knee} töréspont eltolódása', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0 400]);
    legend(ax1, 'Location', 'northwest', 'FontSize', 8.0);

    % Subplot (b): Maxwell series installation stiffness HF loss
    w = 2 * pi * live.f;
    semilogx(ax2, live.f, 100 ./ (1 + (w*p.c_d_hf / 400e3).^2), ':', 'Color', S.green, 'LineWidth', 1.5, 'DisplayName', 'Ref: Jó (400 N/mm)');
    semilogx(ax2, live.f, 100 ./ (1 + (w*p.c_d_hf /  60e3).^2), '--','Color', S.red,   'LineWidth', 1.5, 'DisplayName', 'Ref: Gyenge (60 N/mm)');
    semilogx(ax2, live.f, live.c_eff_pct, '-', 'Color', S.navy, 'LineWidth', 2.5, ...
        'DisplayName', sprintf('Aktuális (K_{inst}=%.0f N/mm, c_d=%.0f)', p.K_inst, p.c_d_hf));
    set(ax2, 'XScale', 'log');
    xline(ax2, 13, ':', 'Color', S.amber, 'LineWidth', 1.4, 'HandleVisibility', 'off');
    text(ax2, 14.5, 22, {'Kerék-hop', 'f_u \approx 13 Hz'}, 'Color', S.amber, 'FontSize', 8.2, 'FontWeight', 'bold');
    xlabel(ax2, 'Gerjesztési frekvencia, f [Hz]', 'FontWeight', 'bold');
    ylabel(ax2, 'Effektív csillapítás-megtartás, c_{eff}/c_d [%]', 'FontWeight', 'bold');
    title(ax2, 'b) Bekötési merevség (K_{install}) HF-vesztesége', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [1 100]); ylim(ax2, [0 105]);
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.8);
end
