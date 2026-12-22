function varargout = V1_Fig05_02_RollStiffness_SeriesTire(varargin)
%V1_FIG05_02_ROLLSTIFFNESS_SERIESTIRE  Interaktív soros roll-merevségi lánc és túlélési hatásfok.
%   I. kötet, 5. fejezet (fig_5_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 5.2. ábra';
    spec.filePrefix   = 'V1_Fig05_02_RollStiff_SeriesTire';
    spec.title        = 'Soros roll-merevségi lánc (gumiabroncs + bekötés)';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Kt',        'Gumiabroncs-merevség, K_{tire}',        'N/mm', 'Kt',   65,  160, 103.0, 20,  350, '%.1f', true); ...
        make_p('T_F',       'Nyomtáv, T',                            'm',    'T',    1.05,1.35,1.20,  0.8, 1.8, '%.2f', true); ...
        make_p('K_susp_op', 'Munkapont K_{\phi,susp}',               'Nm/°', 'Ksp',  200, 1800,748,   50,  4000,'%.0f', true); ...
        make_p('K_struct',  'Szerkezeti (rocker+váz) K_{\phi,str}',  'Nm/°', 'Kstr', 1500,9000,4500,  500, 50000,'%.0f',true) ...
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

function r = eval_roll(p)
    r.K_susp = linspace(100, 2500, 220);
    r.K_tire_phi = 0.5 * (p.Kt * 1000) * (p.T_F^2) * (pi / 180); % Nm/deg
    r.K_ax_tire  = (r.K_susp .* r.K_tire_phi) ./ (r.K_susp + r.K_tire_phi);
    r.K_ax_all   = 1 ./ (1./r.K_susp + 1/r.K_tire_phi + 1/p.K_struct);
    r.eta_tire   = 100 * r.K_ax_tire ./ r.K_susp;
    r.eta_all    = 100 * r.K_ax_all  ./ r.K_susp;

    r.K_op_tire = (p.K_susp_op * r.K_tire_phi) / (p.K_susp_op + r.K_tire_phi);
    r.K_op_all  = 1 / (1/p.K_susp_op + 1/r.K_tire_phi + 1/p.K_struct);
    r.eta_op    = 100 * r.K_op_all / p.K_susp_op;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_roll(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_roll(ov.params);
        plot(ax1, r.K_susp, r.K_ax_all, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.K_susp, r.eta_all,  ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): K_phi,ax vs K_phi,susp
    plot(ax1, live.K_susp, live.K_susp, ':', 'Color', S.slate, 'LineWidth', 1.4, ...
        'DisplayName', 'Merev gumiabroncs (K_{\phi,ax} = K_{\phi,susp})');
    plot(ax1, live.K_susp, live.K_ax_tire, '--', 'Color', S.blue, 'LineWidth', 1.8, ...
        'DisplayName', 'Soros gumiabronccsal');
    plot(ax1, live.K_susp, live.K_ax_all, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', 'Aktuális (gumi + szerkezeti compliance)');
    yline(ax1, live.K_tire_phi, '--', 'Color', S.red, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('Gumi plafon K_{\\phi,tire} = %.0f Nm/°', live.K_tire_phi));
    plot(ax1, p.K_susp_op, live.K_op_all, 'o', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8.5, ...
        'DisplayName', sprintf('Munkapont (%.0f → %.0f Nm/°)', p.K_susp_op, live.K_op_all));
    xlabel(ax1, 'Felfüggesztés roll-merevség, K_{\phi,susp} [Nm/°]', 'FontWeight', 'bold');
    ylabel(ax1, 'Eredő tengely roll-merevség, K_{\phi,ax} [Nm/°]', 'FontWeight', 'bold');
    title(ax1, 'a) Soros gumiabroncs és szerkezeti roll-merevségi plafon', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax1, [0, max(1500, live.K_tire_phi * 1.15)]);
    legend(ax1, 'Location', 'southeast', 'FontSize', 7.8);

    % Subplot (b): Roll-stiffness survival efficiency (%)
    plot(ax2, live.K_susp, live.eta_tire, '--', 'Color', S.blue, 'LineWidth', 1.8, ...
        'DisplayName', 'Csak gumiabroncs-hatásfok \eta_{tire} [%]');
    plot(ax2, live.K_susp, live.eta_all, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', 'Aktuális teljes hatásfok \eta_{tot} [%]');
    plot(ax2, p.K_susp_op, live.eta_op, 'o', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8.5, ...
        'DisplayName', sprintf('Munkapont: %.1f%% túlélés', live.eta_op));
    yline(ax2, 50, ':', 'Color', S.red, 'LineWidth', 1.3, 'DisplayName', '50% töréspont (K_{susp} = K_{soros})');
    xlabel(ax2, 'Felfüggesztés roll-merevség, K_{\phi,susp} [Nm/°]', 'FontWeight', 'bold');
    ylabel(ax2, 'Roll-merevség átviteli hatásfok, K_{\phi,ax}/K_{\phi,susp} [%]', 'FontWeight', 'bold');
    title(ax2, 'b) Soros compliance-veszteség növekedése', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [20 100]);
    legend(ax2, 'Location', 'northeast', 'FontSize', 8.0);
end
