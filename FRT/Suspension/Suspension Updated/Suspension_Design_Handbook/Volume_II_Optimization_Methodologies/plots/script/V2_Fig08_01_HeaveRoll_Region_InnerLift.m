function varargout = V2_Fig08_01_HeaveRoll_Region_InnerLift(varargin)
%V2_FIG08_01_HEAVEROLL_REGION_INNERLIFT  Interaktív (K_heave, K_phi) tér és belső kerék talajnyomás.
%   II. kötet, 8. fejezet (fig_v2_8_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 8.1. ábra';
    spec.filePrefix   = 'V2_Fig08_01_HeaveRoll_InnerLift';
    spec.title        = '(K_{heave}, K_\phi) tervezési tér és belső kerék elemelkedése kerékvetőn';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('T',          'Nyomtáv, T',                           'm',    'T',    1.05, 1.35, 1.20, 0.8, 1.8, '%.2f', true); ...
        make_p('Kw',         'Sarok kerékmerevség, K_w',             'N/mm', 'Kw',   18,   70,   32.0, 5,   200, '%.1f', true); ...
        make_p('Fz_in_base', 'Belső kerék alap terhelése, F_{z,in}', 'N',    'Fzin', 120,  420,  240,  40,  900, '%.0f', true); ...
        make_p('dz_bump',    'Kerékvető magassága, \Deltaz_{bump}',  'mm',   'dzB',  5.0,  30.0, 15.0, 1,   60,  '%.1f', true) ...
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

function r = eval_hr(p)
    r.Kh = linspace(20, 120, 150);
    r.Kphi_noARB = 0.25 * (r.Kh * 1000) * (p.T^2) * (pi / 180);

    r.karb_rat = linspace(0, 1.8, 140);
    r.Fz_coupled = max(0, p.Fz_in_base - (r.karb_rat * p.Kw) * (p.dz_bump * 0.45));
    r.Fz_decoup  = max(0, p.Fz_in_base - 0.15 * p.Kw * p.dz_bump) * ones(size(r.karb_rat));
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_hr(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_hr(ov.params);
        plot(ax1, r.Kh,       r.Kphi_noARB, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.karb_rat, r.Fz_coupled, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): (K_heave, K_phi) space
    fill(ax1, [live.Kh fliplr(live.Kh)], [live.Kphi_noARB 500*ones(size(live.Kh))], S.blue, ...
        'FaceAlpha', 0.12, 'EdgeColor', 'none', 'DisplayName', 'ARB-vel elérhető zóna');
    fill(ax1, [live.Kh fliplr(live.Kh)], [zeros(size(live.Kh)) fliplr(live.Kphi_noARB)], S.amber, ...
        'FaceAlpha', 0.12, 'EdgeColor', 'none', 'DisplayName', 'Csak Decoupled (K_{roll} < K_{heave})');
    plot(ax1, live.Kh, live.Kphi_noARB, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális ARB=0 határ (T=%.2f m)', p.T));
    plot(ax1, 92, 230, 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 12, ...
        'DisplayName', 'Aero Decoupled optimum');
    plot(ax1, 56, 260, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 8.5, ...
        'DisplayName', 'Klasszikus + kemény ARB');
    xlabel(ax1, 'Tengely Heave merevség, K_{heave} [N/mm]', 'FontWeight', 'bold');
    ylabel(ax1, 'Tengely dőlésmerevség, K_\phi [Nm/°]', 'FontWeight', 'bold');
    title(ax1, 'a) Elérhető (K_{heave}, K_\phi) tervezési tér', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [20 120]); ylim(ax1, [50 480]);
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.6);

    % Subplot (b): Inner wheel load over curb
    plot(ax2, live.karb_rat, live.Fz_coupled, '-', 'Color', S.red, 'LineWidth', 2.4, ...
        'DisplayName', 'Aktuális konvencionális ARB (csatolt)');
    plot(ax2, live.karb_rat, live.Fz_decoup, '--', 'Color', S.green, 'LineWidth', 2.2, ...
        'DisplayName', 'Szétválasztott (Decoupled) rendszer');
    yline(ax2, 50, ':', 'Color', S.amber, 'LineWidth', 1.4, 'DisplayName', 'Tapadásvesztési küszöb (50 N)');
    idx_lift = find(live.Fz_coupled <= 0, 1, 'first');
    if ~isempty(idx_lift)
        xline(ax2, live.karb_rat(idx_lift), '-.', 'Color', S.red, 'LineWidth', 1.3, 'HandleVisibility', 'off');
        text(ax2, live.karb_rat(idx_lift) - 0.04, max(live.Fz_coupled)*0.82, {'Belső kerék', 'elemelkedés!'}, ...
            'Color', S.red, 'FontSize', 8.2, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    end
    xlabel(ax2, 'ARB / Rugó merevségarány, K_{ARB} / K_w [-]', 'FontWeight', 'bold');
    ylabel(ax2, 'Belső kerék talajterhelés, F_{z,in} [N]', 'FontWeight', 'bold');
    title(ax2, sprintf('b) Belső kerék terhelése %.0f mm-es kerékvetőn', p.dz_bump), 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 1.8]); ylim(ax2, [0, max(270, p.Fz_in_base + 30)]);
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.8);
end
