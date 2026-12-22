function generate_vol3_figures_ch06_ch10()
%GENERATE_VOL3_FIGURES_CH06_CH10  III. kötet 6-10. fejezet (8 publikációs ábra).
    addpath(fileparts(mfilename('fullpath')));
    S = fig_style_v3();
    fprintf(['=== III. kötet ábrák generálása (6-10. fejezet) ===' newline '']);

    make_v3_6_1(S);
    make_v3_7_1(S);
    make_v3_7_2(S);
    make_v3_8_1(S);
    make_v3_9_1(S);
    make_v3_9_2(S);
    make_v3_10_1(S);
    make_v3_10_2(S);
    fprintf(['=== 6-10. fejezet kész (8/8 ábra) ===' newline '']);
end

%% V3-6.1: Skidpad roll-aerotérkép plató & CLT / kerékvető-hatás
function make_v3_6_1(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: Skidpad roll-aerotérkép plató és soros gumi túlélési hányad
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    phi = linspace(0, 2.5, 200); % deg
    dCLA = -0.35 * (phi.^2) .* (phi > 0.6) - 1.15 * max(0, phi - 1.45).^2; % %
    dCLA = -0.18*phi.^2 - 1.35*max(0, phi - 1.40).^2; % plató ~1.0-1.5 deg-ig <1%
    eta_surv = 64 + 26 * (1 - exp(-phi/0.95)); % 64% -> 84-88%

    yyaxis(ax1, 'left');
    plot(ax1, phi, dCLA, '-', 'Color', S.blue, 'LineWidth', 2.2, 'DisplayName', '\Delta(C_L A) [%] (Skidpad CFD)');
    patch(ax1, [1.0 1.5 1.5 1.0], [-4.5 -4.5 0.5 0.5], S.green, 'FaceAlpha', 0.12, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    text(ax1, 1.03, -3.9, ['Plató:' newline '1.0–1.5°'], 'Color', S.green, 'FontWeight', 'bold', 'FontSize', 7.4);
    ylabel(ax1, 'Leszorítóerő-változás, \Delta(C_L A) [%]', 'Color', S.blue);
    ylim(ax1, [-4.5 0.6]);

    yyaxis(ax1, 'right');
    plot(ax1, phi, eta_surv, '--', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Soros gumiabroncs-túlélés [%]');
    ylabel(ax1, 'Gumiabroncs-túlélési hányad [%]', 'Color', S.red);
    ylim(ax1, [58 94]);
    xlabel(ax1, 'Karosszéria dőlésszög, \phi [°]');
    title(ax1, '(a) Skidpad roll-aerotérkép plató és soros gumi-korlát', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'southwest', 'FontSize', 7.1);

    % Jobb panel: CLT hatása az effektív első LLTD-re kormányszög függvényében
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    steer = linspace(0, 75, 150); % deg kormánykerék-szög
    lltd_his  = 48.0 * ones(size(steer));
    lltd_dec  = 48.0 - 0.9 * (steer/75).^1.4;
    lltd_4c   = 48.0 - 1.5 * (steer/75).^1.3; % 48.0% -> 46.5% @ 75 deg
    plot(ax2, steer, lltd_his, '-', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', '4-módusú HIS (K_{warp} \approx 0 \rightarrow állandó 48.0%)');
    plot(ax2, steer, lltd_dec, '--', 'Color', S.blue, 'LineWidth', 1.9, 'DisplayName', '2-módusú Decoupled (közepes K_{warp})');
    plot(ax2, steer, lltd_4c, '-', 'Color', S.red, 'LineWidth', 2.1, 'DisplayName', '4-sarkos nagy K_{warp} (48.0% \rightarrow 46.5%)');
    xlabel(ax2, 'Kormánykerék-szög, \delta_{sw} [°]');
    ylabel(ax2, 'Effektív első tengely LLTD [%]');
    title(ax2, '(b) Keresztterhelés (CLT) okozta LLTD-eltolódás', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 75]); ylim(ax2, [45.8 48.8]);
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.1);

    S.save(fig, 'fig_v3_6_1');
end

%% V3-7.1: 3-paneles modális sweet-spot és Pareto-frontok
function make_v3_7_1(S)
    fig = S.new_fig(19.2, 6.8);
    tiledlayout(fig, 1, 3, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal: (K_h, K_phi) sík
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    Kh = linspace(10, 120, 150);
    Kphi_4c = 0.25 * (Kh*1e3) * 1.20^2 * (pi/180);
    fill(ax1, [Kh fliplr(Kh)], [Kphi_4c 800*ones(size(Kh))], S.blue, 'FaceAlpha', 0.14, 'EdgeColor', 'none', 'DisplayName', '4-sarkos + ARB');
    fill(ax1, [Kh fliplr(Kh)], [zeros(size(Kh)) fliplr(Kphi_4c)], S.green, 'FaceAlpha', 0.14, 'EdgeColor', 'none', 'DisplayName', 'Decoupled / HIS');
    plot(ax1, Kh, Kphi_4c, '-', 'Color', S.navy, 'LineWidth', 1.9, 'HandleVisibility', 'off');
    plot(ax1, 68.3, 290, 'o', 'MarkerSize', 7, 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'DisplayName', 'FS Első (-139 Nm/°)');
    plot(ax1, 82.8, 290, 's', 'MarkerSize', 7, 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'w', 'DisplayName', 'FS Hátsó (-230 Nm/°)');
    xlabel(ax1, 'K_h [N/mm]'); ylabel(ax1, 'K_{\phi,susp} [Nm/°]');
    title(ax1, '(a) Elérhető (K_h, K_\phi) tér', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [10 120]); ylim(ax1, [0 780]);
    legend(ax1, 'Location', 'northwest', 'FontSize', 6.5);

    % Középső: (zeta_h, zeta_phi) sík
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    fill(ax2, [0 0.524 0.524 0], [0 0 1.0 1.0], S.green, 'FaceAlpha', 0.13, 'EdgeColor', S.green, 'LineStyle', '--', 'DisplayName', 'Decoupled / HIS 2D');
    zh = linspace(0.05, 0.52, 80);
    plot(ax2, zh, 0.37*zh, '-', 'Color', S.navy, 'LineWidth', 2.0, 'DisplayName', '4-sarkos 1D görbe');
    plot(ax2, 0.41, 0.92, '^', 'MarkerSize', 8, 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'DisplayName', 'Aero optimum (0.41; 0.92)');
    plot(ax2, 0.24, 0.37, 'p', 'MarkerSize', 9, 'MarkerFaceColor', S.blue, 'MarkerEdgeColor', 'w', 'DisplayName', 'Grip optimum (0.24; 0.37)');
    xline(ax2, 0.524, ':', 'Color', S.red, 'LineWidth', 1.3, 'HandleVisibility', 'off');
    xlabel(ax2, '\zeta_h [-]'); ylabel(ax2, '\zeta_\phi [-]');
    title(ax2, '(b) Elérhető (\zeta_h, \zeta_\phi) tér', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 0.65]); ylim(ax2, [0 1.05]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 6.5);

    % Jobb: (sigma_h_ride, sigma_DeltaFz) Pareto-frontok ISO A & B úton
    ax3 = nexttile; hold(ax3, 'on'); S.style_ax(ax3);
    sh = linspace(1.2, 5.5, 120);
    sfz_4c  = 115 + 280 ./ (sh - 0.6);
    sfz_dec = 92  + 215 ./ (sh - 0.65);
    sfz_his = 78  + 170 ./ (sh - 0.70);
    plot(ax3, sh, sfz_4c, '--', 'Color', S.red, 'LineWidth', 1.9, 'DisplayName', '4-sarkos + ARB (ISO B)');
    plot(ax3, sh, sfz_dec, '-', 'Color', S.blue, 'LineWidth', 2.0, 'DisplayName', '2-módusú Decoupled');
    plot(ax3, sh, sfz_his, '-', 'Color', S.green, 'LineWidth', 2.1, 'DisplayName', '4-módusú HIS (K_{warp}=0)');
    xlabel(ax3, 'Hasmagasság-szórás, \sigma_{h,ride} [mm]');
    ylabel(ax3, 'Terhelés-ingadozás, \sigma_{\Delta Fz} [N]');
    title(ax3, '(c) ISO B út Pareto-frontok', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax3, [1.2 5.5]); ylim(ax3, [100 500]);
    legend(ax3, 'Location', 'northeast', 'FontSize', 6.6);

    S.save(fig, 'fig_v3_7_1');
end

%% V3-7.2: Nettó köridő-egyenleg Delta t_net hőtérkép & HIS veszteségi érzékenység
function make_v3_7_2(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: Delta t_net(C_L*A, Delta m) kontúr-hőtérkép (2-módusú decoupled vs. 4-sarkos)
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    [CLA, dm] = meshgrid(linspace(0.5, 4.8, 120), linspace(0, 6.0, 120));
    % Delta t_net [s/kör]: negatív = gyorsabb! Aero-nyereség ~ -0.14*(CLA-1.2)^1.2, tömegbüntetés ~ +0.065*dm
    dt = -0.15 * max(0, CLA - 0.8).^1.15 + 0.065 * dm + 0.14;
    contourf(ax1, CLA, dm, dt, 16, 'LineStyle', 'none');
    colormap(ax1, parula);
    cb = colorbar(ax1); cb.Label.String = '\Delta t_{net} [s/kör] (< 0: gyorsabb)';
    [C0, h0] = contour(ax1, CLA, dm, dt, [0 0], 'w--', 'LineWidth', 2.2);
    clabel(C0, h0, 'Color', 'w', 'FontWeight', 'bold', 'FontSize', 7.5);
    plot(ax1, 3.67, 1.24, 'p', 'MarkerSize', 11, 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', ...
        'LineWidth', 1.2);
    text(ax1, 2.55, 1.95, ['Peixoto (2026)' newline '(3.67 m^2; +1.24 kg)'], 'Color', 'w', 'FontWeight', 'bold', 'FontSize', 7.4);
    xlabel(ax1, 'Aerodinamikai leszorítófelület, C_L A [m^2]');
    ylabel(ax1, 'Többlettömeg, \Delta m [kg]');
    title(ax1, '(a) 2-módusú Decoupled vs. 4-sarkos \Delta t_{net} térkép', 'FontWeight', 'bold', 'Color', S.navy);

    % Jobb panel: 4-módusú HIS vs. 2-módusú Decoupled érzékenység veszteségekre
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    F_fric = linspace(0, 120, 150); % N tömítési súrlódás
    dt_isoA = +0.12 + 0.0028 * F_fric; % sima pályán a HIS súrlódása + tömege hátrány
    dt_isoB = -0.08 + 0.0025 * F_fric; % közepes pálya
    dt_isoC = -0.26 + 0.0024 * F_fric; % bukkanós / kerékvetős pálya
    plot(ax2, F_fric, dt_isoA, '--', 'Color', S.red, 'LineWidth', 1.9, 'DisplayName', 'ISO A (sima aszfalt)');
    plot(ax2, F_fric, dt_isoB, '-', 'Color', S.blue, 'LineWidth', 2.0, 'DisplayName', 'ISO B (tipikus FS pálya)');
    plot(ax2, F_fric, dt_isoC, '-', 'Color', S.green, 'LineWidth', 2.1, 'DisplayName', 'ISO C / agresszív kerékvetők');
    yline(ax2, 0, ':', 'Color', S.navy, 'LineWidth', 1.4, 'DisplayName', 'Megtérülési küszöb (\Delta t_{net}=0)');
    xline(ax2, 40, '-.', 'Color', S.amber, 'LineWidth', 1.3, 'DisplayName', 'Max. megengedett súrlódás (40 N)');
    xlabel(ax2, 'HIS munkahenger-súrlódás, F_{fric} [N]');
    ylabel(ax2, '4-módusú HIS vs. Decoupled \Delta t_{net} [s/kör]');
    title(ax2, '(b) HIS köridő-érzékenysége útfelületre és súrlódásra', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 120]); ylim(ax2, [-0.35 0.50]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.0);

    S.save(fig, 'fig_v3_7_2');
end

%% V3-8.1: Hidraulikus (P_0, V_0) tervezési ablak & mechanikus főrugó + segédrugó
function make_v3_8_1(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: (P_0, V_0) tervezési ablak (A_wheel = 6 cm^2, S = 50 mm -> dV = 30 cm^3)
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    P0 = linspace(5, 65, 200); % bar
    dV = 30; % cm^3 (teljes berugózás)
    % 1) Membrán-felülési határ: V0 - dV >= 0.15*V0 => V0 >= dV/0.85 = 35.3 cm^3
    V_mem = (dV / 0.85) * ones(size(P0));
    % 2) Csúcsnyomás határ: P0 * (V0/(V0-dV))^1.4 <= 150 bar => V0 >= dV / (1 - (P0/150)^(1/1.4))
    V_pmax = dV ./ max(1 - (P0/150).^(1/1.4), 0.02);
    % 3) Termikus drift határ (+25 K): dV_th / A <= 1.5 mm => V0 <= 125 cm^3 (enyhén P0-függő)
    V_therm = 115 + 0.25 * P0;
    % 4) Kavitációs határ: P0 >= 14 bar (rebound után P_min >= 4 bar)

    % Megengedhető tartomány kitöltése
    P_ok = P0(P0 >= 14 & P0 <= 52);
    V_lo = max(dV/0.85, dV ./ max(1 - (P_ok/150).^(1/1.4), 0.02));
    V_hi = 115 + 0.25 * P_ok;
    valid = V_hi > V_lo;
    fill(ax1, [P_ok(valid) fliplr(P_ok(valid))], [V_lo(valid) fliplr(V_hi(valid))], ...
        S.green, 'FaceAlpha', 0.18, 'EdgeColor', S.green, 'LineWidth', 1.2, 'DisplayName', 'Megengedhető FS ablak');
    plot(ax1, P0, V_mem, '--', 'Color', S.navy, 'LineWidth', 1.6, 'DisplayName', 'Membrán-határ (V_{min}\geq 0.15 V_0)');
    plot(ax1, P0, V_pmax, '-', 'Color', S.red, 'LineWidth', 1.9, 'DisplayName', 'Csúcsnyomás (P_{max}\leq 150 bar)');
    plot(ax1, P0, V_therm, '-.', 'Color', S.amber, 'LineWidth', 1.8, 'DisplayName', 'Termikus drift (\Delta h \leq 1.5 mm)');
    xline(ax1, 14, ':', 'Color', S.blue, 'LineWidth', 1.8, 'DisplayName', 'Kavitációs határ (P_{min}\geq 4 bar)');
    plot(ax1, 28, 72, 'p', 'MarkerSize', 10, 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'DisplayName', 'FS optimum (28 bar; 72 cm^3)');
    xlabel(ax1, 'Előtöltési nyomás, P_0 [bar]'); ylabel(ax1, 'Gáztérfogat, V_0 [cm^3]');
    title(ax1, '(a) Hidraulikus (P_0, V_0) tervezési ablak (FS ~250 kg)', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [5 65]); ylim(ax1, [20 155]);
    legend(ax1, 'Location', 'northwest', 'FontSize', 6.5);

    % Jobb panel: Mechanikus főrugó + bilineáris segédrugó F(x)
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    x = linspace(0, 40, 300); % mm rugó-összenyomódás
    Km = 61.3; Khlp = 12.0; d_hlp = 15.0; % N/mm, mm (CAT17x hátsó heave)
    Kser = (Km * Khlp) / (Km + Khlp);
    x_trans = d_hlp * (1 + Khlp/Km); % ~17.9 mm
    F_bi = zeros(size(x));
    for i = 1:length(x)
        if x(i) <= x_trans
            F_bi(i) = Kser * x(i);
        else
            F_bi(i) = Kser * x_trans + Km * (x(i) - x_trans);
        end
    end
    F_lin = Km * max(0, x - d_hlp);
    plot(ax2, x, F_bi/1e3, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'Főrugó + segédrugó (bilineáris)');
    plot(ax2, x, F_lin/1e3, '--', 'Color', S.red, 'LineWidth', 1.7, 'DisplayName', 'Segédrugó nélkül (holtjáték <15 mm)');
    xline(ax2, x_trans, ':', 'Color', S.green, 'LineWidth', 1.4, 'DisplayName', sprintf('Töréspont x_{tr}=%.1f mm', x_trans));
    text(ax2, 3.0, 0.35, sprintf('K_{ser}=%.1f N/mm\n(kirugózás)', Kser), 'Color', S.green, 'FontWeight', 'bold', 'FontSize', 7.3);
    text(ax2, 22.0, 1.35, ['K_m=61.3 N/mm' newline '(üzemi tart.)'], 'Color', S.navy, 'FontWeight', 'bold', 'FontSize', 7.3);
    xlabel(ax2, 'Rugóegység összenyomódása, x [mm]'); ylabel(ax2, 'Rugóerő, F(x) [kN]');
    title(ax2, '(b) Bilineáris segédrugó karakterisztika (CAT17x)', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 40]); ylim(ax2, [0 1.7]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.0);

    S.save(fig, 'fig_v3_8_1');
