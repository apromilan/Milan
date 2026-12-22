function varargout = V1_Fig01_01_GG_and_SpeedRadius(varargin)
%V1_FIG01_01_GG_AND_SPEEDRADIUS  Interaktív FS g-g és sebesség-kanyarsugár diagram.
%   I. kötet, 1. fejezet (fig_1_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 1.1. ábra';
    spec.filePrefix   = 'V1_Fig01_01_GG_SpeedRadius';
    spec.title        = 'FS dinamikus versenyszámok g–g és v–R síkon';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('ay_mech',   'Mechanikai oldalgyorsulás, a_{y,mech}',  'g',    'ayM',  1.10, 2.30, 1.75, 0.5, 3.5, '%.2f', true); ...
        make_p('ax_mech',   'Mechanikai hosszirányú határ, a_{x,mech}','g',   'axM',  1.00, 2.20, 1.55, 0.5, 3.5, '%.2f', true); ...
        make_p('ay_aero',   'Aero oldalgyorsulás (100 km/h), a_{y,a}','g',    'ayA',  1.60, 3.20, 2.35, 0.8, 4.5, '%.2f', true); ...
        make_p('ax_aero',   'Aero hosszirányú határ, a_{x,a}',        'g',    'axA',  1.40, 2.80, 2.10, 0.8, 4.5, '%.2f', false); ...
        make_p('R_skidpad', 'Skidpad kanyarsugár, R_{skid}',          'm',    'Rsk',  6.00, 15.0, 9.125,3.0, 30.0,'%.3f', true); ...
        make_p('v_aero_thr','Aero-dominancia küszöb, v_{aero}',       'km/h', 'vAer', 45,   100,  70.0, 20,  150, '%.0f', false) ...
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
    ax1 = axList(1);
    ax2 = axList(2);
    hold(ax1, 'on');
    hold(ax2, 'on');

    th = linspace(0, 2*pi, 300);
    R  = linspace(4, 45, 250);

    % Background event zones on ax1
    fill(ax1, [-0.25 0.25 0.25 -0.25], [0.0 0.0 1.65 1.65], S.green, ...
        'FaceAlpha', 0.20, 'EdgeColor', S.green, 'LineWidth', 1.2, 'DisplayName', 'Acceleration (75 m)');
    fill(ax1, [1.45 1.95 1.95 1.45], [-0.2 0.2 0.2 -0.2], S.red, ...
        'FaceAlpha', 0.22, 'EdgeColor', S.red, 'LineWidth', 1.2, 'DisplayName', 'Skidpad (R = 9.125 m)');
    fill(ax1, [-1.95 -1.45 -1.45 -1.95], [-0.2 0.2 0.2 -0.2], S.red, ...
        'FaceAlpha', 0.22, 'EdgeColor', S.red, 'HandleVisibility', 'off');

    % Background zones on ax2
    xregion(ax2, 4.5, 11, 'FaceColor', S.red,   'FaceAlpha', 0.08, 'DisplayName', 'Skidpad & Hajtűkanyarok');
    xregion(ax2, 11,  25, 'FaceColor', S.amber, 'FaceAlpha', 0.08, 'DisplayName', 'Autocross / Szlalom');
    xregion(ax2, 25,  45, 'FaceColor', S.green, 'FaceAlpha', 0.08, 'DisplayName', 'Gyors kanyarok (Aero)');

    % Pinned (+) overlays
    for k = 1:numel(overlays)
        ov = overlays(k);
        po = ov.params;
        plot(ax1, po.ay_aero * cos(th), po.ax_aero * sin(th), ov.lineStyle, ...
            'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', [ov.tag ' (aero)']);
        plot(ax1, po.ay_mech * cos(th), po.ax_mech * sin(th), ov.lineStyle, ...
            'Color', ov.color, 'LineWidth', 1.3, 'HandleVisibility', 'off');

        v_ov_a = sqrt(po.ay_aero * 9.81 * R) * 3.6;
        v_ov_m = sqrt(po.ay_mech * 9.81 * R) * 3.6;
        plot(ax2, R, v_ov_a, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, R, v_ov_m, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.3, 'HandleVisibility', 'off');
    end

    % Live curves on ax1
    plot(ax1, p.ay_aero * cos(th), p.ax_aero * sin(th), '--', 'Color', S.blue, 'LineWidth', 2.0, ...
        'DisplayName', sprintf('Aktuális aero burkoló (%.2fg / %.2fg)', p.ay_aero, p.ax_aero));
    plot(ax1, p.ay_mech * cos(th), p.ax_mech * sin(th), '-', 'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Aktuális mechanikai (%.2fg / %.2fg)', p.ay_mech, p.ax_mech));
    xline(ax1, 0, 'Color', S.slate, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    yline(ax1, 0, 'Color', S.slate, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    lim1 = max(2.6, max(p.ay_aero, p.ax_aero) * 1.15);
    xlabel(ax1, 'Oldalgyorsulás, a_y [g]', 'FontWeight', 'bold');
    ylabel(ax1, 'Hosszirányú gyorsulás, a_x [g]', 'FontWeight', 'bold');
    title(ax1, 'a) Formula Student g–g működési tartományok', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [-lim1 lim1]); ylim(ax1, [-lim1 lim1]); axis(ax1, 'equal');
    legend(ax1, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.2);

    % Live curves on ax2
    v_mech = sqrt(p.ay_mech * 9.81 * R) * 3.6;
    v_mid  = sqrt(0.5 * (p.ay_mech + p.ay_aero) * 9.81 * R) * 3.6;
    v_aero = sqrt(p.ay_aero * 9.81 * R) * 3.6;
    plot(ax2, R, v_mech, '--', 'Color', S.slate, 'LineWidth', 1.6, ...
        'DisplayName', sprintf('a_y = %.2f g (mechanikai)', p.ay_mech));
    plot(ax2, R, v_mid, '-', 'Color', S.navy, 'LineWidth', 2.2, ...
        'DisplayName', sprintf('a_y = %.2f g (köztes)', 0.5*(p.ay_mech+p.ay_aero)));
    plot(ax2, R, v_aero, '-.', 'Color', S.blue, 'LineWidth', 2.0, ...
        'DisplayName', sprintf('a_y = %.2f g (nagy aero)', p.ay_aero));

    v_skid = sqrt(p.ay_mech * 9.81 * p.R_skidpad) * 3.6;
    plot(ax2, p.R_skidpad, v_skid, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', ...
        'MarkerSize', 8, 'HandleVisibility', 'off');
    text(ax2, p.R_skidpad + 1.0, max(24, v_skid - 3), ...
        sprintf('Skidpad (%.2f m, %.1f km/h)', p.R_skidpad, v_skid), ...
        'FontName', S.font, 'FontSize', 8.5, 'Color', S.red, 'FontWeight', 'bold');
    yline(ax2, p.v_aero_thr, ':', 'Color', S.blue, 'LineWidth', 1.3, 'HandleVisibility', 'off');
    text(ax2, 26, p.v_aero_thr + 3, sprintf('Aero-küszöb (%.0f km/h)', p.v_aero_thr), ...
        'FontName', S.font, 'FontSize', 8.5, 'Color', S.blue);

    xlabel(ax2, 'Kanyarsugár, R [m]', 'FontWeight', 'bold');
    ylabel(ax2, 'Kanyarsebesség, v [km/h]', 'FontWeight', 'bold');
    title(ax2, 'b) Sebesség–kanyarsugár tartományok és aero-határ', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [4 45]); ylim(ax2, [20 max(125, ceil(max(v_aero)/10)*10)]);
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.0);
end
