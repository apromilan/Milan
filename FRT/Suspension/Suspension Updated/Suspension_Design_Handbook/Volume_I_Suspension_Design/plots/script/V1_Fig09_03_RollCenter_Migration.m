function varargout = V1_Fig09_03_RollCenter_Migration(varargin)
%V1_FIG09_03_ROLLCENTER_MIGRATION  Interaktív 3D Roll Center magasság (heave) és roll-migráció.
%   I. kötet, 9. fejezet (fig_9_3) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 9.3. ábra';
    spec.filePrefix   = 'V1_Fig09_03_RC_Migration';
    spec.title        = 'Roll Center magasság (heave), FVSA és roll-migráció';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('h_RC0',   'Statikus RC magasság, h_{RC,0}',        'mm',   'hRC0',  0,    90,   45.0, -30,  150,  '%.1f', true); ...
        make_p('k_RC',    'Heave RC süllyedési meredekség, k_{RC}','-',    'kRC',   0.20, 2.20, 1.54,  0.0, 3.5,  '%.2f', true); ...
        make_p('FVSA_0',  'Statikus FVSA hossz, L_{FVSA,0}',       'm',    'FVSA',  1.20, 4.50, 2.40,  0.5, 10.0, '%.2f', true); ...
        make_p('dy_dphi', 'Oldalirányú RC migráció, dy_{RC}/d\phi','mm/°', 'dyPh',  5.0,  75.0, 47.0,  0.0, 150,  '%.1f', true); ...
        make_p('dz_dphi2','Függőleges roll-esés, dz/d\phi^2',      'mm/°²','dzPh',  0.0,  2.5,  0.45,  0.0, 8.0,  '%.2f', false) ...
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

function r = eval_rc(p)
    r.wt  = linspace(-30, 30, 121); % mm (+ bump)
    r.rc_z = p.h_RC0 - p.k_RC * r.wt;
    r.fvsa = p.FVSA_0 * (1 - 0.0045 * r.wt + 4e-5 * r.wt.^2);

    r.phi  = linspace(-3, 3, 121); % deg
    r.rc_y = p.dy_dphi * r.phi;
    r.rc_zr = p.h_RC0 - p.dz_dphi2 * (r.phi.^2);
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_rc(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_rc(ov.params);
        yyaxis(ax1, 'left');
        plot(ax1, r.wt, r.rc_z, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.rc_y, r.rc_zr, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): h_RC(z_w) & FVSA(z_w)
    yyaxis(ax1, 'left');
    yregion(ax1, 20, 50, 'FaceColor', S.green, 'FaceAlpha', 0.12, 'DisplayName', 'FS célzóna (20–50 mm)');
    plot(ax1, live.wt, live.rc_z, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális h_{RC}(z_w) (k_{RC}=%.2f)', p.k_RC));
    ylabel(ax1, '3D Roll Center magasság, h_{RC} [mm]', 'Color', S.navy, 'FontWeight', 'bold');
    ax1.YColor = S.navy;

    yyaxis(ax1, 'right');
    plot(ax1, live.wt, live.fvsa, '--', 'Color', S.amber, 'LineWidth', 2.0, ...
        'DisplayName', sprintf('FVSA hossz (L_0=%.2f m)', p.FVSA_0));
    ylabel(ax1, 'FVSA virtuális lengőkarhossz [m]', 'Color', S.amber, 'FontWeight', 'bold');
    ax1.YColor = S.amber;

    xlabel(ax1, 'Kerékút, z_w [mm] (+ berugózás)', 'FontWeight', 'bold');
    title(ax1, 'a) Roll Center magasság és FVSA heave alatt', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northeast', 'FontSize', 7.8);

    % Subplot (b): Roll migration (y_RC, z_RC)
    plot(ax2, live.rc_y, live.rc_zr, '-', 'Color', S.red, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális RC pálya (\\pm%.0f mm/°)', p.dy_dphi));
    pts = [-3, -1, 0, 1, 3];
    for idxP = 1:numel(pts)
        ph = pts(idxP);
        yp = p.dy_dphi * ph;
        zp = p.h_RC0 - p.dz_dphi2 * ph^2;
        plot(ax2, yp, zp, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 6.5, 'HandleVisibility', 'off');
        text(ax2, yp, zp + 0.8, sprintf('%+.0f°', ph), 'HorizontalAlignment', 'center', ...
            'FontName', S.font, 'FontSize', 8.5, 'FontWeight', 'bold', 'Color', S.slate);
    end
    xlabel(ax2, '3D RC oldalirányú pozíció, y_{RC} [mm]', 'FontWeight', 'bold');
    ylabel(ax2, '3D RC magasság, z_{RC} [mm]', 'FontWeight', 'bold');
    title(ax2, 'b) Roll Center migráció dőlés alatt (\phi = -3° → +3°)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southwest', 'FontSize', 8.2);
end