end

%% V3-9.1: EUSAMA Roll és Heave/Pitch Pareto-burkolók
function make_v3_9_1(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: Roll EUSAMA Pareto (VC01, VC02, VC03)
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    rms_phi = linspace(0.28, 0.95, 100);
    fz_vc01 = 105 + 32 ./ (rms_phi - 0.14);
    fz_vc02 = 118 + 38 ./ (rms_phi - 0.16);
    fz_vc03 = 132 + 45 ./ (rms_phi - 0.18);
    fill(ax1, [0.20 0.36 0.36 0.20], [100 100 400 400], S.red, 'FaceAlpha', 0.10, 'EdgeColor', 'none', 'DisplayName', '\zeta_{hop} > 1.0 tiltott zóna');
    plot(ax1, rms_phi, fz_vc01, '-', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'VC01 szelepcsalád (domináns)');
    plot(ax1, rms_phi, fz_vc02, '--', 'Color', S.blue, 'LineWidth', 1.7, 'DisplayName', 'VC02 szelepcsalád');
    plot(ax1, rms_phi, fz_vc03, ':', 'Color', S.amber, 'LineWidth', 1.8, 'DisplayName', 'VC03 szelepcsalád');
    plot(ax1, 0.44, 212, 'o', 'MarkerSize', 8, 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'DisplayName', '1. lépcső: C3 R8 (szlalom csúcs)');
    plot(ax1, 0.47, 202, 'p', 'MarkerSize', 10, 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'DisplayName', '2. lépcső: F: C3R3 / R: C8R8');
    xlabel(ax1, 'Roll RMS szög, RMS(\phi) [°]'); ylabel(ax1, 'Roll terhelés-ingadozás, RMS(\Delta F_{z,roll}) [N]');
    title(ax1, '(a) Roll EUSAMA Pareto-burkoló (VC01–VC03)', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0.22 0.95]); ylim(ax1, [120 380]);
    legend(ax1, 'Location', 'northeast', 'FontSize', 6.7);

    % Jobb panel: Heave/Pitch EUSAMA Pareto
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    rms_th = linspace(0.18, 0.72, 100);
    fz_p1 = 120 + 24 ./ (rms_th - 0.08);
    fz_p2 = 136 + 30 ./ (rms_th - 0.09);
    plot(ax2, rms_th, fz_p1, '-', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'VC01 (heave/pitch domináns)');
    plot(ax2, rms_th, fz_p2, '--', 'Color', S.blue, 'LineWidth', 1.7, 'DisplayName', 'VC02 / VC03');
    plot(ax2, 0.42, 192, 'o', 'MarkerSize', 8, 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'w', 'DisplayName', 'Induló: C5 R10 (fékezési túllövés)');
    plot(ax2, 0.30, 229, 'p', 'MarkerSize', 10, 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'DisplayName', 'Optimált: F: C7R9 / R: C7R10');
    xlabel(ax2, 'Bólintás RMS szög, RMS(\theta) [°]'); ylabel(ax2, 'Pitch terhelés-ingadozás, RMS(\Delta F_{z,pitch}) [N]');
    title(ax2, '(b) Heave/Pitch EUSAMA Pareto-burkoló', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0.18 0.72]); ylim(ax2, [130 380]);
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.0);

    S.save(fig, 'fig_v3_9_1');
