function varargout = V1_Fig01_02_Track_Wheelbase_Tradeoff(varargin)
%V1_FIG01_02_TRACK_WHEELBASE_TRADEOFF  Interaktív nyomtáv (T) és tengelytáv (L) kompromisszum.
%   I. kötet, 1. fejezet (fig_1_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 1.2. ábra';
    spec.filePrefix   = 'V1_Fig01_02_Track_Wheelbase';
    spec.title        = 'Nyomtáv (T) és tengelytáv (L) kompromisszum';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('h_CG',      'Súlypontmagasság, h_{CG}',        'mm',  'hCG',  220,  360, 273.0, 100, 600, '%.1f', true); ...
        make_p('m_total',   'Össztömeg (pilótával), m_{tot}',  'kg',  'm',    190,  320, 254.5, 100, 500, '%.1f', true); ...
        make_p('a_lat',     'Referencia gyorsulás, a_{y/x}',   'g',   'a',    1.20, 2.50, 1.80, 0.5, 3.5, '%.2f', true); ...
        make_p('C_V',       'Gumi terhelésérzékenység, C_V',   '-',   'CV',   0.08, 0.28, 0.16, 0.02,0.50,'%.2f', true); ...
        make_p('delta_max', 'Max. kerékszög, \delta_{max}',    '°',   'del',  18,   34,  25.0,  10,  45,  '%.1f', false); ...
        make_p('T_ref',     'Referencia nyomtáv, T_{ref}',     'mm',  'Tref', 1080, 1320,1200,  900, 1500,'%.0f', false) ...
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

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1);
    ax2 = axList(2);
    hold(ax1, 'on');
    hold(ax2, 'on');

    T = linspace(1.05, 1.35, 150);     % m
    L = linspace(1.525, 1.650, 150);   % m
    h = p.h_CG / 1000;

    % --- Subplot (a): Track Width vs Tilt Angle & Grip Loss ---
    yyaxis(ax1, 'left');
    for k = 1:numel(overlays)
        ov = overlays(k); po = ov.params;
        th_ov = atand(T ./ (2 * (po.h_CG / 1000)));
        plot(ax1, T*1000, th_ov, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, ...
            'DisplayName', [ov.tag ' (\theta)']);
    end
    theta_tilt = atand(T ./ (2 * h));
    plot(ax1, T*1000, theta_tilt, '-', 'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', 'Aktuális \theta_{tilt} [°]');
    yline(ax1, 60, '--', 'Color', S.red, 'LineWidth', 1.5, 'DisplayName', 'FS szabályzat (60° Tilt)');
    ylabel(ax1, 'Statikus felborulási szög, \theta_{tilt} [°]', 'Color', S.navy, 'FontWeight', 'bold');
    ax1.YColor = S.navy;
    ylim(ax1, [54 74]);

    yyaxis(ax1, 'right');
    for k = 1:numel(overlays)
        ov = overlays(k); po = ov.params;
        dFz_ov = ((po.h_CG / 1000) ./ T) * po.a_lat;
        gl_ov  = (po.C_V * 100) * (dFz_ov).^2;
        plot(ax1, T*1000, gl_ov, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.4, 'HandleVisibility', 'off');
    end
    dFz_rel = (h ./ T) * p.a_lat;
    grip_loss_pct = (p.C_V * 100) * (dFz_rel).^2;
    plot(ax1, T*1000, grip_loss_pct, '-', 'Color', S.amber, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Tapadásveszteség (%.1fg) [%%]', p.a_lat));
    ylabel(ax1, 'Tengely tapadásveszteség [%]', 'Color', S.amber, 'FontWeight', 'bold');
    ax1.YColor = S.amber;

    xline(ax1, p.T_ref, ':', 'Color', S.green, 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Referencia T = %.0f mm', p.T_ref));
    xlabel(ax1, 'Nyomtáv, T [mm]', 'FontWeight', 'bold');
    title(ax1, 'a) Nyomtáv (T) hatása a Tilt Test-re és tapadásveszteségre', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.0);

    % --- Subplot (b): Wheelbase vs Braking Load Transfer & Min Turning Radius ---
    yyaxis(ax2, 'left');
    for k = 1:numel(overlays)
        ov = overlays(k); po = ov.params;
        dFx_ov = po.m_total * po.a_lat * 9.81 * (po.h_CG / 1000) ./ L;
        plot(ax2, L*1000, dFx_ov, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, ...
            'DisplayName', [ov.tag ' (\DeltaF_z)']);
    end
    dFz_x = p.m_total * p.a_lat * 9.81 * h ./ L;
    plot(ax2, L*1000, dFz_x, '-', 'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Hosszirányú \\DeltaF_{z,x} (%.1fg fék) [N]', p.a_lat));
    ylabel(ax2, 'Hosszirányú terhelésátadás, \DeltaF_{z,x} [N]', 'Color', S.navy, 'FontWeight', 'bold');
    ax2.YColor = S.navy;

    yyaxis(ax2, 'right');
    for k = 1:numel(overlays)
        ov = overlays(k); po = ov.params;
        Rt_ov = L ./ tand(po.delta_max) + (po.T_ref / 2000);
        plot(ax2, L*1000, Rt_ov, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.4, 'HandleVisibility', 'off');
    end
    R_turn = L ./ tand(p.delta_max) + (p.T_ref / 2000);
    plot(ax2, L*1000, R_turn, '-', 'Color', S.red, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Min. fordulósugár (\\delta=%.0f°) [m]', p.delta_max));
    ylabel(ax2, 'Minimális külső fordulósugár [m]', 'Color', S.red, 'FontWeight', 'bold');
    ax2.YColor = S.red;

    xline(ax2, 1540, ':', 'Color', S.green, 'LineWidth', 1.8, 'DisplayName', 'Alapmodell (L = 1540 mm)');
    xline(ax2, 1525, '--', 'Color', S.slate, 'LineWidth', 1.3, 'DisplayName', 'FSG minimum (1525 mm)');
    xlabel(ax2, 'Tengelytáv, L [mm]', 'FontWeight', 'bold');
    title(ax2, 'b) Tengelytáv (L) hatása fékezésre és fordulókörre', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.0);
end
