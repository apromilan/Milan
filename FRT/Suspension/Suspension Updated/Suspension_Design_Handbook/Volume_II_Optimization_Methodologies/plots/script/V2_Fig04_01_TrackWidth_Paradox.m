function varargout = V2_Fig04_01_TrackWidth_Paradox(varargin)
%V2_FIG04_01_TRACKWIDTH_PARADOX  Interaktív nyomtáv-paradoxon és versenyszám-súlyozott optimum.
%   II. kötet, 4. fejezet (fig_v2_4_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 4.1. ábra';
    spec.filePrefix   = 'V2_Fig04_01_TrackWidth_Paradox';
    spec.title        = 'Nyomtáv-paradoxon és versenyszám-súlyozott FS optimum';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('ay_base',  'Alap tapadási plafon, a_{y,0}',      'g', 'ay0',  1.40, 2.30, 1.82, 0.8, 3.2, '%.2f', true); ...
        make_p('R_corr',   'Szlalom folyosó alapsugár, R_0',    'm', 'R0',   5.00, 9.00, 6.80, 3.0, 15.0,'%.2f', true); ...
        make_p('w_skid',   'Skidpad súly, w_{skid}',            '-', 'wSk',  0.05, 0.60, 0.25, 0.0, 1.0, '%.2f', true); ...
        make_p('w_slal',   'Szlalom súly, w_{slal}',            '-', 'wSl',  0.10, 0.80, 0.45, 0.0, 1.0, '%.2f', true); ...
        make_p('h_CG',     'Súlypontmagasság (60° tilt), h_{CG}','mm','hCG', 220,  350,  303,  120, 500, '%.0f', false) ...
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

function r = eval_tw(p)
    r.T = linspace(1.00, 1.40, 120);
    r.ay_max = p.ay_base - 0.16 ./ (r.T.^1.6);
    r.R_eff  = p.R_corr  - 0.5 * (r.T + 0.22);
    v_slal   = sqrt(max(0.1, r.ay_max * 9.81 .* r.R_eff));
    t_skid   = 5.20 ./ sqrt(r.ay_max / r.ay_max(60));
    t_slal   = 1.00 ./ (v_slal / max(v_slal));
    t_90     = 1.00 ./ sqrt((r.ay_max/r.ay_max(60)) .* ((9.0 - 0.5*r.T)/(9.0 - 0.5*1.20)));

    w90 = max(0.0, 1 - p.w_skid - p.w_slal);
    ws  = max(1e-6, p.w_skid + p.w_slal + w90);
    r.s_skid = 100 * min(t_skid) ./ t_skid;
    r.s_slal = 100 * min(t_slal) ./ t_slal;
    r.score  = (p.w_skid/ws)*r.s_skid + (p.w_slal/ws)*r.s_slal + (w90/ws)*(100*min(t_90)./t_90);
    r.T_tilt = 2 * (p.h_CG / 1000) * tand(60);
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_tw(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_tw(ov.params);
        yyaxis(ax1, 'left');
        plot(ax1, r.T, r.ay_max, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
        plot(ax2, r.T, r.score,  ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.8, 'DisplayName', ov.tag);
    end

    % Subplot (a): Dual axis ay_max & R_eff
    yyaxis(ax1, 'left');
    plot(ax1, live.T, live.ay_max, '-', 'Color', S.blue, 'LineWidth', 2.3, ...
        'DisplayName', 'Max. oldalgyorsulás a_{y,max}(T)');
    ylabel(ax1, 'a_{y,max} [g]', 'Color', S.blue, 'FontWeight', 'bold');
    ax1.YColor = S.blue;

    yyaxis(ax1, 'right');
    plot(ax1, live.T, live.R_eff, '--', 'Color', S.red, 'LineWidth', 2.2, ...
        'DisplayName', 'Effektív szlalom-sugár R_{eff}(T)');
    ylabel(ax1, 'R_{slalom,eff} [m]', 'Color', S.red, 'FontWeight', 'bold');
    ax1.YColor = S.red;

    xline(ax1, live.T_tilt, ':', 'Color', S.amber, 'LineWidth', 1.6, ...
        'DisplayName', sprintf('T_{min,tilt} = %.2f m (60°)', live.T_tilt));
    xlabel(ax1, 'Nyomtáv, T [m]', 'FontWeight', 'bold');
    title(ax1, 'a) A nyomtáv-paradoxon fizikai összetevői', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'south', 'FontSize', 7.8);

    % Subplot (b): Weighted FS score
    plot(ax2, live.T, live.s_skid, '--', 'Color', S.blue, 'LineWidth', 1.7, 'DisplayName', 'Skidpad (szélesebb jobb)');
    plot(ax2, live.T, live.s_slal, '-.', 'Color', S.red,  'LineWidth', 1.7, 'DisplayName', 'Szlalom (keskenyebb jobb)');
    plot(ax2, live.T, live.score,  '-',  'Color', S.navy, 'LineWidth', 2.5, 'DisplayName', 'Aktuális összetett FS pontszám');
    [~, im] = max(live.score);
    plot(ax2, live.T(im), live.score(im), 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 11, ...
        'DisplayName', sprintf('Optimum T^* = %.2f m', live.T(im)));
    xlabel(ax2, 'Nyomtáv, T [m]', 'FontWeight', 'bold');
    ylabel(ax2, 'Relatív teljesítmény / pontszám [%]', 'FontWeight', 'bold');
    title(ax2, 'b) Versenyszám-súlyozott nyomtáv-optimum', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'south', 'FontSize', 7.8);
end
