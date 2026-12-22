function varargout = V1_Fig09_04_AntiDive_Caster_BumpSteer(varargin)
%V1_FIG09_04_ANTIDIVE_CASTER_BUMPSTEER  Interaktív SVSA / Anti-Dive, Caster-vándorlás és Bump Steer.
%   I. kötet, 9. fejezet (fig_9_4) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 9.4. ábra';
    spec.filePrefix   = 'V1_Fig09_04_AntiDive_Caster_BS';
    spec.title        = 'SVSA / Anti-Dive hatása a Caster-vándorlásra és Bump Steer-re';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('SVSA_mm', 'SVSA virtuális lengőkarhossz, L_{SVSA}', 'mm',     'SVSA', 350,  2200, 465,  150, 8000, '%.0f', true); ...
        make_p('FBB_pct', 'Első fékerő-eloszlás, FBB',              '%',      'FBB',  50,   80,   65.0, 30,  95,   '%.1f', true); ...
        make_p('AD_pct',  'Anti-Dive százalék, AD',                 '%',      'AD',   0,    100,  92.4, 0,   140,  '%.1f', true); ...
        make_p('tau_0',   'Statikus Caster szög, \tau_0',           '°',      'tau0', 2.0,  10.0,  6.0,-2,   18,   '%.1f', true); ...
        make_p('bs_grad', 'Bump Steer meredekség, d\delta/dz',      '°/10mm', 'bs',  -0.50, 0.50,  0.25,-1.5,1.5,  '%.2f', false) ...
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

function r = eval_svsa(p)
    r.wt = linspace(-30, 30, 121); % mm (+ bump)
    % Kinematic caster gain: d(tau)/dz = (180/pi) / SVSA_mm [deg/mm]
    r.dtau_dz_10 = (180 / pi) / p.SVSA_mm * 10; % deg / 10 mm
    r.cas = p.tau_0 + (180 / pi) * (r.wt / p.SVSA_mm);
    r.toe = (p.bs_grad / 10) * r.wt;

    % Required SVSA angle for given Anti-Dive %: tan(theta_SVSA) = (AD/FBB) * (h_CG / L)
    h_CG = 273; L = 1540;
    r.theta_svsa = atand((p.AD_pct / max(p.FBB_pct, 1)) * (h_CG / L));
    % Sweep of SVSA length vs caster gain
    r.svsa_vec = linspace(300, 2500, 180);
    r.gain_vec = (180 / pi) ./ r.svsa_vec * 10; % deg / 10mm
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_svsa(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_svsa(ov.params);
        yyaxis(ax1, 'left');
        plot(ax1, r.wt, r.cas, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, ov.params.SVSA_mm, r.dtau_dz_10, 'd', 'MarkerFaceColor', ov.color, ...
            'MarkerEdgeColor', 'k', 'MarkerSize', 8, 'DisplayName', ov.tag);
    end

    % Subplot (a): Caster & Bump Steer vs wheel travel
    yyaxis(ax1, 'left');
    plot(ax1, live.wt, live.cas, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális Caster \\tau(z_w) (+%.2f°/10mm)', live.dtau_dz_10));
    ylabel(ax1, 'Caster szög, \tau [°]', 'Color', S.navy, 'FontWeight', 'bold');
    ax1.YColor = S.navy;

    yyaxis(ax1, 'right');
    yregion(ax1, -0.10, 0.10, 'FaceColor', S.green, 'FaceAlpha', 0.14, 'DisplayName', 'FS Bump Steer cél (\pm0.10°)');
    plot(ax1, live.wt, live.toe, '--', 'Color', S.red, 'LineWidth', 2.2, ...
        'DisplayName', sprintf('Bump Steer \\delta_{toe}(z_w) (össz. %.2f°)', abs(max(live.toe)-min(live.toe))));
    ylabel(ax1, 'Bump Steer, \delta_{toe} [°]', 'Color', S.red, 'FontWeight', 'bold');
    ax1.YColor = S.red;

    xlabel(ax1, 'Kerékút, z_w [mm] (+ berugózás)', 'FontWeight', 'bold');
    title(ax1, sprintf('a) Caster & Bump Steer (AD=%.0f%%, \\theta_{SVSA}=%.1f°)', p.AD_pct, live.theta_svsa), ...
        'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'southwest', 'FontSize', 7.8);

    % Subplot (b): SVSA length vs Caster gain hyperbola
    plot(ax2, live.svsa_vec, live.gain_vec, '-', 'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', 'Caster-vándorlás = (180/\pi)·10 / L_{SVSA}');
    plot(ax2, p.SVSA_mm, live.dtau_dz_10, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 9, ...
        'DisplayName', sprintf('Aktuális (L_{SVSA}=%.0f mm → %.2f°/10mm)', p.SVSA_mm, live.dtau_dz_10));
    yline(ax2, 0.40, '--', 'Color', S.green, 'LineWidth', 1.5, 'DisplayName', 'FS ajánlott felső határ (0.40°/10mm)');
    xlabel(ax2, 'SVSA virtuális lengőkarhossz, L_{SVSA} [mm]', 'FontWeight', 'bold');
    ylabel(ax2, 'Caster-vándorlási meredekség [°/10 mm]', 'FontWeight', 'bold');
    title(ax2, 'b) SVSA hossz hatása a dinamikus Caster-vándorlásra', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northeast', 'FontSize', 8.0);
end