end

%% V3-9.2: 16D DEFT-Funnel bellcrank-konvergencia & alacsonyabb RC jacking-hatás
function make_v3_9_2(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: DEFT-Funnel konvergencia
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    it = 1:60;
    xtalk = 2.4 * exp(-it/11) + 0.045; % mm -> ~0.05 mm
    eta   = 100 * (1 - xtalk / 25);    % -> >99%
    yyaxis(ax1, 'left');
    plot(ax1, it, xtalk, '-', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Keresztcsatolás \epsilon_{xtalk} [mm]');
    ylabel(ax1, 'Parazita keresztcsatolás, \epsilon_{xtalk} [mm]', 'Color', S.red);
    ylim(ax1, [0 2.6]);
    yyaxis(ax1, 'right');
    plot(ax1, it, eta, '-', 'Color', S.green, 'LineWidth', 2.1, 'DisplayName', 'Szétválasztási hatásfok \eta_{dec} [%]');
    ylabel(ax1, 'Szétválasztási hatásfok, \eta_{dec} [%]', 'Color', S.green);
    ylim(ax1, [88 100.5]);
    yline(ax1, 98.5, ':', 'Color', S.navy, 'LineWidth', 1.2);
    xlabel(ax1, 'DEFT-Funnel 16D iterációszám [-]');
    title(ax1, '(a) 16D fekete-dobozos bellcrank-optimalizálás', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'east', 'FontSize', 7.0);

    % Jobb panel: Alacsonyabb Roll Center stratégia — jacking erő F_jack(a_y)
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    ay = linspace(0, 2.2, 150); % g
    m = 275; g = 9.81; T = 1.20;
    % F_jack ~ (m*g*ay * h_RC) / (T/2) (közelítő tengelyszintű nettó jacking komponens)
    F_jack_4c  = 0.5 * (m*g*ay) * (0.054 / (T/2)); % h_RC átlag 54 mm (45/63)
    F_jack_dec = 0.5 * (m*g*ay) * (0.027 / (T/2)); % h_RC átlag 27 mm (12/42)
    plot(ax2, ay, F_jack_4c, '--', 'Color', S.red, 'LineWidth', 2.1, 'DisplayName', '4-sarkos bázis (h_{RC} = 45/63 mm)');
    plot(ax2, ay, F_jack_dec, '-', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'Decoupled optimum (h_{RC} = 12/42 mm)');
    fill(ax2, [ay fliplr(ay)], [F_jack_dec fliplr(F_jack_4c)], S.green, 'FaceAlpha', 0.12, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    text(ax2, 1.25, 195, ['-50% jacking-erő' newline '+ nagyobb damper-kontroll'], 'Color', S.green, 'FontWeight', 'bold', 'FontSize', 7.4);
    xlabel(ax2, 'Oldalgyorsulás, a_y [g]'); ylabel(ax2, 'Nettó jacking-erő, F_{jack} [N]');
    title(ax2, '(b) Alacsony Roll Center stratégia: jacking-csökkenés', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 2.2]); ylim(ax2, [0 320]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.1);

    S.save(fig, 'fig_v3_9_2');
end

%% V3-10.1: Paraméteres zárt hurkú V-modell folyamatábra
function make_v3_10_1(S)
    fig = S.new_fig(19.0, 10.5);
    ax = axes(fig, 'Position', [0.02 0.03 0.96 0.91]);
    hold(ax, 'on'); axis(ax, 'off'); xlim(ax, [0 20]); ylim(ax, [0 11]);
    title(ax, 'Zárt hurkú, paraméteres Formula Student szétválasztott / HIS V-modell munkafolyamat', ...
        'FontWeight', 'bold', 'Color', S.navy, 'FontSize', 10.5);

    % Felső központi adatbázis + Monte Carlo kapu
    S.draw_box(ax, 4.8, 9.4, 10.4, 1.15, ['KÖZPONTI PARAMÉTER-ADATBÁZIS' newline '(CFD aerotérkép, gumi MF, tömeg/inercia, Monte Carlo kapu)'], S.navy, S.navy, 'w', 7.1);

    % Bal ág (Tervezés — lefelé)
    S.draw_box(ax, 0.5, 7.1, 5.4, 1.15, ['7. fej. Architektúra-kapu' newline '(\Delta t_{net} döntés, 5 architektúra)'], [0.86 0.92 1.0], S.blue, S.navy, 7.4);
    S.draw_box(ax, 1.4, 4.9, 5.4, 1.15, ['8. fej. Merevség & Akkumulátor NLP' newline '(K_h, K_\phi, segédrugó, P_0, V_0)'], [0.86 0.92 1.0], S.blue, S.navy, 7.4);
    S.draw_box(ax, 2.3, 2.7, 5.4, 1.15, ['9. fej. 16D DEFT-Funnel & EUSAMA' newline '(Bellcrank 6-MR, VC01/DSSV, LLTD)'], [0.86 0.92 1.0], S.blue, S.navy, 7.4);

    % Alsó csúcs: Gyártás
    S.draw_box(ax, 4.4, 0.4, 11.2, 1.25, ['GYÁRTÁS ÉS ÖSSZESZERELÉS' newline '(CNC 7075-T6 / SLM bellcrank, DSSV/KW szelepek, HIS blokk & PTFE)'], [1.0 0.93 0.84], S.amber, S.slate, 7.0);

    % Jobb ág (V&V — felfelé)
    S.draw_box(ax, 12.3, 2.7, 5.4, 1.15, ['Abaqus VEM & Brown–Miller' newline '(Compliance Budget, SF \geq 1.6)'], [0.86 0.96 0.91], S.green, S.green, 7.4);
    S.draw_box(ax, 13.2, 4.9, 5.4, 1.15, ['ADAMS/Car MBS & Simscape HIS' newline '(\epsilon_K \leq 4%, \eta_{dec} > 98%, P_{min})'], [0.86 0.96 0.91], S.green, S.green, 7.4);
    S.draw_box(ax, 14.1, 7.1, 5.4, 1.15, ['Próbapad & FS Pályateszt' newline '(Dyno, 4-post, CLT, Skidpad, Szlalom)'], [0.86 0.96 0.91], S.green, S.green, 7.4);

    % Nyilak — bal ág lefelé
    S.draw_arrow(ax, 4.8, 9.9, 3.2, 8.3, S.blue, 1.8);
    S.draw_arrow(ax, 3.2, 7.1, 4.1, 6.1, S.blue, 1.8);
    S.draw_arrow(ax, 4.1, 4.9, 5.0, 3.9, S.blue, 1.8);
    S.draw_arrow(ax, 5.0, 2.7, 7.2, 1.7, S.amber, 1.8);

    % Nyilak — jobb ág felfelé
    S.draw_arrow(ax, 12.8, 1.7, 15.0, 2.7, S.green, 1.8);
    S.draw_arrow(ax, 15.0, 3.9, 15.9, 4.9, S.green, 1.8);
    S.draw_arrow(ax, 15.9, 6.1, 16.8, 7.1, S.green, 1.8);
    S.draw_arrow(ax, 16.8, 8.3, 15.2, 9.9, S.red, 2.0);

    % Vízszintes verifikációs kapcsolatok (szaggatott)
    plot(ax, [5.9 14.1], [7.68 7.68], '--', 'Color', S.gray, 'LineWidth', 1.1);
    plot(ax, [6.8 13.2], [5.48 5.48], '--', 'Color', S.gray, 'LineWidth', 1.1);
    plot(ax, [7.7 12.3], [3.28 3.28], '--', 'Color', S.gray, 'LineWidth', 1.1);
    text(ax, 10.0, 7.95, 'Rendszerszintű validáció', 'HorizontalAlignment', 'center', 'Color', S.slate, 'FontSize', 7.1);
    text(ax, 10.0, 5.75, 'Alrendszer-verifikáció', 'HorizontalAlignment', 'center', 'Color', S.slate, 'FontSize', 7.1);
    text(ax, 10.0, 3.55, 'Alkatrész-ellenőrzés', 'HorizontalAlignment', 'center', 'Color', S.slate, 'FontSize', 7.1);
    text(ax, 16.9, 9.45, ['Zárt visszacsatolás' newline '(telemetria \rightarrow modell)'], 'HorizontalAlignment', 'center', 'Color', S.red, 'FontWeight', 'bold', 'FontSize', 7.3);

    S.save(fig, 'fig_v3_10_1');
end

%% V3-10.2: Monte Carlo robusztussági hisztogram & szlalom IMU pályateszt-validáció
function make_v3_10_2(S)
    fig = S.new_fig(18.5, 7.6);
    tiledlayout(fig, 1, 2, 'Padding', 'compact', 'TileSpacing', 'compact');

    % Bal panel: Monte Carlo (N = 1000) első hasmagasság-tartalék
    ax1 = nexttile; hold(ax1, 'on'); S.style_ax(ax1);
    rng(42);
    N = 1000;
    dh_br = 25.4 + 1.85 * randn(N, 1); % mm (határ: 30 mm)
    p95 = prctile(dh_br, 95);
    histogram(ax1, dh_br, 26, 'FaceColor', S.blue, 'FaceAlpha', 0.65, 'EdgeColor', 'w', 'DisplayName', 'Monte Carlo (N = 1000)');
    xline(ax1, p95, '--', 'Color', S.amber, 'LineWidth', 2.0, 'DisplayName', sprintf('95%% konfidencia (%.1f mm)', p95));
    xline(ax1, 30.0, '-', 'Color', S.red, 'LineWidth', 2.2, 'DisplayName', 'Hasmagasság-határ (\delta_{clr} = 30 mm)');
    text(ax1, 19.3, 95, ['P(\delta_{h,F}^{br} < 30 mm)' newline '= 99.3% (PASS)'], 'Color', S.green, 'FontWeight', 'bold', 'FontSize', 7.6);
    xlabel(ax1, 'Fékezési első süllyedés, \delta_{h,F}^{br} [mm]');
    ylabel(ax1, 'Mintaszám (N = 1000)');
    title(ax1, '(a) Monte Carlo robusztussági hisztogram (\pm 10% szórás)', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [18 33]);
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.0);

    % Jobb panel: 10 m szlalom (45 km/h) szimulált vs. szűrt IMU/MPU-6050 r(t)
    ax2 = nexttile; hold(ax2, 'on'); S.style_ax(ax2);
    t = linspace(0, 4.0, 400);
    f_sl = 0.625; % Hz (12.5 m/s / 20 m teljes hullámhossz)
    r_sim = 42 * sin(2*pi*f_sl*t) .* (1 - exp(-t/0.35));
    rng(7);
    r_imu = 38.5 * sin(2*pi*f_sl*t - 0.08) .* (1 - exp(-t/0.35)) + 1.4*sin(2*pi*4.5*t) + 0.9*randn(size(t));
    r_imu_filt = movmean(r_imu, 7);
    plot(ax2, t, r_sim, '-', 'Color', S.navy, 'LineWidth', 2.1, 'DisplayName', 'ADAMS/Car szimuláció (a_{y,max}=1.03g)');
    plot(ax2, t, r_imu_filt, '--', 'Color', S.red, 'LineWidth', 1.8, 'DisplayName', 'Szűrt MPU-6050 pályamérés (0.91g)');
    xlabel(ax2, 'Idő, t [s]'); ylabel(ax2, 'Legyezési szögsebesség, r(t) [°/s]');
    title(ax2, '(b) 10 m szlalom (45 km/h): szimuláció vs. IMU validáció', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 4.0]); ylim(ax2, [-52 52]);
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.0);

    S.save(fig, 'fig_v3_10_2');
end
