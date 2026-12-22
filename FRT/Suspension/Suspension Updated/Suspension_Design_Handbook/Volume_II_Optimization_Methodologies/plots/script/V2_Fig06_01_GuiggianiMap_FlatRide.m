function varargout = V2_Fig06_01_GuiggianiMap_FlatRide(varargin)
%V2_FIG06_01_GUIGGIANIMAP_FLATRIDE  Interaktív Guiggiani (rho, eta) modális térkép és Flat Ride.
%   II. kötet, 6. fejezet (fig_v2_6_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 6.1. ábra';
    spec.filePrefix   = 'V2_Fig06_01_Guiggiani_FlatRide';
    spec.title        = 'Guiggiani (\rho, \eta) modális térkép és Olley Flat Ride';
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = false;

    spec.params = [ ...
        make_p('f_f',     'Első ride frekvencia, f_f',          'Hz',  'ff',  1.5,  5.0,  2.60, 0.8, 10.0,'%.2f', true); ...
        make_p('f_r',     'Hátsó ride frekvencia, f_r',         'Hz',  'fr',  1.5,  5.5,  2.95, 0.8, 10.0,'%.2f', true); ...
        make_p('eta_dyn', 'Dinamikai index, \eta = i_y²/(a1a2)','-',   'eta', 0.72, 1.28, 0.85, 0.5, 1.8, '%.2f', true); ...
        make_p('zeta',    'Csillapítási tényező, \zeta',        '-',   'z',   0.10, 0.70, 0.25, 0.05,0.95,'%.2f', true); ...
        make_p('v_ms',    'Haladási sebesség, v',               'm/s', 'v',   8.0,  35.0, 16.0, 2.0, 70.0,'%.1f', false); ...
        make_p('L',       'Tengelytáv, L',                      'm',   'L',   1.525,1.70, 1.55, 1.2, 2.5, '%.3f', false) ...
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

    % (a) Guiggiani (rho, eta) contourf map
    [RHO, ETA] = meshgrid(linspace(0.60, 1.50, 150), linspace(0.70, 1.30, 150));
    A11 = 1 + RHO;
    A12 = 1 - RHO;
    A22 = (1 + RHO) ./ ETA;
    disc = sqrt((A11 - A22).^2 + 4 * (A12.^2) ./ ETA);
    lam1 = 0.5 * ((A11 + A22) - disc);
    lam2 = 0.5 * ((A11 + A22) + disc);
    f_ratio = sqrt(max(lam2, 1e-6) ./ max(lam1, 1e-6));

    [C, hC] = contourf(ax1, RHO, ETA, f_ratio, [1.02 1.05 1.10 1.15 1.20 1.30 1.45 1.65]);
    clabel(C, hC, 'FontSize', 8.0, 'Color', S.slate, 'FontName', S.font);
    colormap(ax1, flipud(parula(64)));

    th = linspace(0, 2*pi, 80);
    fill(ax1, 1.0 + 0.06*cos(th), 1.0 + 0.045*sin(th), S.red, 'FaceAlpha', 0.25, ...
        'EdgeColor', S.red, 'LineWidth', 1.5, 'LineStyle', '--', 'HandleVisibility', 'off');
    plot(ax1, 1.0, 1.0, 'x', 'Color', S.red, 'MarkerSize', 10, 'LineWidth', 2.2, 'HandleVisibility', 'off');
    text(ax1, 0.70, 1.10, {'Elfajult zóna', '(\rho \approx 1, \eta \approx 1)'}, ...
        'Color', S.red, 'FontSize', 8.2, 'FontWeight', 'bold');

    rho_op = (p.f_r / p.f_f)^2;
    plot(ax1, max(0.62, min(1.48, rho_op)), max(0.71, min(1.29, p.eta_dyn)), 'p', ...
        'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 13, 'LineWidth', 1.2, ...
        'DisplayName', sprintf('Aktuális (\\rho=%.2f, \\eta=%.2f)', rho_op, p.eta_dyn));
    xlabel(ax1, 'Merevség-arány, \rho = K_{r,r} / K_{r,f} [-]', 'FontWeight', 'bold');
    ylabel(ax1, 'Dinamikai index, \eta = i_y² / (a_1 a_2) [-]', 'FontWeight', 'bold');
    title(ax1, 'a) Modális frekvencia-szeparáció (f_2 / f_1)', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0.60 1.50]); ylim(ax1, [0.70 1.30]);
    legend(ax1, 'Location', 'southwest', 'FontSize', 8.2);

    % (b) Olley Flat Ride time response
    t  = linspace(0, 1.0, 500);
    dt = p.L / max(p.v_ms, 0.5);
    wf = 2*pi*p.f_f; wr = 2*pi*p.f_r;
    z  = min(0.95, p.zeta);

    zf = exp(-z*wf*t) .* sin(wf*sqrt(1-z^2)*t);
    zr_flat = zeros(size(t)); zr_eq = zeros(size(t));
    idx = t >= dt;
    zr_flat(idx) = exp(-z*wr*(t(idx)-dt)) .* sin(wr*sqrt(1-z^2)*(t(idx)-dt));
    zr_eq(idx)   = exp(-z*wf*(t(idx)-dt)) .* sin(wf*sqrt(1-z^2)*(t(idx)-dt));

    theta_flat = (zr_flat - zf) / p.L * (180/pi) * 0.025;
    theta_eq   = (zr_eq   - zf) / p.L * (180/pi) * 0.025;

    plot(ax2, t, theta_eq,   '--', 'Color', S.red,   'LineWidth', 1.8, ...
        'DisplayName', sprintf('Azonos (f_r = f_f = %.2f Hz)', p.f_f));
    plot(ax2, t, theta_flat, '-',  'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális (f_r = %.2f Hz, f_r/f_f = %.2f)', p.f_r, p.f_r/p.f_f));
    yline(ax2, 0, ':', 'Color', S.gray, 'HandleVisibility', 'off');
    xline(ax2, dt, ':', 'Color', S.navy, 'LineWidth', 1.2, 'HandleVisibility', 'off');
    text(ax2, dt + 0.02, -0.88, sprintf('\\Deltat = %.0f ms', dt*1000), 'Color', S.navy, 'FontSize', 8.5, 'FontWeight', 'bold');
    xlabel(ax2, 'Idő, t [s]', 'FontWeight', 'bold');
    ylabel(ax2, 'Bólintási szög válasz, \theta(t) [°]', 'FontWeight', 'bold');
    title(ax2, sprintf('b) Bólintás-lecsengés (v = %.1f m/s, L = %.2f m)', p.v_ms, p.L), 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 0.9]); ylim(ax2, [-1.15 1.15]);
    legend(ax2, 'Location', 'northeast', 'FontSize', 8.2);
end
