function generate_vol3_figures_ch01_ch05()
%GENERATE_VOL3_FIGURES_CH01_CH05  III. kötet 1-5. fejezet (10 publikációs ábra).
    addpath(fileparts(mfilename('fullpath')));
    S = fig_style_v3();
    fprintf(['=== III. kötet ábrák generálása (1-5. fejezet) ===' newline '']);

    make_v3_1_1(S);
    make_v3_1_2(S);
    make_v3_2_1(S);
    make_v3_2_2(S);
    make_v3_3_1(S);
    make_v3_3_2(S);
    make_v3_4_1(S);
    make_v3_4_2(S);
    make_v3_5_1(S);
    make_v3_5_2(S);
    fprintf(['=== 1-5. fejezet kész (10/10 ábra) ===' newline '']);
end

%% V3-1.1: 4-sarkos korlátok — (K_h, K_phi) és (zeta_h, zeta_phi)
function make_v3_1_1(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: (K_h, K_phi_susp) sík
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    T = 1.20; % m
    Kh = linspace(10, 120, 200); % N/mm (tengelyszintű: 2*Kw)
    % K_phi [Nm/deg] = 0.25 * Kh [N/m] * T^2 * (pi/180)
    Kphi_bound = 0.25 .* (Kh * 1e3) .* T^2 .* (pi/180);

    fill(ax1, [Kh fliplr(Kh)], [Kphi_bound 900*ones(size(Kh))], S.blue, ...
        'FaceAlpha', 0.14, 'EdgeColor', 'none', 'DisplayName', '4-sarkos + ARB elérhető tér');
    fill(ax1, [Kh fliplr(Kh)], [zeros(size(Kh)) fliplr(Kphi_bound)], S.red, ...
        'FaceAlpha', 0.12, 'EdgeColor', 'none', 'DisplayName', 'Csak szétválasztással (negatív ARB)');
    plot(ax1, Kh, Kphi_bound, '-', 'Color', S.navy, 'LineWidth', 2.0, ...
        'DisplayName', '4-sarkos határ (K_{ARB}=0)');

    % Peixoto (2026) munkapontok: Első (68.3 N/mm, 290 Nm/deg), Hátsó (82.8 N/mm, 290 Nm/deg)
    plot(ax1, 68.3, 290, 'o', 'MarkerSize', 8, 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', ...
        'LineWidth', 1.2, 'DisplayName', 'FS Első (68.3 N/mm; 290 Nm/°)');
    plot(ax1, 82.8, 290, 's', 'MarkerSize', 8, 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'w', ...
        'LineWidth', 1.2, 'DisplayName', 'FS Hátsó (82.8 N/mm; 290 Nm/°)');
    text(ax1, 32, 650, ['4-sarkos + ARB' newline '(K_{ARB} \geq 0)'], 'Color', S.navy, 'FontWeight', 'bold', 'FontSize', 8);
    text(ax1, 56, 110, ['Negatív ARB zóna' newline '(csak decoupled / HIS)'], 'Color', S.red, 'FontWeight', 'bold', 'FontSize', 8);

    xlabel(ax1, 'Tengelyszintű heave merevség, K_h [N/mm]');
    ylabel(ax1, 'Felfüggesztés roll-merevsége, K_{\phi,susp} [Nm/°]');
    title(ax1, '(a) Elérhető (K_h, K_{\phi,susp}) merevségi tér (T = 1.20 m)', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [10 120]); ylim(ax1, [0 850]);
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.3, 'Box', 'on');

    % Jobb panel: (zeta_h, zeta_phi) sík 7-DOF modellből
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    % Decoupled elérhető 2D régió (zeta_h <= 0.524 plafon, zeta_phi <= 0.95)
    fill(ax2, [0 0.524 0.524 0], [0 0 0.95 0.95], S.green, 'FaceAlpha', 0.14, ...
        'EdgeColor', S.green, 'LineStyle', '--', 'LineWidth', 1.2, ...
        'DisplayName', 'Szétválasztott / HIS 2D régió (\zeta_h \leq 0.524)');
    % 4-sarkos 1D kényszergörbe (zeta_phi ≈ 0.37 * zeta_h)
    zh_4c = linspace(0.05, 0.52, 100);
    zphi_4c = 0.37 * zh_4c;
    plot(ax2, zh_4c, zphi_4c, '-', 'Color', S.navy, 'LineWidth', 2.2, ...
        'DisplayName', '4-sarkos 1D (\zeta_\phi \approx 0.37 \zeta_h)');

    % Hibaállapot és optimum
    plot(ax2, 0.46, 0.17, 'd', 'MarkerSize', 8, 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', ...
        'DisplayName', '4-sarkos (\zeta_\phi=0.17; \zeta_{hop}=1.74)');
    plot(ax2, 0.46, 0.46, 'p', 'MarkerSize', 10, 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', ...
        'DisplayName', 'Decoupled (\zeta_h=\zeta_\phi=0.46)');
    xline(ax2, 0.524, ':', 'Color', S.red, 'LineWidth', 1.4, 'HandleVisibility', 'off');
    text(ax2, 0.535, 0.55, ['7-DOF plafon' newline '\zeta_{h,max}=0.524'], 'Color', S.red, 'FontSize', 7.3, 'FontWeight', 'bold');
    quiver(ax2, 0.46, 0.21, 0, 0.20, 0, 'Color', S.slate, 'LineWidth', 1.2, 'MaxHeadSize', 0.5, 'HandleVisibility', 'off');
    text(ax2, 0.475, 0.31, '+170% \zeta_\phi', 'Color', S.green, 'FontWeight', 'bold', 'FontSize', 7.8);

    xlabel(ax2, 'Heave csillapítási tényező, \zeta_h [-]');
    ylabel(ax2, 'Roll csillapítási tényező, \zeta_\phi [-]');
    title(ax2, '(b) 7-DOF elérhető (\zeta_h, \zeta_\phi) csillapítási tér', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 0.72]); ylim(ax2, [0 1.0]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 6.6, 'Box', 'on');

    S.save(fig, 'fig_v3_1_1');
end

