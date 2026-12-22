function generate_vol2_figures_ch01_ch05()
%GENERATE_VOL2_FIGURES_CH01_CH05  Generates 8 publication-grade figures (V2-1.1 .. V2-5.1).
    fprintf('=== Generating Volume II Figures (Ch01 - Ch05) ===\n');
    S = fig_style_v2();

    make_fig_v2_1_1(S);
    make_fig_v2_1_2(S);
    make_fig_v2_2_1(S);
    make_fig_v2_2_2(S);
    make_fig_v2_3_1(S);
    make_fig_v2_3_2(S);
    make_fig_v2_4_1(S);
    make_fig_v2_5_1(S);
    fprintf('=== DONE Ch01 - Ch05 ===\n');
end

%% V2-1.1: ISO 8608 Spatial & Temporal Road PSD
function make_fig_v2_1_1(S)
    fig = S.new_fig(18, 7.6);
    t = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Left: Spatial PSD G_d(n)
    ax1 = nexttile(t); hold(ax1, 'on');
    n = logspace(-2, 1, 300); n0 = 0.1;
    Gd0 = [16e-6, 64e-6, 256e-6, 1024e-6];
    cols = {S.green, S.blue, S.amber, S.red};
    labs = {'ISO A (sima pálya)', 'ISO B (jó aszfalt)', 'ISO C (FS reptéri beton)', 'ISO D (rossz burkolat)'};
    for i = 1:4
        loglog(ax1, n, Gd0(i)*(n/n0).^(-2), 'Color', cols{i}, 'LineWidth', 1.8, 'DisplayName', labs{i});
    end
    set(ax1, 'XScale', 'log', 'YScale', 'log');
    xline(ax1, 0.02, '--', 'Color', S.gray, 'HandleVisibility', 'off');
    xline(ax1, 1.0,  '--', 'Color', S.gray, 'HandleVisibility', 'off');
    text(ax1, 0.12, 3e-2, 'Hullámok (1-50 m)', 'FontSize', 7.5, 'Color', S.slate, 'HorizontalAlignment', 'center');
    text(ax1, 3.2,  3e-2, 'Érdesség (<1 m)', 'FontSize', 7.5, 'Color', S.slate, 'HorizontalAlignment', 'center');
    xlabel(ax1, 'Térbeli frekvencia n [ciklus/m]');
    ylabel(ax1, 'Térbeli PSD, G_d(n) [m^3]');
    title(ax1, 'ISO 8608 térbeli útfelület-spektrum', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'southwest', 'FontSize', 7.5);
    xlim(ax1, [1e-2 1e1]); ylim(ax1, [1e-8 1e-1]);
    S.style_ax(ax1);

    % Right: Temporal PSD S_h(f)
    ax2 = nexttile(t); hold(ax2, 'on');
    f = logspace(-0.5, 1.8, 300);
    patch(ax2, [2.5 4.5 4.5 2.5], [1e-10 1e-10 1e-1 1e-1], S.blue, 'FaceAlpha', 0.10, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    patch(ax2, [13 18 18 13], [1e-10 1e-10 1e-1 1e-1], S.red, 'FaceAlpha', 0.10, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    vs = [10, 20, 30]; ls = {'--', '-', ':'};
    for k = 1:3
        v = vs(k);
        loglog(ax2, f, (64e-6*n0^2)*v.*f.^(-2), ls{k}, 'Color', S.blue, 'LineWidth', 1.6, 'DisplayName', sprintf('ISO B, v=%d m/s', v));
        loglog(ax2, f, (256e-6*n0^2)*v.*f.^(-2), ls{k}, 'Color', S.amber, 'LineWidth', 1.6, 'DisplayName', sprintf('ISO C, v=%d m/s', v));
    end
    set(ax2, 'XScale', 'log', 'YScale', 'log');
    text(ax2, 3.4, 2e-2, 'f_r (2.5-4.5 Hz)', 'FontSize', 7.2, 'Color', S.blue, 'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    text(ax2, 15.5, 2e-2, 'f_{unspr}', 'FontSize', 7.2, 'Color', S.red, 'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    xlabel(ax2, 'Időbeli frekvencia f [Hz]');
    ylabel(ax2, 'Időbeli PSD, S_h(f) [m^2/Hz]');
    title(ax2, 'Sebességfüggő gerjesztési spektrum', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.0, 'NumColumns', 2);
    xlim(ax2, [0.3 60]); ylim(ax2, [1e-10 1e-1]);
    S.style_ax(ax2);

    S.save(fig, 'fig_v2_1_1');
end

%% V2-1.2: Stiffness-Compliance Sweet Spot (3-panel)
function make_fig_v2_1_2(S)
    fig = S.new_fig(19, 6.8);
    t = tiledlayout(fig, 1, 3, 'TileSpacing', 'compact', 'Padding', 'compact');

    Kw = linspace(18, 75, 120); % N/mm
    % Representative normalized losses
    L_mech_B = 0.25 + 0.00055*(Kw - 15).^2;
    L_mech_C = 0.45 + 0.00140*(Kw - 15).^2;
    L_aero   = 18.0 ./ (Kw + 8) + 0.12;
    L_trans  = 9.0 ./ (Kw + 10);
    J_B = 0.35*L_mech_B + 0.45*L_aero + 0.20*L_trans;
    J_C = 0.50*L_mech_C + 0.35*L_aero + 0.15*L_trans;

    % Panel 1: U-curve
    ax1 = nexttile(t); hold(ax1, 'on');
    plot(ax1, Kw, J_B, '-', 'Color', S.blue, 'LineWidth', 2.0, 'DisplayName', 'J_{track} (ISO B)');
    plot(ax1, Kw, J_C, '-', 'Color', S.red,  'LineWidth', 2.0, 'DisplayName', 'J_{track} (ISO C)');
    plot(ax1, Kw, 0.50*L_mech_C, '--', 'Color', S.amber, 'LineWidth', 1.2, 'DisplayName', 'Tapadásveszteség (\sigma_{Fz})');
    plot(ax1, Kw, 0.35*L_aero,   ':',  'Color', S.green, 'LineWidth', 1.4, 'DisplayName', 'Aero-platform veszteség');
    [~, iB] = min(J_B); [~, iC] = min(J_C);
    plot(ax1, Kw(iB), J_B(iB), 'o', 'MarkerFaceColor', S.blue, 'MarkerEdgeColor', 'w', 'MarkerSize', 7, 'HandleVisibility', 'off');
    plot(ax1, Kw(iC), J_C(iC), 's', 'MarkerFaceColor', S.red,  'MarkerEdgeColor', 'w', 'MarkerSize', 7, 'HandleVisibility', 'off');
    xlabel(ax1, 'Kerékmerevség K_w [N/mm]');
    ylabel(ax1, 'Összetett költségfüggvény J [-]');
    title(ax1, 'Sweet Spot U-görbe', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'north', 'FontSize', 7.0);
    S.style_ax(ax1);

    % Panel 2: Pareto Front
    ax2 = nexttile(t); hold(ax2, 'on');
    sigFz = 85 + 1.65*Kw + 0.018*Kw.^2; % N
    dh_aero = 280 ./ (Kw + 12) + 5.4;   % mm
    plot(ax2, sigFz, dh_aero, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'Pareto-front (K_w)');
    idx_pts = [18, 45, 72, 95];
    ev_labs = {'Skidpad', 'Endurance', 'Autocross', 'Aero-Sweeper'};
    ev_cols = {S.green, S.amber, S.blue, S.red};
    for i = 1:4
        plot(ax2, sigFz(idx_pts(i)), dh_aero(idx_pts(i)), 'o', 'MarkerFaceColor', ev_cols{i}, ...
            'MarkerEdgeColor', 'w', 'MarkerSize', 7.5, 'DisplayName', ev_labs{i});
    end
    xlabel(ax2, 'Dinamikus terhelésszórás \sigma_{Fz} [N]');
    ylabel(ax2, 'Aero squat \Delta h_{aero} [mm]');
    title(ax2, 'Pareto-front versenyszámonként', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.2);
    S.style_ax(ax2);

    % Panel 3: 2D Contour J(Kw, zeta)
    ax3 = nexttile(t); hold(ax3, 'on');
    [KW, ZT] = meshgrid(linspace(20, 70, 60), linspace(0.20, 1.15, 60));
    J2D = 0.50*(0.45 + 0.0012*(KW-18).^2 + 1.4*(ZT - 0.58).^2 + 0.08./ZT) + 0.35*(16./(KW+10)) + 0.15*(0.2./(ZT+0.2));
    contourf(ax3, KW, ZT, J2D, 14, 'LineColor', [0.85 0.85 0.85]);
    colormap(ax3, flipud(parula));
    % Forbidden wheel-hop zone (low zeta, high Kw)
    patch(ax3, [48 70 70 48], [0.20 0.20 0.36 0.30], S.red, 'FaceAlpha', 0.35, 'EdgeColor', S.red, 'LineWidth', 1.2);
    text(ax3, 59, 0.26, '3\sigma_{Fz} \geq F_z', 'Color', 'w', 'FontWeight', 'bold', 'FontSize', 7.5, 'HorizontalAlignment', 'center');
    [~, imin] = min(J2D(:)); [r, c] = ind2sub(size(J2D), imin);
    plot(ax3, KW(r,c), ZT(r,c), 'p', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 10);
    xlabel(ax3, 'K_w [N/mm]'); ylabel(ax3, 'Csillapítási tényező \zeta [-]');
    title(ax3, 'Endurance J(K_w, \zeta) térkép', 'FontWeight', 'bold', 'Color', S.navy);
    S.style_ax(ax3);

    S.save(fig, 'fig_v2_1_2');
end

%% V2-2.1: Optimization Paradigms & Sobol Indices
function make_fig_v2_2_1(S)
    fig = S.new_fig(18, 7.6);
    t = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Left: Block diagram
    ax1 = nexttile(t); hold(ax1, 'on'); axis(ax1, [0 10 0 10]); axis(ax1, 'off');
    title(ax1, 'Optimalizálási paradigmák architektúrája', 'FontWeight', 'bold', 'Color', S.navy);
    S.draw_box(ax1, 0.3, 7.8, 4.2, 1.5, {'1. Célérték-kaszkád', 'G-G-V \rightarrow f_r, TLLTD, \zeta \rightarrow Hardver'}, [0.92 0.96 1.0], S.blue, S.navy, 7.3);
    S.draw_box(ax1, 5.4, 7.8, 4.3, 1.5, {'2. Közvetlen Numerikus', 'DOE + NSGA-II / Pattern Search'}, [1.0 0.94 0.94], S.red, S.red, 7.3);
    S.draw_arrow(ax1, 2.4, 7.8, 3.8, 5.5, S.blue, 1.6);
    S.draw_arrow(ax1, 7.5, 7.8, 6.2, 5.5, S.red, 1.6);
    S.draw_box(ax1, 1.5, 3.7, 7.0, 1.8, {'3. Hibrid Kétlépcsős Paradigma (Ajánlott)', 'Fizikai kiindulópont + peremfeltételek \rightarrow Csatolt Pareto'}, [0.91 0.98 0.95], S.green, S.green, 7.8);
    S.draw_arrow(ax1, 5.0, 3.7, 5.0, 2.2, S.navy, 1.6);
    S.draw_box(ax1, 1.8, 0.5, 6.4, 1.6, {'Robusztus FS Optimum', 'E[J] + \lambda\sigma[J] (MMM + QSS/Tranziens LTS)'}, S.navy, S.navy, 'w', 7.8);

    % Right: Sobol indices
    ax2 = nexttile(t); hold(ax2, 'on');
    cats = {'K_w (rugó)', 'ARB-arány', '\zeta (damper)', 'h_{RC} (RC)'};
    Si  = [0.46, 0.24, 0.14, 0.08];
    Int = [0.11, 0.09, 0.06, 0.05];
    b = bar(ax2, 1:4, [Si' Int'], 'stacked', 'BarWidth', 0.58);
    b(1).FaceColor = S.navy;  b(1).DisplayName = 'Elsőrendű hatás (S_i)';
    b(2).FaceColor = S.amber; b(2).DisplayName = 'Kereszt-interakció (S_{Ti} - S_i)';
    set(ax2, 'XTick', 1:4, 'XTickLabel', cats);
    ylabel(ax2, 'Sobol globális érzékenységi index [-]');
    title(ax2, 'Globális érzékenységelemzés (Sobol)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.8);
    ylim(ax2, [0 0.72]);
    S.style_ax(ax2);

    S.save(fig, 'fig_v2_2_1');
end

%% V2-2.2: Pareto Front (Robust vs Deterministic) & MMM Envelope
function make_fig_v2_2_2(S)
    fig = S.new_fig(18, 7.6);
    t = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Left: Pareto front
    ax1 = nexttile(t); hold(ax1, 'on');
    x_p = linspace(0.15, 0.95, 80);
    y_p = 0.18 ./ (x_p + 0.05) + 0.05;
    rng(7);
    xd = x_p + 0.06 + 0.18*rand(size(x_p));
    yd = y_p + 0.08 + 0.25*rand(size(y_p));
    scatter(ax1, xd, yd, 18, S.gray, 'filled', 'MarkerFaceAlpha', 0.45, 'DisplayName', 'DOE mintapontok (LHS)');
    plot(ax1, x_p, y_p, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'Pareto-front (NSGA-II)');
    plot(ax1, 0.56, 0.48, 'd', 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'k', 'MarkerSize', 8, 'DisplayName', 'Célérték-kaszkád');
    plot(ax1, 0.42, 0.43, 'o', 'MarkerFaceColor', S.red,   'MarkerEdgeColor', 'w', 'MarkerSize', 8, 'DisplayName', 'Determinisztikus optimum');
    plot(ax1, 0.48, 0.39, 's', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8, 'DisplayName', 'Robusztus (E + \lambda\sigma)');
    xlabel(ax1, 'Normalizált tapadásveszteség, J_{mech} [-]');
    ylabel(ax1, 'Platform- és fázisveszteség, J_{aero+trans} [-]');
    title(ax1, 'Többkritériumú Pareto-front', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northeast', 'FontSize', 7.2);
    xlim(ax1, [0.1 1.1]); ylim(ax1, [0.1 1.2]);
    S.style_ax(ax1);

    % Right: MMM envelope comparison (12 m/s vs 25 m/s)
    ax2 = nexttile(t); hold(ax2, 'on');
    th = linspace(0, 2*pi, 200);
    Ay1 = 1.65*cos(th); CN1 = 0.42*sin(th) - 0.04*cos(th).^2;
    Ay2 = 2.15*cos(th); CN2 = 0.55*sin(th) - 0.02*cos(th).^2;
    fill(ax2, Ay2, CN2, S.blue, 'FaceAlpha', 0.12, 'EdgeColor', S.blue, 'LineWidth', 1.8, 'DisplayName', 'MMM burkoló (v = 25 m/s, aero)');
    fill(ax2, Ay1, CN1, S.red,  'FaceAlpha', 0.14, 'EdgeColor', S.red,  'LineWidth', 1.8, 'DisplayName', 'MMM burkoló (v = 12 m/s, mech.)');
    yline(ax2, 0, '--', 'Color', S.slate, 'HandleVisibility', 'off');
    xline(ax2, 0, '--', 'Color', S.slate, 'HandleVisibility', 'off');
    plot(ax2, 2.15, -0.02, 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 10, 'DisplayName', 'Optimalizált csúcs (semleges)');
    xlabel(ax2, 'Oldalgyorsulás A_y [g]');
    ylabel(ax2, 'Legyezési nyomatéktényező C_N [-]');
    title(ax2, 'Milliken Moment Method (MMM) burkolók', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.2);
    S.style_ax(ax2);

    S.save(fig, 'fig_v2_2_2');
end

%% V2-3.1: DAA vs 5-Link Multilink (KPI/Scrub Space & Steer Camber)
function make_fig_v2_3_1(S)
    fig = S.new_fig(18, 7.6);
    t = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Left: Feasible (KPI, Scrub) space in 10" 4WD rim
    ax1 = nexttile(t); hold(ax1, 'on');
    patch(ax1, [11 16 16 11], [-2 14 26 8], S.red, 'FaceAlpha', 0.22, 'EdgeColor', S.red, 'LineWidth', 1.8, 'DisplayName', '4WD DAA (korlátozott)');
    patch(ax1, [5 11 11 5],   [2 2 18 18], S.amber, 'FaceAlpha', 0.20, 'EdgeColor', S.amber, 'LineWidth', 1.5, 'DisplayName', '4-linkes osztott alsó');
    patch(ax1, [3.5 9.5 9.5 3.5], [4 4 16 16], S.green, 'FaceAlpha', 0.22, 'EdgeColor', S.green, 'LineWidth', 1.8, 'DisplayName', '5-linkes Multilink (ISA)');
    plot(ax1, 6.2, 10.0, 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 10, 'DisplayName', 'Cél 4WD optimum');
    plot(ax1, 12.2, 8.5, 'o', 'MarkerFaceColor', S.red,   'MarkerEdgeColor', 'w', 'MarkerSize', 7.5, 'DisplayName', 'Tipikus 10" DAA');
    xlabel(ax1, 'Királycsapszeg-dőlés, KPI [°]');
    ylabel(ax1, 'Kormánylegördülési sugár, r_s [mm]');
    title(ax1, 'Elérhető (KPI, r_s) tér 10" agymotoros felniben', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.2);
    xlim(ax1, [2 17]); ylim(ax1, [-4 28]);
    S.style_ax(ax1);

    % Right: Steer camber curves
    ax2 = nexttile(t); hold(ax2, 'on');
    d = linspace(0, 25, 100);
    % Outer wheel camber change: -caster*sin(d) + KPI*(1-cos(d))
    g_out_daa = -6.0*sind(d) + 12.2*(1 - cosd(d));
    g_in_daa  = +6.0*sind(d) + 12.2*(1 - cosd(d));
    g_out_ml  = -6.5*sind(d) + 6.0*(1 - cosd(d));
    g_in_ml   = +6.5*sind(d) + 6.0*(1 - cosd(d));
    plot(ax2, d, g_out_daa, '--', 'Color', S.red,   'LineWidth', 1.9, 'DisplayName', 'DAA külső kerék (KPI=12.2°)');
    plot(ax2, d, g_out_ml,  '-',  'Color', S.green, 'LineWidth', 2.1, 'DisplayName', '5-link ML külső (KPI=6.0°)');
    plot(ax2, d, g_in_daa,  ':',  'Color', S.red,   'LineWidth', 1.5, 'DisplayName', 'DAA belső kerék');
    plot(ax2, d, g_in_ml,   '-.', 'Color', S.green, 'LineWidth', 1.5, 'DisplayName', '5-link ML belső');
    yline(ax2, 0, '-', 'Color', S.gray, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    xlabel(ax2, 'Kormányzott kerékszög \delta [°]');
    ylabel(ax2, 'Kormányzási camber-változás \Delta\gamma [°]');
    title(ax2, 'Kormányzási camber-nyereség: DAA vs. ML', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.2);
    S.style_ax(ax2);

    S.save(fig, 'fig_v2_3_1');
end

%% V2-3.2: Elastokinematic Compliance & Free-Play (DAA vs Multilink)
function make_fig_v2_3_2(S)
    fig = S.new_fig(18, 7.6);
    t = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Left: Compliance toe & camber comparison
    ax1 = nexttile(t); hold(ax1, 'on');
    cats = {'Fék toe [°/kN]', 'Kanyar toe [°/kN]', 'Kanyar camber [°/kN]'};
    vals = [0.18, 0.24, 0.06;   % DAA vs unopt ML vs opt ML
            0.14, 0.19, 0.05;
            0.22, 0.28, 0.26];
    b = bar(ax1, 1:3, vals, 'BarWidth', 0.72);
    b(1).FaceColor = S.blue;  b(1).DisplayName = 'Double A-Arm (DAA)';
    b(2).FaceColor = S.amber; b(2).DisplayName = 'Nem optimalizált ML';
    b(3).FaceColor = S.green; b(3).DisplayName = 'Optimalizált 5-link ML';
    set(ax1, 'XTick', 1:3, 'XTickLabel', cats);
    ylabel(ax1, 'Elasztokinematikai elmozdulás [°/kN]');
    title(ax1, 'Compliance toe és camber (DAA vs. ML)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.4);
    S.style_ax(ax1);

    % Right: Free-play sensitivity (Rensen 2019 trends)
    ax2 = nexttile(t); hold(ax2, 'on');
    fp = linspace(0, 0.15, 60); % mm ball-joint free-play
    plot(ax2, fp, 1.85*fp, '--', 'Color', S.red,   'LineWidth', 1.9, 'DisplayName', 'DAA első toe holtjáték');
    plot(ax2, fp, 0.42*fp, '-',  'Color', S.green, 'LineWidth', 2.1, 'DisplayName', '5-link ML első toe (-77%)');
    plot(ax2, fp, 1.20*fp, ':',  'Color', S.blue,  'LineWidth', 1.8, 'DisplayName', 'DAA hátsó toe holtjáték');
    plot(ax2, fp, 0.30*fp, '-.', 'Color', S.navy,  'LineWidth', 1.8, 'DisplayName', '5-link ML hátsó toe (-75%)');
    xlabel(ax2, 'Gömbfej-holtjáték (free-play) [mm]');
    ylabel(ax2, 'Indukált toe-változás |\Delta\delta_{toe}| [°]');
    title(ax2, 'Holtjáték-érzékenység (Rensen, 2019 alapján)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.3);
    S.style_ax(ax2);

    S.save(fig, 'fig_v2_3_2');
end

%% V2-4.1: Track Width Paradox
function make_fig_v2_4_1(S)
    fig = S.new_fig(18, 7.6);
    t = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    T = linspace(1.00, 1.40, 100);
    % Lateral grip increases with T (lower load transfer), effective slalom radius decreases
    ay_max = 1.82 - 0.16 ./ (T.^1.6);
    R_eff  = 6.80 - 0.5*(T + 0.22); % effective corridor radius
    v_slal = sqrt(ay_max * 9.81 .* R_eff);
    t_skid = 5.20 ./ sqrt(ay_max / ay_max(50));
    t_slal = 1.00 ./ (v_slal / max(v_slal));
    t_90   = 1.00 ./ sqrt((ay_max/ay_max(50)) .* ((9.0 - 0.5*T)/(9.0 - 0.5*1.20)));
    score  = 100 * (0.25*(min(t_skid)./t_skid) + 0.45*(min(t_slal)./t_slal) + 0.30*(min(t_90)./t_90));

    % Left: Dual axis ay_max vs R_eff
    ax1 = nexttile(t); hold(ax1, 'on');
    yyaxis(ax1, 'left');
    plot(ax1, T, ay_max, '-', 'Color', S.blue, 'LineWidth', 2.0, 'DisplayName', 'Max. oldalgyorsulás a_{y,max}(T)');
    ylabel(ax1, 'a_{y,max} [g]', 'Color', S.blue);
    yyaxis(ax1, 'right');
    plot(ax1, T, R_eff, '--', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Effektív szlalom-sugár R_{eff}(T)');
    ylabel(ax1, 'R_{slalom,eff} [m]', 'Color', S.red);
    xline(ax1, 1.05, ':', 'Color', S.amber, 'LineWidth', 1.4, 'DisplayName', 'T_{min,tilt} (60° tilt-test)');
    xlabel(ax1, 'Nyomtáv T [m]');
    title(ax1, 'A nyomtáv-paradoxon fizikai összetevői', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'south', 'FontSize', 7.2);
    S.style_ax(ax1);

    % Right: Normalized lap times & composite FS score
    ax2 = nexttile(t); hold(ax2, 'on');
    patch(ax2, [1.15 1.24 1.24 1.15], [97.5 97.5 100.3 100.3], S.green, 'FaceAlpha', 0.14, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    plot(ax2, T, 100*min(t_skid)./t_skid, '--', 'Color', S.blue,  'LineWidth', 1.6, 'DisplayName', 'Skidpad (szélesebb jobb)');
    plot(ax2, T, 100*min(t_slal)./t_slal, '-.', 'Color', S.red,   'LineWidth', 1.6, 'DisplayName', 'Szlalom (keskenyebb jobb)');
    plot(ax2, T, score,                   '-',  'Color', S.navy,  'LineWidth', 2.3, 'DisplayName', 'Összetett FS pontszám');
    [~, im] = max(score);
    plot(ax2, T(im), score(im), 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 10, 'DisplayName', sprintf('Optimum T^* = %.2f m', T(im)));
    xlabel(ax2, 'Nyomtáv T [m]');
    ylabel(ax2, 'Relatív teljesítmény / pontszám [%]');
    title(ax2, 'Versenyszám-súlyozott nyomtáv-optimum', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'south', 'FontSize', 7.2);
    ylim(ax2, [97.5 100.4]);
    S.style_ax(ax2);

    S.save(fig, 'fig_v2_4_1');
end

%% V2-5.1: Global Stiffness Knee & Lagrange Compliance Budget
function make_fig_v2_5_1(S)
    fig = S.new_fig(18, 7.6);
    t = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Left: K_ch Diminishing-Returns Knee (exact 2-node formula from Ch05)
    ax1 = nexttile(t); hold(ax1, 'on');
    Kf = 400; Kr = 250; Ktot = Kf + Kr; wF = 0.48;
    ratio = linspace(0.4, 15, 200);
    Kch = ratio * Ktot;
    lltd_rig = Kf / Ktot;
    % 2-node exact authority
    Tch = (wF/Kf - (1-wF)/Kr) ./ (1./Kch + 1/Kf + 1/Kr);
    lltd_eff = wF - Tch;
    auth = 100 * (lltd_eff - wF) / (lltd_rig - wF);
    dauth = gradient(auth, Kch/1000); % % per 1000 Nm/deg

    patch(ax1, [3 5 5 3], [60 60 102 102], S.green, 'FaceAlpha', 0.14, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    yyaxis(ax1, 'left');
    plot(ax1, ratio, auth, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'LLTD hangolhatóság A_{LLTD} [%]');
    ylabel(ax1, 'Hangolhatóság A_{LLTD} [%]', 'Color', S.navy);
    ylim(ax1, [62 101]);
    yyaxis(ax1, 'right');
    plot(ax1, ratio, dauth, '--', 'Color', S.red, 'LineWidth', 1.7, 'DisplayName', 'Határhaszon [%/1000 Nm/°]');
    ylabel(ax1, 'Határhaszon [%/1000 Nm/°]', 'Color', S.red);
    ylim(ax1, [0 35]);
    text(ax1, 4.0, 26, 'Töréspont (3-5x)', 'Color', S.green, 'FontWeight', 'bold', 'FontSize', 7.8, 'HorizontalAlignment', 'center');
    xlabel(ax1, 'Vázmerevség-arány, K_{ch} / K_{\phi,tot} [-]');
    title(ax1, 'Csökkenő hozadék töréspontja (Knee)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'east', 'FontSize', 7.2);
    S.style_ax(ax1);

    % Right: Series Compliance Budget (Equal vs Lagrange) + eta_stiff
    ax2 = nexttile(t); hold(ax2, 'on');
    r_inst = linspace(1, 12, 150);
    eta_st = 100 * r_inst ./ (r_inst + 1);
    plot(ax2, r_inst, eta_st, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', '\eta_{stiff} = K_{inst}/(K_{inst}+K_w)');
    yline(ax2, 85, '--', 'Color', S.green, 'LineWidth', 1.4, 'DisplayName', 'Cél: \eta_{stiff} \geq 85% (K_{inst} \geq 5.7 K_w)');
    plot(ax2, 88.9/40, 68.97, 'o', 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'k', 'MarkerSize', 8, 'DisplayName', 'Egyenlő tömeg (69.0%)');
    plot(ax2, 93.4/40, 70.02, 's', 'MarkerFaceColor', S.red,   'MarkerEdgeColor', 'w', 'MarkerSize', 8, 'DisplayName', 'Lagrange m_i^* \propto c_i^{-1/2} (+5.1% K_{inst})');
    plot(ax2, 7.5, 88.2, 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 10, 'DisplayName', 'Triangulált + Lagrange cél');
    xlabel(ax2, 'Beépítési merevségarány, K_{install} / K_w [-]');
    ylabel(ax2, 'Átviteli hatásfok \eta_{stiff} [%]');
    title(ax2, 'Soros Compliance Budget és \eta_{stiff}', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southeast', 'FontSize', 7.1);
    ylim(ax2, [45 96]);
    S.style_ax(ax2);

    S.save(fig, 'fig_v2_5_1');
end
