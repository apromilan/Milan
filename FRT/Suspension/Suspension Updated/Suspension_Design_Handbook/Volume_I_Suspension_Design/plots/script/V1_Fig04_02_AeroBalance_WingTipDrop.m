function varargout = V1_Fig04_02_AeroBalance_WingTipDrop(varargin)
%V1_FIG04_02_AEROBALANCE_WINGTIPDROP  Interaktív sebességfüggő w_F,eff(v) és szárnyvég-süllyedés.
%   I. kötet, 4. fejezet (fig_4_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 4.2. ábra';
    spec.filePrefix   = 'V1_Fig04_02_AeroBalance_WingTip';
    spec.title        = 'Sebességfüggő w_{F,eff}(v) és szárnyvég-süllyedés';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('m_total', 'Össztömeg, m_{tot}',               'kg',  'm',    190,  320,  254.5, 100, 500, '%.1f', true); ...
        make_p('CLA',     'Leszorítófelület, C_LA',           'm²',  'CLA',  1.5,  7.0,  5.0,   0.0, 12.0,'%.2f', true); ...
        make_p('CoP_pct', 'Aero nyomásközéppont, CoP',        '%',   'CoP',  40,   62,   56.0,  20,  80,  '%.1f', true); ...
        make_p('wF_pct',  'Statikus első tömegeloszlás, w_F', '%',   'wF',   42,   58,   50.0,  30,  70,  '%.1f', false); ...
        make_p('h_stat',  'Statikus szárnyvég-magasság, h_0', 'mm',  'h0',   18,   45,   30.0,  5,   80,  '%.1f', true); ...
        make_p('b_wing',  'Első szárny teljes szélessége, b', 'mm',  'bw',   1000, 1600, 1400,  600, 2000,'%.0f', false); ...
        make_p('dh_squat','Aero squat süllyedés, \Deltah',    'mm',  'sq',   0,    22,   10.0,  0,   35,  '%.1f', false) ...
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

    v_kmh = linspace(0, 120, 200);
    v = v_kmh / 3.6;
    phi = linspace(0, 2.5, 150);

    % Overlays
    for k = 1:numel(overlays)
        ov = overlays(k); po = ov.params;
        W_o  = po.m_total * 9.81;
        Fa_o = 0.5 * 1.2 * po.CLA * v.^2;
        w_o  = (W_o * (po.wF_pct/100) + Fa_o * (po.CoP_pct/100)) ./ (W_o + Fa_o) * 100;
        plot(ax1, v_kmh, w_o, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);

        z_o = (po.h_stat - po.dh_squat) - (po.b_wing / 2) * sind(phi);
        plot(ax2, phi, z_o, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Live Subplot (a)
    W  = p.m_total * 9.81;
    Fa = 0.5 * 1.2 * p.CLA * v.^2;
    wF = p.wF_pct / 100;
    w_ref_lo = (W*wF + Fa*0.44) ./ (W + Fa) * 100;
    w_ref_eq = (W*wF + Fa*wF)   ./ (W + Fa) * 100;
    w_live   = (W*wF + Fa*(p.CoP_pct/100)) ./ (W + Fa) * 100;

    plot(ax1, v_kmh, w_ref_lo, ':', 'Color', S.blue,  'LineWidth', 1.5, 'DisplayName', 'Ref: CoP = 44% (alulkorm.)');
    plot(ax1, v_kmh, w_ref_eq, '--','Color', S.green, 'LineWidth', 1.6, 'DisplayName', sprintf('Ref: CoP = w_F (%.0f%% semleges)', p.wF_pct));
    plot(ax1, v_kmh, w_live,   '-', 'Color', S.red,   'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális: CoP = %.1f%% (C_LA=%.1f)', p.CoP_pct, p.CLA));
    xlabel(ax1, 'Haladási sebesség, v [km/h]', 'FontWeight', 'bold');
    ylabel(ax1, 'Effektív első normálerő-hányad, w_{F,eff} [%]', 'FontWeight', 'bold');
    title(ax1, 'a) Sebességfüggő aerodinamikai egyensúlyeltolódás', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'southwest', 'FontSize', 8.0);

    % Live Subplot (b)
    dz_tip = (p.b_wing / 2) * sind(phi);
    plot(ax2, phi, p.h_stat - dz_tip, '-', 'Color', S.navy, 'LineWidth', 2.2, ...
        'DisplayName', sprintf('Squat nélkül (h_0 = %.0f mm)', p.h_stat));
    plot(ax2, phi, (p.h_stat - p.dh_squat) - dz_tip, '-', 'Color', S.red, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Aktuális (%.0f mm squattal)', p.dh_squat));
    yline(ax2, 0, '--', 'Color', 'k', 'LineWidth', 1.5, 'DisplayName', 'Aszfalt (0 mm — leérés!)');
    xline(ax2, 1.5, ':', 'Color', S.amber, 'LineWidth', 1.5, ...
        'DisplayName', sprintf('\\phi = 1.5° (\\Deltaz_{tip} = %.1f mm)', (p.b_wing/2)*sind(1.5)));
    xlabel(ax2, 'Karosszéria dőlésszög, \phi [°]', 'FontWeight', 'bold');
    ylabel(ax2, 'Külső első szárnyvég hasmagassága [mm]', 'FontWeight', 'bold');
    title(ax2, sprintf('b) Vázdőlés okozta szárnyvég-süllyedés (b = %.0f mm)', p.b_wing), ...
        'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [-8, max(36, p.h_stat + 5)]);
    legend(ax2, 'Location', 'southwest', 'FontSize', 8.0);
end
