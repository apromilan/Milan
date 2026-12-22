function varargout = V2_Fig07_02_RollCenter_2D_Migration(varargin)
%V2_FIG07_02_ROLLCENTER_2D_MIGRATION  Interaktív 2D Roll Center migráció dőlés és berugózás alatt.
%   II. kötet, 7. fejezet (fig_v2_7_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 7.2. ábra';
    spec.filePrefix   = 'V2_Fig07_02_RC_2D_Migration';
    spec.title        = '2D Roll Center migrációs pályák (\phi és z_w alatt)';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('h_RC0',    'Statikus RC magasság, h_{RC,0}',        'mm',   'h0',   5,   60,  32.0,-20,  120, '%.1f', true); ...
        make_p('dy_dphi',  'Oldalirányú migráció, dy_{RC}/d\phi',   'mm/°', 'dyPh', 2.0, 60.0,14.0, 0.0, 120, '%.1f', true); ...
        make_p('dz_dphi2', 'Függőleges dőlés-esés, dz/d\phi²',      'mm/°²','dzPh', 0.2, 10.0, 3.2, 0.0, 25,  '%.1f', true); ...
        make_p('dh_dz',    'Berugózási RC süllyedés, |dh_{RC}/dz|', '-',    'dhdz', 0.1, 2.0,  0.65,0.0, 3.5, '%.2f', true); ...
        make_p('phi_max',  'Max. dőlésszög, \phi_{max}',            '°',    'phM',  1.0, 4.0,  2.5, 0.5, 6.0, '%.1f', false) ...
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

function r = eval_mig(p)
    r.phi = linspace(-p.phi_max, p.phi_max, 120);
    r.y_cur = p.dy_dphi * r.phi;
    r.z_cur = p.h_RC0 - p.dz_dphi2 * (r.phi.^2);

    r.zw = linspace(-15, 25, 120);
    r.h_cur_z = p.h_RC0 - p.dh_dz * r.zw;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_mig(p);
    phi_ref = live.phi;

    % Reference curves (Bad DAA & Zero-jacking 5-link ML)
    plot(ax1, 48*phi_ref + 6*phi_ref.^2.*sign(phi_ref), 35 - 14*abs(phi_ref) - 2.2*phi_ref.^2, '--', ...
        'Color', S.red, 'LineWidth', 1.6, 'DisplayName', 'Ref: Konvencionális (rossz) DAA');
    plot(ax1, 4.5*phi_ref, 30 - 0.8*phi_ref.^2, ':', ...
        'Color', S.green, 'LineWidth', 1.9, 'DisplayName', 'Ref: Zéró-jacking 5-link ML');

    plot(ax2, live.zw, 35 - 1.55*live.zw, '--', 'Color', S.red,   'LineWidth', 1.6, 'DisplayName', 'Ref: Rossz DAA (-1.55)');
    plot(ax2, live.zw, 30 - 0.30*live.zw, ':',  'Color', S.green, 'LineWidth', 1.9, 'DisplayName', 'Ref: 5-link ML (-0.30)');

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_mig(ov.params);
        plot(ax1, r.y_cur, r.z_cur,   ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.zw,    r.h_cur_z, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Live curves
    rectangle(ax1, 'Position', [-45, 20, 90, 20], 'EdgeColor', S.green, 'LineStyle', ':', 'LineWidth', 1.3);
    plot(ax1, live.y_cur, live.z_cur, '-', 'Color', S.navy, 'LineWidth', 2.5, 'DisplayName', 'Aktuális futómű RC pálya');
    plot(ax1, 0, p.h_RC0, 'ko', 'MarkerFaceColor', 'w', 'MarkerSize', 7.5, 'HandleVisibility', 'off');
    xlabel(ax1, 'Oldalirányú RC migráció, \Deltay_{RC} [mm]', 'FontWeight', 'bold');
    ylabel(ax1, 'Függőleges RC pozíció, h_{RC} [mm]', 'FontWeight', 'bold');
    title(ax1, sprintf('a) 2D Roll Center migráció (\\phi \\in [\\pm%.1f°])', p.phi_max), 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [-160 160]); ylim(ax1, [-20 60]);
    legend(ax1, 'Location', 'south', 'FontSize', 7.8);

    plot(ax2, live.zw, live.h_cur_z, '-', 'Color', S.navy, 'LineWidth', 2.5, ...
        'DisplayName', sprintf('Aktuális (dh_{RC}/dz = -%.2f)', p.dh_dz));
    yline(ax2, 0, ':', 'Color', S.gray, 'HandleVisibility', 'off');
    xline(ax2, 0, ':', 'Color', S.gray, 'HandleVisibility', 'off');
    xlabel(ax2, 'Szimmetrikus berugózás, z_w [mm]', 'FontWeight', 'bold');
    ylabel(ax2, 'Roll Center magasság, h_{RC}(z_w) [mm]', 'FontWeight', 'bold');
    title(ax2, 'b) RC süllyedése berugózás (aero/fék) alatt', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [-15 25]);
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.8);
end
