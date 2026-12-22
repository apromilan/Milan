function varargout = V2_Fig09_03_ModalDamping_Space_Pareto(varargin)
%V2_FIG09_03_MODALDAMPING_SPACE_PARETO  Interaktív modális csillapítási tér és architektúra Pareto-front.
%   II. kötet, 9. fejezet (fig_v2_9_3) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 9.3. ábra';
    spec.filePrefix   = 'V2_Fig09_03_ModalDamp_Pareto';
    spec.title        = 'Elérhető (\zeta_{heave}, \zeta_{roll}) tér és architektúra Pareto-front';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('k_4c',      '4-sarkos csatolási arány, \zeta_r/\zeta_h', '-', 'k4c', 0.45, 1.15, 0.82, 0.2, 1.6, '%.2f', true); ...
        make_p('sig_scale', 'Útgerjesztés skála (1.0 = alap)',           '-', 'sSc', 0.50, 2.00, 1.00, 0.2, 4.0, '%.2f', true); ...
        make_p('zh_target', 'Cél heave csillapítás, \zeta_{heave}',      '-', 'zh',  0.30, 1.10, 0.65, 0.1, 1.5, '%.2f', true); ...
        make_p('zr_target', 'Cél roll csillapítás, \zeta_{roll}',        '-', 'zr',  0.30, 1.10, 0.85, 0.1, 1.5, '%.2f', true) ...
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

function r = eval_md(p)
    r.zh    = linspace(0.25, 1.15, 100);
    r.zr_4c = p.k_4c * r.zh;
    r.t_set = linspace(0.18, 0.55, 120);
    r.sig_4c = p.sig_scale * (0.085 + 0.0110 ./ (r.t_set - 0.12)) * 100;
    r.sig_3d = p.sig_scale * (0.072 + 0.0085 ./ (r.t_set - 0.11)) * 100;
    r.sig_dc = p.sig_scale * (0.062 + 0.0065 ./ (r.t_set - 0.10)) * 100;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_md(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_md(ov.params);
        plot(ax1, r.zh,    r.zr_4c,  ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.t_set, r.sig_dc, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Reachable modal damping space
    fill(ax1, [live.zh fliplr(live.zh)], [zeros(size(live.zh)) fliplr(min(1.2, live.zr_4c))], S.blue, ...
        'FaceAlpha', 0.12, 'EdgeColor', 'none', 'DisplayName', '3-damperes (+Heave) zóna');
    rectangle(ax1, 'Position', [0.30 0.30 0.80 0.80], 'EdgeColor', S.green, 'LineStyle', '--', 'LineWidth', 1.5);
    plot(ax1, live.zh, live.zr_4c, '-', 'Color', S.red, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('4-sarkos csatolt (\\zeta_r = %.2f \\zeta_h)', p.k_4c));
    plot(ax1, p.zh_target, p.zr_target, 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 12, ...
        'DisplayName', sprintf('Aktuális célpont (%.2f; %.2f)', p.zh_target, p.zr_target));
    xlabel(ax1, 'Heave csillapítási tényező, \zeta_{heave} [-]', 'FontWeight', 'bold');
    ylabel(ax1, 'Roll csillapítási tényező, \zeta_{roll} [-]', 'FontWeight', 'bold');
    title(ax1, 'a) Elérhető modális csillapítási tér', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0.25 1.15]); ylim(ax1, [0.20 1.15]);
    legend(ax1, 'Location', 'southeast', 'FontSize', 7.8);

    % Subplot (b): Architecture Pareto front
    plot(ax2, live.t_set, live.sig_4c, '--', 'Color', S.red,   'LineWidth', 2.0, 'DisplayName', '4-sarkos klasszikus');
    plot(ax2, live.t_set, live.sig_3d, '-.', 'Color', S.navy,  'LineWidth', 2.1, 'DisplayName', '3-damperes (+Heave)');
    plot(ax2, live.t_set, live.sig_dc, '-',  'Color', S.green, 'LineWidth', 2.5, 'DisplayName', 'Aktuális Teljes Decoupled');
    xlabel(ax2, 'Dőlés tranziens beállási idő, t_{settle} [s]', 'FontWeight', 'bold');
    ylabel(ax2, 'Kerékterhelés-ingadozás, \sigma_{Fz}/F_{z0} [%]', 'FontWeight', 'bold');
    title(ax2, 'b) Architektúra-szintű Pareto-összehasonlítás', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0.18 0.55]);
    legend(ax2, 'Location', 'northeast', 'FontSize', 8.0);
end
