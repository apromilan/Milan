function varargout = V2_Fig07_01_RollCenter_Jacking_Tradeoff(varargin)
%V2_FIG07_01_ROLLCENTER_JACKING_TRADEOFF  Interaktív Roll Center h_RC kompromisszum (Geo Share, phi, jacking).
%   II. kötet, 7. fejezet (fig_v2_7_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 7.1. ábra';
    spec.filePrefix   = 'V2_Fig07_01_RC_Jacking_Tradeoff';
    spec.title        = 'Roll Center h_{RC} kompromisszum: Geo Share, \phi és jacking';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('h_cg',      'Súlypontmagasság, h_{CG}',             'mm',   'hCG', 220, 360, 285,  120, 500, '%.0f', true); ...
        make_p('K_phi_tot', 'Összes roll-merevség, K_{\phi,tot}',   'Nm/°', 'Kph', 250, 1200,420,  100, 3000,'%.0f', true); ...
        make_p('K_heave',   'Összes heave merevség, K_{heave,tot}', 'N/mm', 'Khv', 40,  220, 80,   15,  500, '%.0f', true); ...
        make_p('a_lat',     'Oldalgyorsulás, a_y',                  'g',    'ay',  1.0, 2.6, 1.80, 0.3, 3.5, '%.2f', true); ...
        make_p('m_s',       'Rugózott tömeg, m_s',                  'kg',   'ms',  170, 280, 225,  100, 400, '%.0f', false); ...
        make_p('T',         'Nyomtáv, T',                           'mm',   'T',   1050,1350,1200, 800, 1800,'%.0f', false) ...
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

function r = eval_rcj(p)
    r.h_rc = linspace(-10, 90, 200);
    ay = p.a_lat * 9.81;
    r.geo_share = max(0, r.h_rc / p.h_cg) * 100;
    M_roll = p.m_s * ay * (p.h_cg - r.h_rc) / 1000; % Nm
    r.phi_deg = M_roll / p.K_phi_tot;
    Fy_diff = (0.72 - 0.28) * p.m_s * ay; % asymmetric outer-inner lateral force
    F_jack  = Fy_diff * (r.h_rc / (p.T / 2));
    r.dz_jack = F_jack / p.K_heave; % mm (N / (N/mm))
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_rcj(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_rcj(ov.params);
        yyaxis(ax1, 'right');
        plot(ax1, r.h_rc, r.phi_deg, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
        plot(ax2, r.h_rc, r.dz_jack, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Geo Share & Roll angle
    yyaxis(ax1, 'left');
    plot(ax1, live.h_rc, live.geo_share, '-', 'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', 'Geometriai arány (Geo Share)');
    ylabel(ax1, 'Geometriai súlyátvitel arány [%]', 'Color', S.navy, 'FontWeight', 'bold');
    ax1.YColor = S.navy; ylim(ax1, [0 40]);

    yyaxis(ax1, 'right');
    plot(ax1, live.h_rc, live.phi_deg, '--', 'Color', S.amber, 'LineWidth', 2.2, ...
        'DisplayName', sprintf('Aktuális dőlésszög (%.1fg)', p.a_lat));
    ylabel(ax1, 'Karosszéria dőlésszög, \phi [°]', 'Color', S.amber, 'FontWeight', 'bold');
    ax1.YColor = S.amber;

    xregion(ax1, 20, 45, 'FaceColor', S.green, 'FaceAlpha', 0.12, 'DisplayName', 'FS optimum (20–45 mm)');
    xlabel(ax1, 'Roll Center magasság, h_{RC} [mm]', 'FontWeight', 'bold');
    title(ax1, 'a) Geometriai átvitel és dőlésszög', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [-10 90]);
    legend(ax1, 'Location', 'west', 'FontSize', 7.8);

    % Subplot (b): Jacking lift
    xregion(ax2, 20, 45, 'FaceColor', S.green, 'FaceAlpha', 0.12, 'DisplayName', 'FS célablak (20–45 mm)');
    plot(ax2, live.h_rc, live.dz_jack, '-', 'Color', S.red, 'LineWidth', 2.4, ...
        'DisplayName', 'Aktuális jacking emelkedés \Deltaz_{jack}');
    yline(ax2, 3.0, '--', 'Color', S.red, 'LineWidth', 1.4, 'DisplayName', 'Aero érzékenységi korlát (3 mm)');
    yline(ax2, 0, ':', 'Color', S.gray, 'HandleVisibility', 'off');
    xlabel(ax2, 'Roll Center magasság, h_{RC} [mm]', 'FontWeight', 'bold');
    ylabel(ax2, 'Karosszéria emelkedés, \Deltaz_{jack} [mm]', 'FontWeight', 'bold');
    title(ax2, 'b) Jacking-hatás és aero-stabilitási határ', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [-10 90]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.8);
end