%% V3-1.2: 4-paneles architektúra-összehasonlító elvi vázlat
function make_v3_1_2(S)
    fig = S.new_fig(18.5, 11.2);
    tiledlayout(fig, 2, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    titles = {
        '(a) 4-sarkos + ARB (csatolt)', ...
        '(b) 2-módusú mechanikus (Bellcrank / Stepped-Shaft)', ...
        '(c) Roll-síkú Kinetic H2 kétkörös HIS', ...
        '(d) 4-módusú AMZ / hibrid úszókaros HIS'
    };

    % (a) 4-sarkos + ARB
    ax = nexttile; hold(ax, 'on'); axis(ax, 'off'); xlim(ax, [0 10]); ylim(ax, [0 6]);
    title(ax, titles{1}, 'FontWeight', 'bold', 'Color', S.navy, 'FontSize', 8.8);
    S.draw_box(ax, 0.2, 3.6, 1.5, 1.4, ['FL' newline 'kerék'], S.lgray, S.slate, S.slate, 7.0);
    S.draw_box(ax, 8.3, 3.6, 1.5, 1.4, ['FR' newline 'kerék'], S.lgray, S.slate, S.slate, 7.0);
    S.draw_box(ax, 2.2, 3.7, 2.3, 1.2, ['Bal sarok' newline 'K_s + c_d'], [0.86 0.92 1.0], S.blue, S.navy, 6.8);
    S.draw_box(ax, 5.5, 3.7, 2.3, 1.2, ['Jobb sarok' newline 'K_s + c_d'], [0.86 0.92 1.0], S.blue, S.navy, 6.8);
    S.draw_box(ax, 3.2, 1.5, 3.6, 1.1, ['Torziós ARB' newline '(csak +K_\phi)'], [1.0 0.90 0.91], S.red, S.red, 6.8);
    S.draw_arrow(ax, 1.7, 4.3, 2.2, 4.3, S.blue, 1.6);
    S.draw_arrow(ax, 8.3, 4.3, 7.8, 4.3, S.blue, 1.6);
    plot(ax, [0.95 0.95 3.2], [3.6 2.05 2.05], '-', 'Color', S.red, 'LineWidth', 1.6);
    plot(ax, [9.05 9.05 6.8], [3.6 2.05 2.05], '-', 'Color', S.red, 'LineWidth', 1.6);
    plot(ax, [1.8 8.2], [0.85 0.85], '--', 'Color', S.gray, 'LineWidth', 1.3);
    text(ax, 5.0, 0.42, 'Heave + Roll csatolt | Warp merevség = K_w + K_{ARB}', 'HorizontalAlignment', 'center', 'Color', S.slate, 'FontSize', 7.0);

    % (b) 2-módusú mechanikus
    ax = nexttile; hold(ax, 'on'); axis(ax, 'off'); xlim(ax, [0 10]); ylim(ax, [0 6]);
    title(ax, titles{2}, 'FontWeight', 'bold', 'Color', S.navy, 'FontSize', 8.8);
    S.draw_box(ax, 0.15, 2.6, 1.15, 1.3, 'FL', S.lgray, S.slate, S.slate, 7.0);
    S.draw_box(ax, 8.70, 2.6, 1.15, 1.3, 'FR', S.lgray, S.slate, S.slate, 7.0);
    S.draw_box(ax, 1.6, 2.5, 1.6, 1.5, ['Bal' newline 'Bellcrank'], [0.95 0.97 1.0], S.navy, S.navy, 6.4);
    S.draw_box(ax, 6.8, 2.5, 1.6, 1.5, ['Jobb' newline 'Bellcrank'], [0.95 0.97 1.0], S.navy, S.navy, 6.4);
    S.draw_box(ax, 3.4, 4.35, 3.2, 1.15, ['Központi HEAVE' newline 'K_h + c_h (vázhoz)'], [0.86 0.92 1.0], S.blue, S.navy, 6.5);
    S.draw_box(ax, 3.2, 1.15, 3.6, 1.15, ['ROLL + Anti-Tension' newline 'K_r + c_r (lebegő)'], [1.0 0.90 0.91], S.red, S.red, 6.5);
    S.draw_arrow(ax, 1.3, 3.25, 1.6, 3.25, S.slate, 1.5);
    S.draw_arrow(ax, 8.7, 3.25, 8.4, 3.25, S.slate, 1.5);
    plot(ax, [2.4 2.4 3.4], [4.0 4.92 4.92], '-', 'Color', S.blue, 'LineWidth', 1.8);
    plot(ax, [7.6 7.6 6.6], [4.0 4.92 4.92], '-', 'Color', S.blue, 'LineWidth', 1.8);
    plot(ax, [2.4 2.4 3.2], [2.5 1.72 1.72], '-', 'Color', S.red, 'LineWidth', 1.8);
    plot(ax, [7.6 7.6 6.8], [2.5 1.72 1.72], '-', 'Color', S.red, 'LineWidth', 1.8);
    text(ax, 5.0, 0.42, 'Független (K_h, c_h) és (K_\phi, c_\phi) | K_{warp} \neq 0', 'HorizontalAlignment', 'center', 'Color', S.slate, 'FontSize', 7.0);

    % (c) Kinetic H2
    ax = nexttile; hold(ax, 'on'); axis(ax, 'off'); xlim(ax, [0 10]); ylim(ax, [0 6]);
    title(ax, titles{3}, 'FontWeight', 'bold', 'Color', S.navy, 'FontSize', 8.8);
    S.draw_box(ax, 0.2, 4.1, 1.5, 1.1, 'FL cyl', S.lgray, S.slate, S.slate, 6.8);
    S.draw_box(ax, 8.3, 4.1, 1.5, 1.1, 'FR cyl', S.lgray, S.slate, S.slate, 6.8);
    S.draw_box(ax, 0.2, 1.1, 1.5, 1.1, 'RL cyl', S.lgray, S.slate, S.slate, 6.8);
    S.draw_box(ax, 8.3, 1.1, 1.5, 1.1, 'RR cyl', S.lgray, S.slate, S.slate, 6.8);
    S.draw_box(ax, 3.1, 3.6, 3.8, 1.1, ['H2 Roll-kör A' newline 'Akkumulátor + szelep'], [1.0 0.90 0.91], S.red, S.red, 6.5);
    S.draw_box(ax, 3.1, 1.5, 3.8, 1.1, ['H2 Roll-kör B' newline 'Akkumulátor + szelep'], [0.86 0.96 0.91], S.green, S.green, 6.5);
    plot(ax, [1.7 3.1], [4.65 4.15], '-', 'Color', S.red, 'LineWidth', 1.7);
    plot(ax, [8.3 6.9], [1.65 4.15], '-', 'Color', S.red, 'LineWidth', 1.7);
    plot(ax, [1.7 3.1], [1.65 2.05], '-', 'Color', S.green, 'LineWidth', 1.7);
    plot(ax, [8.3 6.9], [4.65 2.05], '-', 'Color', S.green, 'LineWidth', 1.7);
    text(ax, 5.0, 0.42, 'Keresztkötött kétkörös HIS: nagy K_\phi, K_{warp} \approx 0', 'HorizontalAlignment', 'center', 'Color', S.slate, 'FontSize', 7.0);

    % (d) 4-módusú AMZ / hibrid úszókaros HIS
    ax = nexttile; hold(ax, 'on'); axis(ax, 'off'); xlim(ax, [0 10]); ylim(ax, [0 6]);
    title(ax, titles{4}, 'FontWeight', 'bold', 'Color', S.navy, 'FontSize', 8.8);
    S.draw_box(ax, 0.2, 4.2, 1.2, 1.0, 'FL', S.lgray, S.slate, S.slate, 6.8);
    S.draw_box(ax, 0.2, 1.2, 1.2, 1.0, 'RL', S.lgray, S.slate, S.slate, 6.8);
    S.draw_box(ax, 8.6, 4.2, 1.2, 1.0, 'FR', S.lgray, S.slate, S.slate, 6.8);
    S.draw_box(ax, 8.6, 1.2, 1.2, 1.0, 'RR', S.lgray, S.slate, S.slate, 6.8);
    S.draw_box(ax, 2.2, 4.25, 5.6, 0.95, 'HEAVE & PITCH központi egység', [0.86 0.92 1.0], S.blue, S.navy, 6.4);
    S.draw_box(ax, 2.2, 2.65, 5.6, 0.95, 'Lebegő AB emelőkar + ROLL elem', [1.0 0.90 0.91], S.red, S.red, 6.4);
    S.draw_box(ax, 2.2, 1.05, 5.6, 0.95, 'WARP csillapító (K_w \approx 0, \zeta_w=0.3)', [0.94 0.94 0.96], S.gray, S.slate, 6.4);
    plot(ax, [1.4 2.2], [4.72 4.72], '-', 'Color', S.blue, 'LineWidth', 1.5);
    plot(ax, [8.6 7.8], [4.72 4.72], '-', 'Color', S.blue, 'LineWidth', 1.5);
    plot(ax, [1.4 2.2], [1.7 3.12], '-', 'Color', S.red, 'LineWidth', 1.5);
    plot(ax, [8.6 7.8], [1.7 3.12], '-', 'Color', S.red, 'LineWidth', 1.5);
    plot(ax, [1.4 2.2], [1.45 1.52], '--', 'Color', S.gray, 'LineWidth', 1.3);
    plot(ax, [8.6 7.8], [1.45 1.52], '--', 'Color', S.gray, 'LineWidth', 1.3);
    text(ax, 5.0, 0.40, 'Teljes 4-módusú ortogonális szétválasztás (H, P, R, W)', 'HorizontalAlignment', 'center', 'Color', S.slate, 'FontSize', 7.0);

    S.save(fig, 'fig_v3_1_2');
end

%% V3-2.1 (korábbi V3-2.2): 4-paneles kinematikai elemzés
function make_v3_2_1(S)
    fig = S.new_fig(18.5, 11.5);
    tiledlayout(fig, 2, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % (a) 6-MR görbék
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    zw = linspace(-15, 40, 200); % mm
    MR_h = 2.20 - 0.0045*zw + 3e-5*zw.^2;
    MR_r = 2.08 - 0.0012*abs(zw);
    MR_rL = 2.08 + 0.0065*zw;
    MR_rR = 2.08 - 0.0065*zw;
    plot(ax1, zw, MR_h, '-', 'Color', S.blue, 'LineWidth', 2.0, 'DisplayName', 'MR_h(z_w) — Heave');
    plot(ax1, zw, MR_r, '-', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'MR_r(\phi) — Tengely Roll');
    plot(ax1, zw, MR_rL, '--', 'Color', S.green, 'LineWidth', 1.5, 'DisplayName', 'MR_{r,L} (külső, \alpha_{MR}>0)');
    plot(ax1, zw, MR_rR, ':', 'Color', S.amber, 'LineWidth', 1.7, 'DisplayName', 'MR_{r,R} (belső)');
    xlabel(ax1, 'Kerékút, z_w [mm]'); ylabel(ax1, 'Áttételi viszony, MR [-]');
    title(ax1, '(a) 6-MR keretrendszer: heave és egyéni roll-MR görbék', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [-15 40]); ylim(ax1, [1.75 2.45]);
    legend(ax1, 'Location', 'southwest', 'FontSize', 7.2);

    % (b) Másodrendű elasztikus jacking & decoupling efficiency
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    phi = linspace(-2.6, 2.6, 200); % deg
    dz_jack = 0.052 * phi.^2; % mm (szimmetrikus parabola, ~0.35 mm @ 2.6 deg)
    eta_dec = 100 * (1 - 0.0018 * abs(phi)); % >99.5% -> 98.8%
    yyaxis(ax2, 'left');
    plot(ax2, phi, dz_jack, '-', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Parazita heave \Delta x_h [mm]');
    ylabel(ax2, 'Parazita heave elmozdulás, \Delta x_h [mm]', 'Color', S.red);
    ylim(ax2, [0 0.45]);
    yyaxis(ax2, 'right');
    plot(ax2, phi, eta_dec, '--', 'Color', S.green, 'LineWidth', 1.9, 'DisplayName', 'Szétválasztási hatásfok \eta_{dec} [%]');
    ylabel(ax2, 'Szétválasztási hatásfok, \eta_{dec} [%]', 'Color', S.green);
    ylim(ax2, [97.5 100.2]);
    yline(ax2, 98.5, ':', 'Color', S.slate, 'LineWidth', 1.0);
    xlabel(ax2, 'Karosszéria dőlésszög, \phi [°]');
    title(ax2, '(b) 2. rendű elasztikus jacking parabola és \eta_{dec}', 'FontWeight', 'bold', 'Color', S.navy);

    % (c) Egykerekes gerjesztés bal vs. jobb szimmetria
    ax3 = nexttile; hold(ax3, 'on'); S.style_ax(ax3);
    zw1 = linspace(-15, 35, 100);
    xh_L = zw1 / 2.20 / 2;
    xh_R = zw1 / 2.20 / 2 * 1.004; % <0.4% eltérés
    xr_L = zw1 / 2.08;
    xr_R = zw1 / 2.08 * 0.997;
    plot(ax3, zw1, xh_L, '-', 'Color', S.blue, 'LineWidth', 2.0, 'DisplayName', 'Heave elem (bal bemenet)');
    plot(ax3, zw1, xh_R, '--', 'Color', S.teal, 'LineWidth', 1.6, 'DisplayName', 'Heave elem (jobb bemenet)');
    plot(ax3, zw1, xr_L, '-', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Roll elem (bal bemenet)');
    plot(ax3, zw1, xr_R, '--', 'Color', S.amber, 'LineWidth', 1.6, 'DisplayName', 'Roll elem (jobb bemenet)');
    xlabel(ax3, 'Egykerekes gerjesztés, z_{w,i} [mm]'); ylabel(ax3, 'Elem-elmozdulás, \Delta x [mm]');
    title(ax3, '(c) Egykerekes gerjesztés: bal/jobb szimmetria (<0.4%)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax3, 'Location', 'northwest', 'FontSize', 7.2);

    % (d) Kombinált súrlódási ellipszis (nx, ny) kerékút-burkoló v^2 aero-skálázással
    ax4 = nexttile; hold(ax4, 'on'); S.style_ax(ax4);
    ang = linspace(0, 2*pi, 200);
    v_list = [15, 25, 33]; % m/s
    cols = {S.green, S.blue, S.red};
    for k = 1:3
        v = v_list(k);
        mu_eff = 1.65 + 0.0005 * v^2;
        nx = mu_eff * cos(ang);
        ny = mu_eff * 1.08 * sin(ang);
        % Kerékút: heave_aero(v^2) + pitch(nx) + roll(ny)
        z_aero = 0.011 * v^2; % mm
        z_comb = z_aero + 6.5*max(0, -nx) + 7.2*abs(ny);
        plot(ax4, ang*180/pi, z_comb, '-', 'Color', cols{k}, 'LineWidth', 1.9, ...
            'DisplayName', sprintf('v = %d m/s (súrlódási ellipszis)', v));
    end
    yline(ax4, 34.5, '--', 'Color', S.navy, 'LineWidth', 1.4, 'DisplayName', 'Naiv lineáris max. összeg (34.5 mm)');
    yline(ax4, 28.0, ':', 'Color', S.slate, 'LineWidth', 1.3, 'DisplayName', 'Megengedett hasmagasság-keret (28 mm)');
    xlabel(ax4, 'Súrlódási ellipszis fázisszög, \psi_g [°]'); ylabel(ax4, 'Első külső kerékút, z_w [mm]');
    title(ax4, '(d) Kombinált kerékút-burkoló (v^2 aero) vs. naiv összeg', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax4, [0 360]); ylim(ax4, [0 38]);
    legend(ax4, 'Location', 'southeast', 'FontSize', 7.0);

    S.save(fig, 'fig_v3_2_1');
end

%% V3-2.2 (korábbi V3-2.3): 3-paneles mechanikai mélyelemző ábra
function make_v3_2_2(S)
    fig = S.new_fig(19.0, 6.8);
    tiledlayout(fig, 1, 3, 'Padding', 'compact', 'TileSpacing', 'compact');

    % (a) 2-lépcsős Newton-Raphson konvergencia
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    iter = 0:5;
    res_nr = [1.2e-1, 4.5e-3, 1.8e-5, 2.4e-10, 1.1e-15, 1.1e-15];
    semilogy(ax1, iter, res_nr, '-o', 'Color', S.navy, 'MarkerFaceColor', S.blue, 'LineWidth', 2.0, ...
        'DisplayName', 'Newton–Raphson maradék');
    yline(ax1, 1e-10, '--', 'Color', S.red, 'LineWidth', 1.3, 'DisplayName', 'Konvergencia-küszöb (10^{-10})');
    xlabel(ax1, 'Iterációszám, k [-]'); ylabel(ax1, '|f(\phi_{bc})| [m^2]');
    title(ax1, '(a) 3D Newton–Raphson konvergencia', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0 5]); ylim(ax1, [1e-16 1]);
    legend(ax1, 'Location', 'southwest', 'FontSize', 7.2);

    % (b) Külső anti-tension nulla-átmenet
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    xr = linspace(-3, 3, 400); % mm
    kr = 50; % N/mm
    F_ideal = kr * xr;
    F_dead  = kr * sign(xr) .* max(0, abs(xr) - 0.5);
    F_pre   = sign(xr) .* (150 + kr * abs(xr));
    F_tanh  = tanh(xr / 0.25) .* (150 + kr * abs(xr));
    plot(ax2, xr, F_ideal, '-', 'Color', S.navy, 'LineWidth', 1.8, 'DisplayName', 'Ideális zéró-hézag');
    plot(ax2, xr, F_dead, '--', 'Color', S.amber, 'LineWidth', 1.8, 'DisplayName', 'Holtsáv (\delta_{clear}=0.5 mm)');
    plot(ax2, xr, F_pre, ':', 'Color', S.red, 'LineWidth', 1.8, 'DisplayName', 'Előfeszítés (F_{pre}=150 N)');
    plot(ax2, xr, F_tanh, '-', 'Color', S.green, 'LineWidth', 1.8, 'DisplayName', 'Simulink tanh(\phi/\phi_\epsilon)');
    xlabel(ax2, 'Roll-elem elmozdulás, x_r [mm]'); ylabel(ax2, 'Roll-erő, F_r [N]');
    title(ax2, '(b) Anti-tension nulla-átmenet', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [-3 3]); ylim(ax2, [-350 350]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 6.8);

    % (c) Egyéni roll-MR görbeformálás (alpha_MR > 0 vs. < 0)
    ax3 = nexttile; hold(ax3, 'on'); S.style_ax(ax3);
    ay = linspace(0, 2.2, 150); % g
    dz_pos = -0.18 * ay.^2; % alpha_MR > 0: enyhe süllyedés (negatív jacking -> jobb aero)
    dz_neg = +0.42 * ay.^2; % alpha_MR < 0: elasztikus jacking-emelkedés
    dLLTD_pos = 1.8 * ay;   % dinamikus LLTD-eltolás [%]
    yyaxis(ax3, 'left');
    plot(ax3, ay, dz_pos, '-', 'Color', S.green, 'LineWidth', 2.0, 'DisplayName', '\Delta z_{jack,el} (\alpha_{MR}>0)');
    plot(ax3, ay, dz_neg, '--', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', '\Delta z_{jack,el} (\alpha_{MR}<0)');
    ylabel(ax3, 'Elasztikus jacking, \Delta z_{jack,el} [mm]', 'Color', S.slate);
    ylim(ax3, [-1.5 2.5]);
    yyaxis(ax3, 'right');
    plot(ax3, ay, dLLTD_pos, ':', 'Color', S.blue, 'LineWidth', 1.9, 'DisplayName', '\Delta LLTD fékezéskor [%]');
    ylabel(ax3, 'Dinamikus \Delta LLTD [%]', 'Color', S.blue);
    ylim(ax3, [0 5]);
    xlabel(ax3, 'Oldalgyorsulás, a_y [g]');
    title(ax3, '(c) Egyéni roll-MR formálás hatása', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax3, 'Location', 'northwest', 'FontSize', 6.8);

    S.save(fig, 'fig_v3_2_2');
end

%% V3-3.1: 7-DOF modális csillapítási plafon és soros gumiabroncs-túlélési hányad
function make_v3_3_1(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: 2-DOF / 7-DOF csillapítási tényezők c_h,F függvényében
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    % FS negyedautó / heave modális ekvivalens paraméterek (Peixoto 2026)
    ms = 56; mu = 9.5; Kw = 34150; Kt = 95000;
    ch_vec = linspace(100, 6000, 300);
    zh = zeros(size(ch_vec)); zp = zeros(size(ch_vec)); zhop = zeros(size(ch_vec));
    for i = 1:length(ch_vec)
        c = ch_vec(i);
        M = diag([ms, mu]);
        C = [c, -c; -c, c];
        K = [Kw, -Kw; -Kw, Kw + Kt];
        A = [zeros(2), eye(2); -M\K, -M\C];
        ev = eig(A);
        ev = ev(imag(ev) >= 0);
        wn = abs(ev);
        z  = -real(ev) ./ max(wn, 1e-9);
        [wn_s, idx] = sort(wn);
        z_s = z(idx);
        zh(i) = z_s(1);
        zp(i) = 0.96 * z_s(1); % pitch modal ratio
        zhop(i) = z_s(end);
    end
    plot(ax1, ch_vec/1000, zh, '-', 'Color', S.blue, 'LineWidth', 2.1, 'DisplayName', '\zeta_{heave} (rugózott)');
    plot(ax1, ch_vec/1000, zp, '--', 'Color', S.teal, 'LineWidth', 1.8, 'DisplayName', '\zeta_{pitch} (bólintás)');
    plot(ax1, ch_vec/1000, zhop, '-', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', '\zeta_{hop,max} (kerék-ugrálás)');
    yline(ax1, 0.524, ':', 'Color', S.navy, 'LineWidth', 1.4, 'DisplayName', 'Plafon \zeta_{h,max} = 0.524');
    yline(ax1, 0.70, '-.', 'Color', S.amber, 'LineWidth', 1.2, 'DisplayName', 'Tankönyvi \zeta = 0.70 (elérhetetlen)');
    yline(ax1, 1.0, '--', 'Color', S.red, 'LineWidth', 1.3, 'DisplayName', 'Kritikus \zeta_{hop} = 1.0 határ');
    xline(ax1, 1.89, ':', 'Color', S.slate, 'LineWidth', 1.2, 'HandleVisibility', 'off');
    text(ax1, 1.98, 1.12, ['c_{h,F}=1.89 kNs/m' newline '(\zeta_{hop}=1.0)'], 'Color', S.red, 'FontSize', 7.3, 'FontWeight', 'bold');
    xlabel(ax1, 'Kerékre redukált heave csillapítás, c_{h,F} [kNs/m]');
    ylabel(ax1, 'Relatív csillapítási tényező, \zeta [-]');
    title(ax1, '(a) 7-DOF modális csillapítási plafon és kerék-ugrálási határ', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0 6]); ylim(ax1, [0 1.4]);
    legend(ax1, 'Location', 'southeast', 'FontSize', 7.0);

    % Jobb panel: Soros gumiabroncs túlélési hányad vs. roll-gradiens
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    rg = linspace(0.40, 1.20, 200); % deg/g
    % K_phi,tire = 0.5 * Kt * T^2 * pi/180
    Kphi_t = 0.5 * 95000 * 1.20^2 * (pi/180); % ~1194 Nm/deg
    % Szükséges eredő K_phi,eff ~ M_roll / rg (M_roll ~ 470 Nm/g két tengelyen, egy tengelyen ~245 Nm/g)
    Kphi_eff = 235 ./ rg; % Nm/deg (1 tengely)
    Kphi_susp = (Kphi_eff .* Kphi_t) ./ max(Kphi_t - Kphi_eff, 10);
    eta_tire = 100 * (Kphi_t ./ (Kphi_t + Kphi_susp));
    yyaxis(ax2, 'left');
    plot(ax2, rg, eta_tire, '-', 'Color', S.green, 'LineWidth', 2.1, 'DisplayName', 'Gumiabroncs túlélési hányad \eta_{\phi,tire} [%]');
    ylabel(ax2, 'Soros gumiabroncs-túlélés, \eta_{\phi,tire} [%]', 'Color', S.green);
    ylim(ax2, [50 95]);
    yyaxis(ax2, 'right');
    plot(ax2, rg, Kphi_susp, '--', 'Color', S.navy, 'LineWidth', 2.0, 'DisplayName', 'Szükséges K_{\phi,susp} [Nm/°]');
    ylabel(ax2, 'Szükséges mechanikai K_{\phi,susp} [Nm/°]', 'Color', S.navy);
    ylim(ax2, [150 1300]);
    xline(ax2, 0.94, ':', 'Color', S.amber, 'LineWidth', 1.4);
    text(ax2, 0.96, 950, ['FS cél: 0.94°/g' newline '(\eta \approx 81%)'], 'Color', S.amber, 'FontWeight', 'bold', 'FontSize', 7.5);
    xlabel(ax2, 'Roll-gradiens célérték, d\phi/da_y [°/g]');
    title(ax2, '(b) Soros gumiabroncs-korlát a roll-gradiens függvényében', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'north', 'FontSize', 7.2);

    S.save(fig, 'fig_v3_3_1');
end

%% V3-3.2: Castigliano Compliance Budget
function make_v3_3_2(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: K_r,eff(k) log skálán
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    k_att = logspace(2, 5, 300); % N/mm
    Kr_nom = 25.1; % N/mm
    % Zárt alakú Castigliano érzékenység (Peixoto Ch 7.3: k_eff = k_att / t_j^2, t_j ~ 3.96)
    t_j = 3.96;
    Ke_wheel = k_att / (t_j^2);
    Kr_eff = 1 ./ (1/Kr_nom + 1./Ke_wheel);
    loss_pct = 100 * (1 - Kr_eff / Kr_nom);

    yyaxis(ax1, 'left');
    semilogx(ax1, k_att, Kr_eff, '-', 'Color', S.navy, 'LineWidth', 2.1, 'DisplayName', 'Effektív ride-rate K_{r,eff} [N/mm]');
    ylabel(ax1, 'Effektív első ride-rate, K_{r,eff} [N/mm]', 'Color', S.navy);
    ylim(ax1, [0 28]);
    yyaxis(ax1, 'right');
    semilogx(ax1, k_att, loss_pct, '--', 'Color', S.red, 'LineWidth', 1.9, 'DisplayName', 'Relatív merevségveszteség [%]');
    ylabel(ax1, 'Ride-rate veszteség [%]', 'Color', S.red);
    ylim(ax1, [0 30]);
    xline(ax1, 19400, ':', 'Color', S.green, 'LineWidth', 1.6);
    text(ax1, 21000, 12, ['Követelmény:' newline 'k_{att} \geq 19 400 N/mm' newline '(<2% veszteség)'], 'Color', S.green, 'FontWeight', 'bold', 'FontSize', 7.3);
    xlabel(ax1, 'Monocoque bekötési merevség, k_{att} [N/mm]');
    title(ax1, '(a) Castigliano ride-rate érzékenység (Peixoto, 2026)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'west', 'FontSize', 7.2);

    % Jobb panel: Compliance Budget halmozott megoszlás + camber/toe
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    cats = categorical({['Pivot-tartó (monocoque)'], ['Bellcrank (7075-T6)'], ['Pushrod & CFRP'], ['Ragasztott betét'], ['Lengőkar-bekötés']});
    cats = reordercats(cats, {['Pivot-tartó (monocoque)'], ['Bellcrank (7075-T6)'], ['Pushrod & CFRP'], ['Ragasztott betét'], ['Lengőkar-bekötés']});
    shares = [91.2, 4.1, 2.3, 1.4, 1.0];
    b = bar(ax2, cats, shares, 0.55, 'FaceColor', 'flat');
    b.CData(1,:) = S.red;
    b.CData(2,:) = S.navy;
    b.CData(3,:) = S.blue;
    b.CData(4,:) = S.amber;
    b.CData(5,:) = S.green;
    for i = 1:length(shares)
        text(ax2, i, shares(i) + 2.5, sprintf('%.1f%%', shares(i)), ...
            'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'FontSize', 8, 'Color', S.slate);
    end
    ylabel(ax2, 'Rugalmassági részarány a kerékút-veszteségből [%]');
    title(ax2, '(b) Compliance Budget: 91.2% pivot-tartó dominancia', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [0 105]);

    S.save(fig, 'fig_v3_3_2');
end

%% V3-4.1: Hidraulikus kapcsolási vázlat + R-I-C impedancia-analógia
function make_v3_4_1(S)
    fig = S.new_fig(18.5, 8.2);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: Hibrid úszókaros HIS + H2 összehasonlító séma
    ax1 = nexttile; hold(ax1, 'on'); axis(ax1, 'off'); xlim(ax1, [0 10]); ylim(ax1, [0 8]);
    title(ax1, '(a) Hibrid úszókaros HIS (Carlomagno, 2020) és H2 elv', 'FontWeight', 'bold', 'Color', S.navy, 'FontSize', 8.5);
    S.draw_box(ax1, 0.15, 6.1, 1.75, 1.15, ['FL henger' newline '(A_p, A_a)'], S.lgray, S.slate, S.slate, 6.2);
    S.draw_box(ax1, 8.10, 6.1, 1.75, 1.15, ['FR henger' newline '(A_p, A_a)'], S.lgray, S.slate, S.slate, 6.2);
    S.draw_box(ax1, 0.15, 0.9, 1.75, 1.15, ['RL henger' newline '(A_p, A_a)'], S.lgray, S.slate, S.slate, 6.2);
    S.draw_box(ax1, 8.10, 0.9, 1.75, 1.15, ['RR henger' newline '(A_p, A_a)'], S.lgray, S.slate, S.slate, 6.2);

    S.draw_box(ax1, 2.2, 6.2, 2.0, 0.95, 'Akk. + fojtás', [0.86 0.96 0.91], S.green, S.green, 6.2);
    S.draw_box(ax1, 5.8, 6.2, 2.0, 0.95, 'Akk. + fojtás', [0.86 0.96 0.91], S.green, S.green, 6.2);
    S.draw_box(ax1, 2.1, 3.85, 2.5, 1.15, ['Központi H1' newline '(kettős működ.)'], [0.86 0.92 1.0], S.blue, S.navy, 6.2);
    S.draw_box(ax1, 5.4, 3.85, 2.5, 1.15, ['Központi H2' newline '(kettős működ.)'], [0.86 0.92 1.0], S.blue, S.navy, 6.2);
    S.draw_box(ax1, 2.0, 1.75, 6.0, 1.15, ['Lebegő AB emelőkar + ROLL rugóstag' newline '(Warp: K_w \approx 0; Roll: K_\phi, c_\phi)'], [1.0 0.90 0.91], S.red, S.red, 6.2);

    plot(ax1, [1.9 2.2], [6.68 6.68], '-', 'Color', S.blue, 'LineWidth', 1.5);
    plot(ax1, [8.1 7.8], [6.68 6.68], '-', 'Color', S.blue, 'LineWidth', 1.5);
    plot(ax1, [1.02 1.02 2.1], [6.1 4.55 4.55], '-', 'Color', S.red, 'LineWidth', 1.6);
    plot(ax1, [8.98 8.98 7.9], [6.1 4.55 4.55], '-', 'Color', S.red, 'LineWidth', 1.6);
    plot(ax1, [1.9 2.1], [1.48 4.25], '-', 'Color', S.green, 'LineWidth', 1.5);
    plot(ax1, [8.1 7.9], [1.48 4.25], '-', 'Color', S.green, 'LineWidth', 1.5);
    S.draw_arrow(ax1, 3.35, 3.85, 3.35, 2.9, S.navy, 1.5);
    S.draw_arrow(ax1, 6.65, 3.85, 6.65, 2.9, S.navy, 1.5);
    text(ax1, 5.0, 0.35, 'A és B nyomókör: anti-oppozíciós keresztkötés | 4 kompenzációs akkumulátor', ...
        'HorizontalAlignment', 'center', 'Color', S.slate, 'FontSize', 6.5);

    % Jobb panel: R-I-C impedancia-görbe |Z_H(f)| (valódi log-log skála!)
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    f = logspace(-0.5, 2.2, 400); % Hz
    w = 2*pi*f;
    R_H = 1.6e9;    % Pa*s/m^3
    I_H = 5.4e7;    % kg/m^4
    C_H = 8.0e-12;  % m^3/Pa
    Z_ser = abs(R_H + 1j*w*I_H + 1./(1j*w*C_H));
    Z_cap = abs(1./(1j*w*C_H));
    Z_ind = abs(1j*w*I_H);

    plot(ax2, f, Z_ser/1e9, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', '|Z_H(f)| = |R_H + j\omega I_H + (j\omega C_H)^{-1}|');
    plot(ax2, f, Z_cap/1e9, '--', 'Color', S.green, 'LineWidth', 1.4, 'DisplayName', 'Kapacitív ág (1/\omega C_H)');
    plot(ax2, f, Z_ind/1e9, ':', 'Color', S.red, 'LineWidth', 1.6, 'DisplayName', 'Inertancia ág (\omega I_H)');
    yline(ax2, R_H/1e9, '-.', 'Color', S.amber, 'LineWidth', 1.3, 'DisplayName', 'Ellenállás-padló R_H');
    set(ax2, 'XScale', 'log', 'YScale', 'log');
    f_res = 1 / (2*pi*sqrt(I_H*C_H));
    xline(ax2, f_res, ':', 'Color', S.slate, 'LineWidth', 1.2, 'HandleVisibility', 'off');
    text(ax2, f_res*1.25, 0.55, sprintf('f_{res} = %.1f Hz\n(I_H-C_H rezonancia)', f_res), ...
        'Color', S.red, 'FontSize', 7.2, 'FontWeight', 'bold');
    xlabel(ax2, 'Gerjesztési frekvencia, f [Hz]');
    ylabel(ax2, 'Hidraulikus impedancia, |Z_H(f)| [GPa\cdots/m^3]');
    title(ax2, '(b) R–I–C impedancia-analógia: |Z_H(f)| spektrum', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0.3 150]); ylim(ax2, [0.3 120]);
    legend(ax2, 'Location', 'north', 'FontSize', 6.7);

    S.save(fig, 'fig_v3_4_1');
end

%% V3-4.2: 3-paneles folyadékmechanikai és termodinamikai ábra
function make_v3_4_2(S)
    fig = S.new_fig(19.0, 6.8);
    tiledlayout(fig, 1, 3, 'Padding', 'compact', 'TileSpacing', 'compact');

    % (a) Nitrogén akkumulátor K_acc(x) és F(x)
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    P_sys = 30e5; V_stat = 50e-6; Ap = 2.5e-4; % Pa, m^3, m^2
    x = linspace(-0.025, 0.045, 250); % m
    V = V_stat - Ap * x;
    K_iso = 1.0 * P_sys * Ap^2 * (V_stat^1.0) ./ (V.^2.0) / 1e3; % N/mm
    K_ad  = 1.4 * P_sys * Ap^2 * (V_stat^1.4) ./ (V.^2.4) / 1e3; % N/mm
    plot(ax1, x*1e3, K_iso, '--', 'Color', S.blue, 'LineWidth', 1.9, 'DisplayName', 'Izotermikus (n = 1.0)');
    plot(ax1, x*1e3, K_ad, '-', 'Color', S.red, 'LineWidth', 2.1, 'DisplayName', 'Adiabatikus (n = 1.4)');
    xline(ax1, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    xlabel(ax1, 'Dugattyú-elmozdulás, x [mm]'); ylabel(ax1, 'Akkumulátor-merevség, K_{acc}(x) [N/mm]');
    title(ax1, '(a) N_2 akkumulátor progresszív merevsége', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [-25 45]); ylim(ax1, [0 18]);
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.2);

    % (b) Effektív kompressziós modulus beta_eff(P)
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    P_bar = linspace(2, 120, 300);
    P_pa = P_bar * 1e5;
    beta_oil = 1.6e9; % Pa
    beta_ptfe = 2.5e9; beta_rub = 0.35e9;
    alphas = [0.00, 0.005, 0.01, 0.03];
    cols = {S.navy, S.green, S.amber, S.red};
    for i = 1:length(alphas)
        a = alphas(i);
        be = 1 ./ (1/beta_oil + 1/beta_ptfe + a ./ (1.4 * P_pa));
        plot(ax2, P_bar, be/1e9, '-', 'Color', cols{i}, 'LineWidth', 1.8, ...
            'DisplayName', sprintf('PTFE, \\alpha_{air}=%.1f%%', a*100));
    end
    be_rub = 1 ./ (1/beta_oil + 1/beta_rub + 0.01 ./ (1.4 * P_pa));
    plot(ax2, P_bar, be_rub/1e9, '--', 'Color', S.purple, 'LineWidth', 1.7, 'DisplayName', 'Gumi tömlő, \alpha_{air}=1.0%');
    xlabel(ax2, 'Üzemi nyomás, P [bar]'); ylabel(ax2, 'Effektív modulus, \beta_{eff} [GPa]');
    title(ax2, '(b) \beta_{eff}(P) bezárt levegő és tömlő hatása', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 120]); ylim(ax2, [0 1.2]);
    legend(ax2, 'Location', 'southeast', 'FontSize', 6.6);

    % (c) Kerékvető-ütés tranziens kamranyomás és kavitáció
    ax3 = nexttile; hold(ax3, 'on'); S.style_ax(ax3);
    t = linspace(0, 0.25, 400); % s
    pulse = exp(-((t - 0.045)/0.012).^2) - 0.35*exp(-((t - 0.085)/0.022).^2);
    P_comp = 30 + 295 * max(0, pulse); % 325 bar nyomáscsúcs
    P_reb_ok  = max(4.5, 30 - 24 * max(0, pulse));
    P_reb_cav = max(0.1, 12 - 22 * max(0, pulse));
    plot(ax3, t*1e3, P_comp, '-', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Nyomóág (325 bar csúcs)');
    plot(ax3, t*1e3, P_reb_ok, '-', 'Color', S.green, 'LineWidth', 1.8, 'DisplayName', 'Húzóág (P_0=30 bar, biztons.)');
    plot(ax3, t*1e3, P_reb_cav, '--', 'Color', S.amber, 'LineWidth', 1.9, 'DisplayName', 'Húzóág (alacsony P_0, kavitáció!)');
    yline(ax3, 4.0, ':', 'Color', S.navy, 'LineWidth', 1.2, 'DisplayName', 'Kavitációs padló (4 bar)');
    xlabel(ax3, 'Idő, t [ms]'); ylabel(ax3, 'Kamranyomás, P [bar]');
    title(ax3, '(c) Kerékvető-ütés: csúcsnyomás és kavitáció', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax3, [0 200]); ylim(ax3, [0 360]);
    legend(ax3, 'Location', 'northeast', 'FontSize', 6.6);

    S.save(fig, 'fig_v3_4_2');
end

%% V3-5.1: Tranziens LLTD(t), szlalom erőcsúcs és fékezési bólintás
function make_v3_5_1(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: Tranziens LLTD(t) 3 elosztásra + szlalom erőcsúcs
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    t = linspace(0, 1.4, 400);
    % Kanyarbejárat (0..0.6 s), majd irányváltás (0.6..1.4 s)
    ss_lltd = 50.0;
    lltd_30 = ss_lltd - 14.0*exp(-t/0.16).*sin(pi*min(t/0.55,1));
    lltd_50 = ss_lltd + 0.5*sin(2*pi*t).*exp(-t/0.5);
    lltd_70 = ss_lltd + 14.0*exp(-t/0.16).*sin(pi*min(t/0.55,1));
    % C3 R8 szlalom erőcsúcs t = 0.65 s körül
    spike = 6.8 * exp(-((t - 0.68)/0.045).^2);
    lltd_c3r8 = lltd_50 + spike;

    plot(ax1, t, lltd_70, '-', 'Color', S.red, 'LineWidth', 1.9, 'DisplayName', 'Roll-damper 70/30 (+14% tranziens)');
    plot(ax1, t, lltd_50, '-', 'Color', S.green, 'LineWidth', 2.0, 'DisplayName', 'Roll-damper 50/50 (C3R3 / C8R8)');
    plot(ax1, t, lltd_30, '-', 'Color', S.blue, 'LineWidth', 1.9, 'DisplayName', 'Roll-damper 30/70 (-14% tranziens)');
    plot(ax1, t, lltd_c3r8, '--', 'Color', S.amber, 'LineWidth', 1.8, 'DisplayName', 'Aszimmetrikus C3R8 (szlalom csúcs)');
    xline(ax1, 0.68, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    text(ax1, 0.71, 60, ['Szlalom d\phi/dt=0' newline 'erőugrás'], 'Color', S.amber, 'FontSize', 7.3, 'FontWeight', 'bold');
    xlabel(ax1, 'Idő, t [s]'); ylabel(ax1, 'Első tengely LLTD(t) [%]');
    title(ax1, '(a) Tranziens LLTD(t) elosztás és szlalom-átmenet', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0 1.4]); ylim(ax1, [32 68]);
    legend(ax1, 'Location', 'southeast', 'FontSize', 6.9);

    % Jobb panel: Fékezési bólintás theta(t) 600 Nm lépcsőre
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    t2 = linspace(0, 1.2, 400);
    wn = 2*pi*3.4;
    z_init = 0.24; wd1 = wn*sqrt(1-z_init^2);
    th_init = 1.15 * (1 - exp(-z_init*wn*t2).*(cos(wd1*t2) + (z_init/sqrt(1-z_init^2))*sin(wd1*t2)));
    z_opt = 0.56; wd2 = wn*sqrt(1-z_opt^2);
    th_opt  = 1.15 * (1 - exp(-z_opt*wn*t2).*(cos(wd2*t2) + (z_opt/sqrt(1-z_opt^2))*sin(wd2*t2)));

    plot(ax2, t2, th_init, '--', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Induló C5 R10 (45% túllövés)');
    plot(ax2, t2, th_opt, '-', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'Optimált F: C7 R9 / R: C7 R10');
    yline(ax2, 1.15, ':', 'Color', S.slate, 'LineWidth', 1.2, 'DisplayName', 'Állandósult \theta_{ss} = 1.15°');
    xlabel(ax2, 'Idő a fékezés kezdetétől, t [s]'); ylabel(ax2, 'Bólintási szög, \theta(t) [°]');
    title(ax2, '(b) Fékezési bólintásválasz (600 Nm lépcső)', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 1.2]); ylim(ax2, [0 1.85]);
    legend(ax2, 'Location', 'southeast', 'FontSize', 7.2);

    S.save(fig, 'fig_v3_5_1');
end

%% V3-5.2: Warp rezonancia |G_Fz,warp(f)| és kerékvető-ütés lecsengés
function make_v3_5_2(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: Warp átviteli függvény 1-30 Hz
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    f = linspace(1, 30, 500);
    H_fn = @(f0, z) 1 ./ sqrt((1 - (f/f0).^2).^2 + (2*z*(f/f0)).^2);
    G_car_u = H_fn(10.2, 0.06);
    G_fs_u  = H_fn(17.5, 0.07);
    G_fs_d  = H_fn(17.5, 0.30);
    plot(ax1, f, G_car_u, ':', 'Color', S.amber, 'LineWidth', 1.8, 'DisplayName', 'Csillapítatlan HIS (sportautó ~10 Hz)');
    plot(ax1, f, G_fs_u, '-', 'Color', S.red, 'LineWidth', 2.1, 'DisplayName', 'Csillapítatlan HIS (FS ~17.5 Hz)');
    plot(ax1, f, G_fs_d, '-', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'Rotációs warp-damper (\zeta_{warp}=0.30)');
    xlabel(ax1, 'Frekvencia, f [Hz]'); ylabel(ax1, 'Normalizált |G_{Fz,warp}(f)| [-]');
    title(ax1, '(a) Warp-módusú kerékterhelés-átviteli függvény', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [1 30]); ylim(ax1, [0 9.5]);
    legend(ax1, 'Location', 'northeast', 'FontSize', 7.2);

    % Jobb panel: Egykerekes kerékvető-ütés F_z(t) lecsengés
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    t = linspace(0, 0.50, 500);
    F0 = 700; % N statikus sarokterhelés
    w_fs = 2*pi*17.5;
    Fz_u = F0 + 520 * exp(-0.07*w_fs*t) .* sin(w_fs*t);
    Fz_d = F0 + 520 * exp(-0.30*w_fs*t) .* sin(w_fs*t);
    plot(ax2, t*1e3, Fz_u, '--', 'Color', S.red, 'LineWidth', 1.8, 'DisplayName', 'Warp-damper nélkül (\zeta=0.07)');
    plot(ax2, t*1e3, Fz_d, '-', 'Color', S.green, 'LineWidth', 2.1, 'DisplayName', 'Rotációs warp-damperrel (\zeta=0.30)');
    yline(ax2, F0, ':', 'Color', S.slate, 'LineWidth', 1.1, 'HandleVisibility', 'off');
    yline(ax2, 0, '-', 'Color', S.navy, 'LineWidth', 1.0, 'HandleVisibility', 'off');
    xlabel(ax2, 'Idő a kerékvető-ütés után, t [ms]'); ylabel(ax2, 'Kerék normálerő, F_z(t) [N]');
    title(ax2, '(b) Egykerekes kerékvető-ütés F_z(t) lecsengése', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 400]); ylim(ax2, [100 1300]);
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.2);

    S.save(fig, 'fig_v3_5_2');
end
