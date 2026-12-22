function varargout = V2_Fig05_01_ChassisKnee_ComplianceBudget(varargin)
%V2_FIG05_01_CHASSISKNEE_COMPLIANCEBUDGET  Interaktív vázmerevség-töréspont és soros Compliance Budget.
%   II. kötet, 5. fejezet (fig_v2_5_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 5.1. ábra';
    spec.filePrefix   = 'V2_Fig05_01_ChassisKnee_Budget';
    spec.title        = 'Vázmerevség töréspontja (Knee) és soros Compliance Budget (\eta_{stiff})';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Kf',         'Első tengely roll-merevség, K_{\phi,F}', 'Nm/°', 'Kf',  150, 900, 400, 50, 2000,'%.0f', true); ...
        make_p('Kr',         'Hátsó tengely roll-merevség, K_{\phi,R}','Nm/°', 'Kr',  100, 800, 250, 50, 2000,'%.0f', true); ...
        make_p('wF',         'Első tömegeloszlás, w_F',                '-',    'wF',  0.40,0.58,0.48,0.2,0.8, '%.2f', true); ...
        make_p('eta_target', 'Cél átviteli hatásfok, \eta_{stiff,cél}','%',    'eta', 70,  95,  85.0,50, 99,  '%.0f', true) ...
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

function r = eval_knee(p)
    r.ratio = linspace(0.4, 15, 200);
    Ktot = p.Kf + p.Kr;
    Kch  = r.ratio * Ktot;
    lltd_rig = p.Kf / Ktot;
    denom_rg = lltd_rig - p.wF;
    if abs(denom_rg) < 1e-4
        denom_rg = 1e-4;
    end
    Tch = (p.wF / p.Kf - (1 - p.wF) / p.Kr) ./ (1./Kch + 1/p.Kf + 1/p.Kr);
    lltd_eff = p.wF - Tch;
    r.auth  = 100 * (lltd_eff - p.wF) / denom_rg;
    r.dauth = gradient(r.auth, Kch / 1000);

    r.r_inst = linspace(1, 12, 150);
    r.eta_st = 100 * r.r_inst ./ (r.r_inst + 1);
    r.r_req  = p.eta_target / max(100 - p.eta_target, 1e-3);
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_knee(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_knee(ov.params);
        yyaxis(ax1, 'left');
        plot(ax1, r.ratio, r.auth, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.r_req, ov.params.eta_target, 'd', 'MarkerFaceColor', ov.color, 'MarkerEdgeColor', 'k', ...
            'MarkerSize', 8, 'DisplayName', ov.tag);
    end

    % Subplot (a): Diminishing-returns knee
    yyaxis(ax1, 'left');
    patch(ax1, [3 5 5 3], [55 55 102 102], S.green, 'FaceAlpha', 0.13, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    plot(ax1, live.ratio, live.auth, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', 'Aktuális LLTD hangolhatóság A_{LLTD} [%]');
    ylabel(ax1, 'Hangolhatóság, A_{LLTD} [%]', 'Color', S.navy, 'FontWeight', 'bold');
    ax1.YColor = S.navy; ylim(ax1, [55 102]);

    yyaxis(ax1, 'right');
    plot(ax1, live.ratio, live.dauth, '--', 'Color', S.red, 'LineWidth', 1.9, ...
        'DisplayName', 'Határhaszon [%/1000 Nm/°]');
    ylabel(ax1, 'Határhaszon [%/1000 Nm/°]', 'Color', S.red, 'FontWeight', 'bold');
    ax1.YColor = S.red;

    xlabel(ax1, 'Vázmerevség-arány, K_{ch} / K_{\phi,tot} [-]', 'FontWeight', 'bold');
    title(ax1, 'a) Csökkenő hozadék töréspontja (3–5× Knee)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'east', 'FontSize', 7.8);

    % Subplot (b): Series Compliance Budget
    plot(ax2, live.r_inst, live.eta_st, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', '\eta_{stiff} = K_{inst}/(K_{inst}+K_w)');
    yline(ax2, p.eta_target, '--', 'Color', S.green, 'LineWidth', 1.6, ...
        'DisplayName', sprintf('Cél: \\eta \\geq %.0f%% (K_{inst} \\geq %.1f K_w)', p.eta_target, live.r_req));
    plot(ax2, 88.9/40, 68.97, 'o', 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'k', 'MarkerSize', 8, ...
        'DisplayName', 'Egyenlő tömeg (69.0%)');
    plot(ax2, 93.4/40, 70.02, 's', 'MarkerFaceColor', S.red,   'MarkerEdgeColor', 'w', 'MarkerSize', 8, ...
        'DisplayName', 'Lagrange m_i^* \propto c_i^{-1/2} (+5.1% K_{inst})');
    plot(ax2, min(12, live.r_req), p.eta_target, 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 11, ...
        'DisplayName', 'Aktuális célpont');
    xlabel(ax2, 'Beépítési merevségarány, K_{install} / K_w [-]', 'FontWeight', 'bold');
    ylabel(ax2, 'Átviteli hatásfok, \eta_{stiff} [%]', 'FontWeight', 'bold');
    title(ax2, 'b) Soros Compliance Budget és \eta_{stiff}', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [45 98]);
    legend(ax2, 'Location', 'southeast', 'FontSize', 7.6);
end
