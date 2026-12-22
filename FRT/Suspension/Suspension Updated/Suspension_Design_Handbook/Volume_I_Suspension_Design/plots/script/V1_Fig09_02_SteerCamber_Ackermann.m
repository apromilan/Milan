function varargout = V1_Fig09_02_SteerCamber_Ackermann(varargin)
%V1_FIG09_02_STEERCAMBER_ACKERMANN  Interaktív kormányzási camber-nyereség és Ackermann %.
%   I. kötet, 9. fejezet (fig_9_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 9.2. ábra';
    spec.filePrefix   = 'V1_Fig09_02_SteerCamber_Ack';
    spec.title        = 'Kormányzási camber-nyereség és Milliken vs. OptimumKinematics Ackermann';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('KPI',      'Királycsapszeg-dőlés, KPI (\sigma)', '°',  'KPI',  4.0,  16.0, 11.9,  0,   25,   '%.1f', true); ...
        make_p('caster',   'Utánfutási szög, Caster (\tau)',     '°',  'cas',  1.0,  12.0,  6.0, -5,   20,   '%.1f', true); ...
        make_p('ack_base', 'Névleges Ackermann arány (<0: anti)','%',  'ack', -50,  120,  -20.0,-100, 200,  '%.0f', true); ...
        make_p('L',        'Tengelytáv, L',                      'mm', 'L',   1525, 1700, 1540,  1200,2500, '%.0f', false); ...
        make_p('T_f',      'Első nyomtáv, T_f',                  'mm', 'Tf',  1050, 1350, 1200,  800, 1800, '%.0f', false); ...
        make_p('delta_max','Max. külső kerékszög, \delta_{max}', '°',  'del', 15,   32,   25.0,  8,   45,   '%.0f', false) ...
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

function r = eval_steer(p)
    r.d_out = linspace(1.0, p.delta_max, 120);
    di_id   = atand(p.L ./ (p.L ./ tand(r.d_out) - p.T_f));
    % Actual inner wheel angle from nominal Milliken Ackermann %
    r.d_in  = r.d_out + (p.ack_base / 100) * (di_id - r.d_out);
    r.d_in  = max(0.5, r.d_in);
    do_id   = atand(p.L ./ (p.L ./ tand(r.d_in) + p.T_f));

    r.ack_mill = (r.d_in - r.d_out) ./ max(di_id - r.d_out, 1e-6) * 100;
    r.ack_ok   = (r.d_in - r.d_out) ./ max(r.d_in - do_id,  1e-6) * 100;

    % Analytical steering camber gain
    r.gam_out = -p.caster * sind(r.d_out) + p.KPI * (1 - cosd(r.d_out));
    r.gam_in  = +p.caster * sind(r.d_in)  + p.KPI * (1 - cosd(r.d_in));
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_steer(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_steer(ov.params);
        plot(ax1, r.d_out, r.gam_out, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.d_out, r.ack_ok,  ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Steering camber gain
    plot(ax1, live.d_out, live.gam_out, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Külső kerék \\gamma_{out} (KPI=%.1f°, \\tau=%.1f°)', p.KPI, p.caster));
    plot(ax1, live.d_in,  live.gam_in,  '-', 'Color', S.red,  'LineWidth', 2.3, ...
        'DisplayName', 'Belső kerék \gamma_{in}');
    yline(ax1, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    xlabel(ax1, 'Kormányzott kerékszög, \delta [°]', 'FontWeight', 'bold');
    ylabel(ax1, 'Kerékdőlés-változás, \Delta\gamma [°]', 'FontWeight', 'bold');
    title(ax1, 'a) Kormányzási camber-nyereség (-\tau sin\delta + \sigma(1-cos\delta))', ...
        'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northwest', 'FontSize', 8.0);

    % Subplot (b): Signed Milliken vs OptimumKinematics Ackermann
    plot(ax2, live.d_out, live.ack_mill, '-',  'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', 'Előjeles Milliken Ack_{Mill} [%]');
    plot(ax2, live.d_out, live.ack_ok,   '--', 'Color', S.red,  'LineWidth', 2.2, ...
        'DisplayName', 'OptimumKinematics Ack_{OK} [%]');
    yline(ax2, 0, ':', 'Color', S.green, 'LineWidth', 1.6, 'DisplayName', 'Párhuzamos kormányzás (0%)');
    xlabel(ax2, 'Külső kormányzott kerékszög, \delta_{out} [°]', 'FontWeight', 'bold');
    ylabel(ax2, 'Ackermann százalék [%]', 'FontWeight', 'bold');
    title(ax2, 'b) Milliken vs. OptimumKinematics Ackermann-definíció', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southwest', 'FontSize', 8.0);
end
