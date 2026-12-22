function varargout = V1_Fig04_01_AeroMap_RideHeight(varargin)
%V1_FIG04_01_AEROMAP_RIDEHEIGHT  Interaktív aero-térkép (C_L*A és CoP a h_F - h_R síkon).
%   I. kötet, 4. fejezet (fig_4_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 4.1. ábra';
    spec.filePrefix   = 'V1_Fig04_01_AeroMap_RideHeight';
    spec.title        = 'Aero-térkép: C_LA(h_F, h_R) és CoP(h_F, h_R)';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = false;

    spec.params = [ ...
        make_p('CLA_peak', 'Csúcs leszorítófelület, C_LA_{max}', 'm²', 'CLA', 3.0, 7.0, 5.4,  1.0, 10.0, '%.2f', true); ...
        make_p('h_stall',  'Diffúzor stall-küszöb, h_{stall}',   'mm', 'hst', 5.0, 18.0, 10.0, 2.0, 25.0, '%.1f', true); ...
        make_p('h0_F',     'Statikus első hasmagasság, h_{0,F}', 'mm', 'h0F', 18,  42,  30.0, 10,  44,   '%.1f', true); ...
        make_p('h0_R',     'Statikus hátsó hasmagasság, h_{0,R}','mm', 'h0R', 18,  42,  30.0, 10,  44,   '%.1f', true); ...
        make_p('dh_squat', 'Aero squat 120 km/h-nál, \Deltah',   'mm', 'sq',  4.0, 24.0,15.0, 0.0, 35.0, '%.1f', false); ...
        make_p('CoP_0',    'Alap nyomásközéppont, CoP_0',        '%',  'CoP', 42,  58,  50.0, 30,  70,   '%.1f', false) ...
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

function draw_figure(axList, p, ~, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    [hF, hR] = meshgrid(linspace(5, 45, 110), linspace(5, 45, 110));
    stall = (1 ./ (1 + exp(-(hF - (p.h_stall - 1))/1.8))) .* ...
            (1 ./ (1 + exp(-(hR - (p.h_stall - 1))/1.8)));
    CLA = (p.CLA_peak - 0.032*(hF - 14).^2/20 - 0.025*(hR - 22).^2/20 + 0.015*(hR - hF)) .* (0.55 + 0.45*stall);
    CoP = p.CoP_0 + 0.38*(hR - hF) - 0.15*(hF - 20);

    hF_sq = max(5, p.h0_F - p.dh_squat * 1.07);
    hR_sq = max(5, p.h0_R - p.dh_squat * 0.93);
    hF_br = max(5, p.h0_F - 13);
    hR_br = min(45, p.h0_R + 7);

    % Subplot (a): C_L*A contourf
    [C1, h1] = contourf(ax1, hF, hR, CLA, 14, 'LineColor', [0.3 0.3 0.3], 'LineWidth', 0.5, 'HandleVisibility', 'off');
    clabel(C1, h1, 'FontSize', 8.0, 'Color', 'k');
    colormap(ax1, parula);
    cb1 = colorbar(ax1); cb1.Label.String = 'C_LA [m²]';

    wSt = max(0.5, p.h_stall - 5);
    rectangle(ax1, 'Position', [5 5 wSt 40], 'FaceColor', [0.8 0.1 0.1 0.50], 'EdgeColor', S.red, 'LineStyle', '--');
    rectangle(ax1, 'Position', [5 5 40 wSt], 'FaceColor', [0.8 0.1 0.1 0.50], 'EdgeColor', S.red, 'LineStyle', '--');
    plot(ax1, [p.h0_F hF_sq], [p.h0_R hR_sq], '-w', 'LineWidth', 2.6, 'HandleVisibility', 'off');
    plot(ax1, [p.h0_F hF_sq], [p.h0_R hR_sq], '--r', 'LineWidth', 1.9, 'DisplayName', 'Aero squat pálya (0→120 km/h)');
    plot(ax1, [p.h0_F hF_br], [p.h0_R hR_br], '-.k', 'LineWidth', 1.9, 'DisplayName', 'Fékezési bólintás (1.5 g)');
    plot(ax1, p.h0_F, p.h0_R, 'o', 'MarkerFaceColor', 'w', 'MarkerEdgeColor', 'k', 'MarkerSize', 8.5, ...
        'DisplayName', sprintf('Statikus (%.0f/%.0f mm)', p.h0_F, p.h0_R));
    text(ax1, 25, 5 + wSt/2, sprintf('STALL (h < %.0f mm)', p.h_stall), ...
        'Color', 'w', 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'FontSize', 8.5);
    xlabel(ax1, 'Első hasmagasság, h_F [mm]', 'FontWeight', 'bold');
    ylabel(ax1, 'Hátsó hasmagasság, h_R [mm]', 'FontWeight', 'bold');
    title(ax1, 'a) Leszorítóerő-térkép C_LA(h_F, h_R)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northwest', 'FontSize', 8.0);

    % Subplot (b): CoP contourf
    [C2, h2] = contourf(ax2, hF, hR, CoP, 12, 'LineColor', [0.3 0.3 0.3], 'LineWidth', 0.5, 'HandleVisibility', 'off');
    clabel(C2, h2, 'FontSize', 8.0, 'Color', 'k');
    colormap(ax2, parula);
    cb2 = colorbar(ax2); cb2.Label.String = 'CoP elöl [%]';
    plot(ax2, [p.h0_F hF_sq], [p.h0_R hR_sq], '--r', 'LineWidth', 2.0, 'DisplayName', 'Aero squat pálya');
    plot(ax2, [p.h0_F hF_br], [p.h0_R hR_br], '-.k', 'LineWidth', 2.0, 'DisplayName', 'Fékezési bólintás (+rake → CoP előre)');
    plot(ax2, p.h0_F, p.h0_R, 'o', 'MarkerFaceColor', 'w', 'MarkerEdgeColor', 'k', 'MarkerSize', 8.5, 'HandleVisibility', 'off');
    xlabel(ax2, 'Első hasmagasság, h_F [mm]', 'FontWeight', 'bold');
    ylabel(ax2, 'Hátsó hasmagasság, h_R [mm]', 'FontWeight', 'bold');
    title(ax2, 'b) Nyomásközéppont CoP(h_F, h_R) [% elöl]', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northwest', 'FontSize', 8.0);
end
