function varargout = V1_Fig02_02_Tire_LoadSensitivity(varargin)
%V1_FIG02_02_TIRE_LOADSENSITIVITY  Interaktív gumiabroncs-terhelésérzékenység és tapadásveszteség.
%   I. kötet, 2. fejezet (fig_2_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 2.2. ábra';
    spec.filePrefix   = 'V1_Fig02_02_Tire_LoadSens';
    spec.title        = 'Terhelésérzékenység és kétkerék tapadásveszteség';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('mu0',  'Alap tapadási tényező, \mu_0',       '-',     'mu0', 1.40, 2.50, 2.05, 0.5,  3.5, '%.2f', true); ...
        make_p('k_ls', 'Terhelésérzékenységi meredekség, k', '1/kN',  'kls', 0.08, 0.45, 0.24, 0.01, 0.80,'%.2f', true); ...
        make_p('Fz0',  'Statikus sarokterhelés, F_{z,0}',    'N',     'Fz0', 350,  1000, 625,  150,  1500,'%.0f', true); ...
        make_p('dFz',  'Oldalirányú átterhelődés, \DeltaF_z','N',     'dFz', 50,   600,  420,  0,    1200,'%.0f', true); ...
        make_p('CV',   'Tengely érzékenységi együttható, C_V','-',    'CV',  0.06, 0.30, 0.16, 0.01, 0.50,'%.2f', false) ...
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
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    Fz = linspace(0, 1500, 200);
    eV = linspace(0, 1.0, 200);

    % Overlays
    for k = 1:numel(overlays)
        ov = overlays(k); po = ov.params;
        Fy_ov = po.mu0 .* Fz .* (1 - (po.k_ls * 1e-3) .* Fz);
        plot(ax1, Fz, Fy_ov, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, eV*100, (1 - po.CV * eV.^2) * 100, ov.lineStyle, ...
            'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Live Subplot (a): Concave Fy_max(Fz) & Chord proof
    k_si = p.k_ls * 1e-3;
    Fy = p.mu0 .* Fz .* (1 - k_si .* Fz);
    dFz_eff = min(p.dFz, p.Fz0 * 0.98);
    Fz_in  = p.Fz0 - dFz_eff;
    Fz_out = p.Fz0 + dFz_eff;
    Fy0    = p.mu0 * p.Fz0  * (1 - k_si * p.Fz0);
    Fy_in  = p.mu0 * Fz_in  * (1 - k_si * Fz_in);
    Fy_out = p.mu0 * Fz_out * (1 - k_si * Fz_out);
    Fy_avg = 0.5 * (Fy_in + Fy_out);

    plot(ax1, Fz, Fy, '-', 'Color', S.navy, 'LineWidth', 2.4, 'DisplayName', 'Aktuális F_{y,max}(F_z) konkáv görbe');
    plot(ax1, [Fz_in Fz_out], [Fy_in Fy_out], '--', 'Color', S.red, 'LineWidth', 1.9, 'DisplayName', 'Húr (terhelésátadással)');
    plot(ax1, [Fz_in p.Fz0 Fz_out], [Fy_in Fy0 Fy_out], 'o', 'MarkerFaceColor', S.navy, 'MarkerEdgeColor', 'w', ...
        'MarkerSize', 6.5, 'HandleVisibility', 'off');
    plot(ax1, p.Fz0, Fy_avg, 's', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 7.5, ...
        'DisplayName', 'Átlagos tapadás (\DeltaF_z > 0)');
    plot(ax1, [p.Fz0 p.Fz0], [Fy_avg Fy0], '-', 'Color', S.red, 'LineWidth', 2.4, 'HandleVisibility', 'off');
    text(ax1, p.Fz0 + 35, 0.5*(Fy_avg + Fy0), sprintf('Tapadásveszteség\n-%.0f N/kerék', Fy0 - Fy_avg), ...
        'Color', S.red, 'FontName', S.font, 'FontWeight', 'bold', 'FontSize', 9.0);
    xlabel(ax1, 'Függőleges kerékterhelés, F_z [N]', 'FontWeight', 'bold');
    ylabel(ax1, 'Maximális oldalerő, F_{y,max} [N]', 'FontWeight', 'bold');
    title(ax1, 'a) Terhelésérzékenység: húr-bizonyítás', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'southeast', 'FontSize', 8.2);

    % Live Subplot (b): Axle grip capacity 1 - C_V * e_V^2
    plot(ax2, eV*100, (1 - 0.10 * eV.^2)*100, ':', 'Color', S.green, 'LineWidth', 1.5, 'DisplayName', 'Referencia C_V = 0.10');
    plot(ax2, eV*100, (1 - 0.24 * eV.^2)*100, ':', 'Color', S.red,   'LineWidth', 1.5, 'DisplayName', 'Referencia C_V = 0.24');
    plot(ax2, eV*100, (1 - p.CV * eV.^2)*100, '-', 'Color', S.navy,  'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális C_V = %.2f', p.CV));
    eV_op = min(1.0, dFz_eff / p.Fz0);
    cap_op = (1 - p.CV * eV_op^2) * 100;
    plot(ax2, eV_op*100, cap_op, 'o', 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'k', 'MarkerSize', 8, ...
        'DisplayName', sprintf('Munkapont (e_V=%.0f%% → %.1f%%)', eV_op*100, cap_op));
    xlabel(ax2, 'Relatív terhelésátadás, e_V = \DeltaF_z / F_{z,0} [%]', 'FontWeight', 'bold');
    ylabel(ax2, 'Tengely relatív tapadási kapacitás [%]', 'FontWeight', 'bold');
    title(ax2, 'b) Tengelyszintű tapadásveszteség: 1 - C_V·e_V^2', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [65 102]);
    legend(ax2, 'Location', 'southwest', 'FontSize', 8.2);
end
