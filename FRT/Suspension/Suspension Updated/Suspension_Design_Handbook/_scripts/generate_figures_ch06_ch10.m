% GENERATE_FIGURES_CH06_CH10  Publikációs minőségű MATLAB ábrák (6–10. fejezet, 13 ábra)
%   Valós Suspension 2027 (sd_core_model) + KinematicTools (DAA_Front/Rear_Points.xlsx)!

function generate_figures_ch06_ch10()
    addpath(fullfile(pwd, 'Suspension 2027'), fullfile(pwd, 'Suspension 2027', 'lib'), ...
            fullfile(pwd, 'KinematicTools'),  fullfile(pwd, 'KinematicTools', 'lib'));
    S = fig_style();
    io = sd_params_io(); core = sd_core_model();
    cfg = io.default_params(); D = io.default_damper();
    [P, O] = io.build_P_O(cfg, D);

    fprintf('=== Generating Figures Ch06 - Ch10 ===\n');
    gen_fig_6_1(S);
    gen_fig_6_2(S);
    gen_fig_6_3(S);
    gen_fig_7_1(S);
    gen_fig_7_2(S);
    gen_fig_8_1(S, cfg, P, core);
    gen_fig_8_2(S, cfg, P, D);

    % Valós KinematicTools DAA Front & Rear futtatás a 9. és 10. fejezet ábráihoz!
    stF = struct('SuspensionType','DAA','AxlePosition','Front','WheelTravel','-30:5:30', ...
        'Steering','-25:5:25','Roll','-3:1:3','WheelRadius',203.2,'RimDiameter',254,'TireWidth',190, ...
        'TireAlpha',0.35,'RimAlpha',0.85,'MotorAlpha',1.0,'Wheelbase',1540,'CGHeight',273, ...
        'StaticRideHeight',30,'AntiPitchMode','dive','AntiPitchPercent',50,'PushrodForce',1000, ...
        'ARBType','U','PushrodMount','upper');
    fF = struct('points','DAA_Front_Points.xlsx','arb','DAA_Front_ARB.xlsx','rocker','DAA_Front_Rocker.xlsx');
    cfgF = kt_load_split_config('DAA_Front','Axle','DAA','Front',fF,stF);
    resF = kt_daa_axle(cfgF);

    gen_fig_9_1(S, resF);
    gen_fig_9_2(S, resF, cfgF);
    gen_fig_9_3(S, resF);
    gen_fig_9_4(S, resF, cfgF);
    gen_fig_10_1(S);
    gen_fig_10_2(S);
    fprintf('=== Done Ch06 - Ch10 (13 figures) ===\n');
end

%% FIG 6.1: Pushrod vs Pullrod erőfelbontás és 1/sin(beta)
function gen_fig_6_1(S)
    fig = S.new_fig(24, 9.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Séma (Pushrod 45° vs Pullrod 28°)
    ax1 = nexttile(tl); hold(ax1, 'on'); axis(ax1, 'off'); xlim(ax1, [0 100]); ylim(ax1, [0 65]);
    title(ax1, 'a) Pushrod (45°) vs. Pullrod (28°) erőfelbontás', 'FontWeight', 'bold', 'Color', S.navy);
    % Váz és kerék
    rectangle(ax1, 'Position', [8 12 18 40], 'FaceColor', S.lgray, 'EdgeColor', S.navy, 'LineWidth', 1.6);
    text(ax1, 17, 32, 'Váz', 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', S.navy);
    rectangle(ax1, 'Position', [78 10 14 44], 'FaceColor', [0.88 0.90 0.93], 'EdgeColor', S.slate, 'LineWidth', 1.6);
    text(ax1, 85, 32, 'Kerék', 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', S.slate);
    % Lengőkarok
    plot(ax1, [26 78], [46 44], '-', 'Color', S.slate, 'LineWidth', 2.0);
    plot(ax1, [26 78], [16 14], '-', 'Color', S.slate, 'LineWidth', 2.0);
    % Pushrod (kék, nyomott)
    plot(ax1, [26 74], [48 15], '-', 'Color', S.blue, 'LineWidth', 2.8);
    text(ax1, 53, 37, 'Pushrod (\beta=45°, nyomott)', 'Color', S.blue, 'FontWeight', 'bold', 'FontSize', 8.3, 'Rotation', -32);
    % Pullrod (piros, húzott)
    plot(ax1, [26 74], [14 43], '--', 'Color', S.red, 'LineWidth', 2.5);
    text(ax1, 47, 21, 'Pullrod (\beta=28°, húzott)', 'Color', S.red, 'FontWeight', 'bold', 'FontSize', 8.3, 'Rotation', 28);
    text(ax1, 50, 4, 'F_{rod} = F_w / sin(\beta_{rod})', 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'FontSize', 9.5, 'Color', S.navy);

    % Jobb: F_rod / F_w és kihajlási biztonsági tényező
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    beta = linspace(18, 65, 200);
    mult = 1 ./ sind(beta);
    % Euler kritikus erő (D=16mm, t=1.2mm acél/Al, L=426mm => P_cr ~ 22 kN, F_w = 3500 N max)
    SF_buck = 22000 ./ (3500 * mult);
    yyaxis(ax2, 'left');
    plot(ax2, beta, mult, '-', 'Color', S.navy, 'LineWidth', 2.3, 'DisplayName', 'Rúderő-szorzó F_{rod}/F_w = 1/sin(\beta)');
    ylabel(ax2, 'Rúderő-szorzó F_{rod} / F_w [-]', 'Color', S.navy); ylim(ax2, [1 3.6]);
    yyaxis(ax2, 'right');
    plot(ax2, beta, SF_buck, '--', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Euler-kihajlási biztonság SF (pushrod)');
    ylabel(ax2, 'Euler-kihajlási SF (3.5 kN kerékerőnél) [-]', 'Color', S.red); ylim(ax2, [1 6]);
    xline(ax2, 28, ':', 'Color', S.amber, 'LineWidth', 1.4, 'DisplayName', 'Pullrod tipikus (28°, 2.13×)');
    xline(ax2, 45, ':', 'Color', S.green, 'LineWidth', 1.4, 'DisplayName', 'Pushrod tipikus (45°, 1.41×)');
    xlabel(ax2, 'Belépési szög \beta_{rod} [°]');
    title(ax2, 'b) Belépési szög hatása a rúderőre és kihajlásra', 'FontWeight', 'bold');
    legend(ax2, 'Location', 'north', 'NumColumns', 2, 'FontSize', 7.8);
    S.save(fig, 'fig_6_1');
end

%% FIG 6.2: Rising / Linear / Falling MR(z) és K_w(z) (geometriai tag!)
function gen_fig_6_2(S)
    fig = S.new_fig(24, 9.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    z = linspace(-25, 25, 200); % mm
    Ks = 35.0; % N/mm (200 lbs/in)
    F0 = 650;  % N statikus előterhelés (keréksúly)

    % 3 MR görbe (MR = dz/dx => csökkenő MR = progresszív / rising rate!)
    MR_lin  = ones(size(z)) * 1.00;
    MR_rise = 1.00 - 0.0045 * z; % progresszív
    MR_fall = 1.00 + 0.0045 * z; % degresszív

    % Teljes Kw(z) = Ks/MR^2 - Fs(z)*MR'/MR^3
    dMR_r = -0.0045; dMR_f = +0.0045;
    Fs_r = F0 + Ks * (z ./ MR_rise);
    Fs_f = F0 + Ks * (z ./ MR_fall);
    Kw_lin  = Ks ./ MR_lin.^2;
    Kw_rise_noG = Ks ./ MR_rise.^2;
    Kw_rise = Kw_rise_noG - Fs_r .* dMR_r ./ MR_rise.^3;
    Kw_fall = Ks ./ MR_fall.^2 - Fs_f .* dMR_f ./ MR_fall.^3;

    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    plot(ax1, z, MR_rise, '-',  'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'Progresszív (Rising Rate: MR'' < 0)');
    plot(ax1, z, MR_lin,  '--', 'Color', S.navy,  'LineWidth', 1.8, 'DisplayName', 'Lineáris (MR = 1.00)');
    plot(ax1, z, MR_fall, '-.', 'Color', S.red,   'LineWidth', 2.0, 'DisplayName', 'Degresszív (Falling Rate: MR'' > 0)');
    xlabel(ax1, 'Kerékút z_w [mm] (+ berugózás)'); ylabel(ax1, 'Motion Ratio MR = dz_w / dx_s [-]');
    title(ax1, 'a) Áttételi görbeformák MR(z_w)', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'southwest', 'FontSize', 8.2);

    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    plot(ax2, z, Kw_rise,     '-',  'Color', S.green, 'LineWidth', 2.3, 'DisplayName', 'Progresszív K_w (teljes, geometriai taggal)');
    plot(ax2, z, Kw_rise_noG, ':',  'Color', S.green, 'LineWidth', 1.5, 'DisplayName', 'Progresszív csak K_s/MR^2 (geometriai tag nélkül)');
    plot(ax2, z, Kw_lin,      '--', 'Color', S.navy,  'LineWidth', 1.8, 'DisplayName', 'Lineáris K_w = 35.0 N/mm');
    plot(ax2, z, Kw_fall,     '-.', 'Color', S.red,   'LineWidth', 2.0, 'DisplayName', 'Degresszív K_w');
    xlabel(ax2, 'Kerékút z_w [mm] (+ berugózás)'); ylabel(ax2, 'Effektív kerékmerevség K_w(z_w) [N/mm]');
    title(ax2, 'b) Kerékmerevség-változás és a geometriai tag hatása', 'FontWeight', 'bold');
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.8);
    S.save(fig, 'fig_6_2');
end

%% FIG 6.3: 2-rugós vs 3-rugós vs Decoupled architektúrák összehasonlítása
function gen_fig_6_3(S)
    fig = S.new_fig(24, 9.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Architektúra összehasonlító blokkvázlat
    ax1 = nexttile(tl); hold(ax1, 'on'); axis(ax1, 'off'); xlim(ax1, [0 100]); ylim(ax1, [0 65]);
    title(ax1, 'a) Felfüggesztési rugózási architektúrák', 'FontWeight', 'bold', 'Color', S.navy);
    S.draw_box(ax1, 4, 44, 92, 16, {'1. Hagyományos 2-rugós + ARB', 'K_{heave} = 2K_w  |  K_{\phi} = ½K_w T^2 + K_{ARB}  (csatolt!)'}, [0.91 0.95 1.0], S.blue, S.navy, 8.5);
    S.draw_box(ax1, 4, 24, 92, 16, {'2. 3-rugós (2 főrugó + Heave / Z-bar + ARB)', 'K_{heave} = 2K_w + K_{heave,3}  |  K_{\phi} függetlenül hangolható'}, [0.92 0.98 0.95], S.green, S.green, 8.5);
    S.draw_box(ax1, 4, 4,  92, 16, {'3. Teljesen szétválasztott (Decoupled Heave–Roll)', '1 Heave rugó + 1 Roll rugó: K_{heave} és K_{\phi} 100% ortogonális!'}, [1.0 0.97 0.90], S.amber, S.slate, 8.5);

    % Jobb: Heave, Roll és Egykerekes (Warp) merevség összevetése
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    cats = categorical({'2-rugós (alap)', '3-rugós (Z-bar)', 'Decoupled (Heave+Roll)'});
    cats = reordercats(cats, {'2-rugós (alap)', '3-rugós (Z-bar)', 'Decoupled (Heave+Roll)'});
    % Normalizált képesség: Heave (aero), Roll (dőlés), Egykerekes lágyság (grip bukkanón)
    M = [70 75 55; 130 75 78; 130 95 92];
    b = bar(ax2, cats, M, 0.72);
    b(1).FaceColor = S.navy; b(2).FaceColor = S.red; b(3).FaceColor = S.green;
    ylabel(ax2, 'Relatív merevség / bukkanó-követési index');
    title(ax2, 'b) Heave, Roll és egykerekes (bukkanó) képesség', 'FontWeight', 'bold');
    legend(ax2, {'Heave merevség [N/mm]', 'Roll merevség (×10 Nm/°)', 'Bukkanó-követés (100 = legjobb)'}, 'Location', 'northwest', 'FontSize', 7.8);
    ylim(ax2, [0 155]);
    S.save(fig, 'fig_6_3');
end

%% FIG 7.1: U-bar vs Z-bar erőfolyam (Heave, Roll, Egykerekes)
function gen_fig_7_1(S)
    fig = S.new_fig(24, 10);
    ax = axes(fig, 'Position', [0.02 0.04 0.96 0.88]);
    hold(ax, 'on'); axis(ax, 'off'); xlim(ax, [0 100]); ylim(ax, [0 60]);
    title(ax, 'U-bar (Roll stabilizátor, ARB) vs. Z-bar (Heave stabilizátor) működése három gerjesztési módusban', ...
        'FontWeight', 'bold', 'FontSize', 11, 'Color', S.navy);

    % Fejlécek
    S.draw_box(ax, 2,  48, 18, 9, {'Stabilizátor', 'típus'}, S.navy, S.navy, 'w', 8.8);
    S.draw_box(ax, 22, 48, 24, 9, {'Szimmetrikus Heave', '(z_L = z_R > 0, Aero/Fék)'}, S.slate, S.slate, 'w', 8.5);
    S.draw_box(ax, 48, 48, 24, 9, {'Antiszimmetrikus Roll', '(z_L = -z_R, Kanyarodás)'}, S.slate, S.slate, 'w', 8.5);
    S.draw_box(ax, 74, 48, 24, 9, {'Egykerekes bukkanó', '(z_L > 0, z_R = 0)'}, S.slate, S.slate, 'w', 8.5);

    % U-bar sor
    S.draw_box(ax, 2,  26, 18, 18, {'U-bar / Blade ARB', '(karok azonos', 'oldalon)'}, [0.91 0.95 1.0], S.blue, S.navy, 8.5);
    S.draw_box(ax, 22, 26, 24, 18, {'NEM CSAVARODIK', 'Szabadon elfordul a', 'csapágyakban (\Delta\theta = 0)', 'K_{ARB,heave} = 0'}, [0.92 0.98 0.95], S.green, S.green, 8.2);
    S.draw_box(ax, 48, 26, 24, 18, {'TELJES CSAVARODÁS', 'Mindkét kar ellentétes', 'irányba fordul (\Delta\theta = 2\theta)', 'K_{\phi,ARB} aktív!'}, [1.0 0.92 0.93], S.red, S.red, 8.2);
    S.draw_box(ax, 74, 26, 24, 18, {'CSATOLT FÉL-CSAVARÁS', 'K_{w,1-wheel} = K_w + K_{ARB,w}', 'Átviszi az ütést a másik', 'kerékre! (warp)'}, [1.0 0.97 0.90], S.amber, S.slate, 8.0);

    % Z-bar sor
    S.draw_box(ax, 2,  4, 18, 18, {'Z-bar (Heave)', '(karok 180°-kal', 'ellentétes oldalon)'}, [0.92 0.98 0.95], S.green, S.green, 8.5);
    S.draw_box(ax, 22, 4, 24, 18, {'TELJES CSAVARODÁS', 'Mindkét kar ellentétesen', 'csavarja a rudat!', 'K_{heave} = 2K_w + K_{Z-bar}'}, [1.0 0.92 0.93], S.red, S.red, 8.2);
    S.draw_box(ax, 48, 4, 24, 18, {'NEM CSAVARODIK', 'Dőléskor szabadon', 'elfordul (\Delta\theta = 0)', 'K_{\phi,Z-bar} = 0'}, [0.92 0.98 0.95], S.green, S.green, 8.2);
    S.draw_box(ax, 74, 4, 24, 18, {'CSATOLT FÉL-CSAVARÁS', 'K_{w,1-wheel} = K_w + K_{Z,w}', 'Csökkenti a független', 'kerékmozgást bukkanón'}, [1.0 0.97 0.90], S.amber, S.slate, 8.0);
    S.save(fig, 'fig_7_1');
end

%% FIG 7.2: Forgatható pengés ARB K(alpha) és 6-lépéses ANSYS iteráció
function gen_fig_7_2(S)
    fig = S.new_fig(24, 9.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Forgatható penge K_ARB(alpha) 0..90 deg (soros torziós rúd + penge hajlítás)
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    al = linspace(0, 90, 200); % 0° = legpuhább (vékony oldal hajlik), 90° = legkeményebb
    % Tipikus FS acél penge: h=22mm, b=4mm, L_arm=75mm, K_bar_lin = 180 N/mm
    E = 210e3; b = 4; h = 22; Larm = 75;
    I_min = h*b^3/12; I_max = b*h^3/12;
    I_eff = I_min * cosd(al).^2 + I_max * sind(al).^2;
    K_arm = 3 * E * I_eff / (Larm^3); % N/mm egy karra
    K_bar = 180; % N/mm torziós rúd
    % Soros eredő: 1/K_tot = 1/K_bar + 2/K_arm (két kar)
    K_tot = 1 ./ (1/K_bar + 2./K_arm);
    plot(ax1, al, K_tot, '-', 'Color', S.navy, 'LineWidth', 2.4, 'DisplayName', 'Soros eredő K_{ARB}(\alpha) [N/mm]');
    yline(ax1, K_bar, '--', 'Color', S.red, 'LineWidth', 1.4, 'DisplayName', 'Torziós rúd merevsége K_{bar} = 180 N/mm');
    yline(ax1, 130.8, ':', 'Color', S.green, 'LineWidth', 1.6, 'DisplayName', 'Csapat alapcél (130.8 N/mm)');
    xlabel(ax1, 'Penge elfordítási szög \alpha [°] (0° = puha, 90° = kemény)');
    ylabel(ax1, 'Eredő ARB merevség K_{ARB} [N/mm]');
    title(ax1, 'a) Forgatható pengés (blade-adjustable) ARB karakterisztika', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'southeast', 'FontSize', 8.0);

    % Jobb: 6-lépéses zárt ANSYS ARB folyamatábra
    ax2 = nexttile(tl); hold(ax2, 'on'); axis(ax2, 'off'); xlim(ax2, [0 100]); ylim(ax2, [0 65]);
    title(ax2, 'b) 6-lépéses ARB–ANSYS Workbench iterációs lánc', 'FontWeight', 'bold', 'Color', S.navy);
    steps = {
        '1. Suspension 2027: K_{ARB,cél} & Handover (K/2, K/4)', ...
        '2. Optimalization (3. fázis): 2D droplink → MR_{ARB}(z)', ...
        '3. KinematicTools: virtuális munkás F_{droplink} terhelés', ...
        '4. CAD + ANSYS Workbench: nagyelmozdulásos FEM (±10°)', ...
        '5. Ellenőrzés: K_{FEM} vs. K_{cél} (ha |\Delta|>5%, átméretezés)', ...
        '6. Visszacsatolás: valós K_{ARB,FEM} → Suspension 2027'
    };
    cols = {S.navy, S.blue, S.green, S.amber, S.red, S.purple};
    for k = 1:6
        y0 = 54 - (k-1)*9.5;
        S.draw_box(ax2, 5, y0, 90, 7.5, steps{k}, S.lgray, cols{k}, S.slate, 7.8);
        if k < 6
            S.draw_arrow(ax2, 50, y0, 50, y0-2, S.slate, 1.3);
        end
    end
    S.save(fig, 'fig_7_2');
end

%% FIG 8.1: 2-DOF negyedautó Bode-diagram + A_RMS(zeta) optimumgörbe (sd_core_model)
function gen_fig_8_1(S, cfg, P, core)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    Kw = cfg.K_spring_F * P.valtoszam; % 35025.6 N/m
    m1 = P.m1_F; m2 = P.m2_F; Kt = P.K_Tire;
    f = linspace(0.2, 50, 600); w = 2*pi*f;

    % Bal: |G_Fz(jw)| Bode-diagram 3 különböző zeta-ra
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    zetas = [0.25 0.60 1.50];
    cols  = {S.red, S.green, S.blue};
    lbls  = {'\zeta = 0.25 (alulcsillapított — pattogás!)', '\zeta = 0.60 (A_{RMS}-optimum)', '\zeta = 1.50 (túlcsillapított — 5–12 Hz harshness)'};
    for k = 1:3
        cw = zetas(k) * 2 * sqrt(Kw * m1);
        A11 = Kw - m1*w.^2 + 1j*w*cw;
        A22 = Kw + Kt - m2*w.^2 + 1j*w*cw;
        A12 = -(Kw + 1j*w*cw);
        Hz2 = (A11 * Kt) ./ (A11.*A22 - A12.^2);
        G = abs(Kt * (Hz2 - 1)) / 1000; % N/mm
        plot(ax1, f, G, '-', 'Color', cols{k}, 'LineWidth', 2.1, 'DisplayName', lbls{k});
    end
    xline(ax1, 3.53, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    xline(ax1, 18.3, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    text(ax1, 4.0, 260, 'f_r \approx 3.5 Hz', 'FontSize', 8, 'Color', S.slate);
    text(ax1, 19.0, 260, 'f_{unspr} \approx 18.3 Hz', 'FontSize', 8, 'Color', S.slate);
    xlabel(ax1, 'Útgerjesztési frekvencia f [Hz]'); ylabel(ax1, 'Dinamikus erőátvitel |G_{F_z}(j\omega)| [N/mm]');
    title(ax1, 'a) 2-DOF negyedautó átviteli függvény (0.2–50 Hz)', 'FontWeight', 'bold');
    ylim(ax1, [0 300]); legend(ax1, 'Location', 'northeast', 'FontSize', 7.8);

    % Jobb: U-alakú A_RMS(zeta) görbe a csapat alapmodelljére
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    zv = linspace(0.15, 2.0, 120);
    av = zeros(size(zv));
    w_a = 2 * pi * linspace(0.1, 50, 500);
    for i = 1:numel(zv)
        cw = zv(i) * 2 * sqrt(Kw * m1);
        A11 = Kw - m1*w_a.^2 + 1j*w_a*cw;
        A22 = Kw + Kt - m2*w_a.^2 + 1j*w_a*cw;
        A12 = -(Kw + 1j*w_a*cw);
        Ga = abs(Kt * ((A11*Kt)./(A11.*A22 - A12.^2) - 1)) / 1000;
        av(i) = sqrt(mean(Ga.^2));
    end
    [amin, idxm] = min(av);
    plot(ax2, zv, av, '-', 'Color', S.navy, 'LineWidth', 2.4, 'DisplayName', 'A_{RMS}(\zeta) (első tengely)');
    plot(ax2, zv(idxm), amin, 'o', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8, ...
        'DisplayName', sprintf('Optimum: \\zeta_{opt} = %.2f (A_{RMS} = %.1f N/mm)', zv(idxm), amin));
    plot(ax2, 0.719, interp1(zv, av, 0.719), 's', 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'k', 'MarkerSize', 7, ...
        'DisplayName', 'LSR Click 4 (\zeta = 0.72, +0.3%)');
    xlabel(ax2, 'Relatív csillapítási tényező \zeta [-]'); ylabel(ax2, 'Tapadási mutató A_{RMS} [N/mm]');
    title(ax2, 'b) U-alakú A_{RMS}(\zeta) optimumgörbe', 'FontWeight', 'bold');
    ylim(ax2, [110 145]); legend(ax2, 'Location', 'north', 'FontSize', 8.0);
    S.save(fig, 'fig_8_1');
end

%% FIG 8.2: Valós 4-utas damper F(v) (1-6 klikk) + szlalom RK4 terhelésátadás
function gen_fig_8_2(S, cfg, P, D)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Valós 4-utas damper F(v) görbék (Click 3, 4, 5, 6)
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    v_pos = linspace(0, 0.25, 120); % m/s (húzó = +v, nyomó = -v), térd v_k = 0.05 m/s
    vk = 0.05;
    clicks = [3 4 5 6]; cols = {S.red, S.navy, S.green, S.amber};
    for idx = 1:4
        c = clicks(idx);
        cLSR = D(1, c); cLSC = D(2, c); cHSR = D(3, c); cHSC = D(4, c);
        F_reb = (v_pos <= vk) .* (cLSR * v_pos) + (v_pos > vk) .* (cLSR*vk + cHSR*(v_pos - vk));
        F_cmp = (v_pos <= vk) .* (cLSC * v_pos) + (v_pos > vk) .* (cLSC*vk + cHSC*(v_pos - vk));
        plot(ax1, [ -fliplr(v_pos) v_pos ]*1000, [ -fliplr(F_cmp) F_reb ], '-', 'Color', cols{idx}, 'LineWidth', 1.9, ...
            'DisplayName', sprintf('Click %d (LSR=%.0f, LSC=%.0f Ns/m)', c, cLSR, cLSC));
    end
    xline(ax1, 0, 'Color', S.slate, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    yline(ax1, 0, 'Color', S.slate, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    xline(ax1, 50, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    xline(ax1, -50, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    text(ax1, 60, 420, 'HSR (Húzó)', 'FontSize', 8, 'Color', S.slate);
    text(ax1, -230, -460, 'HSC (Nyomó)', 'FontSize', 8, 'Color', S.slate);
    xlabel(ax1, 'Dugattyúsebesség v_d [mm/s] (- nyomó, + húzó)'); ylabel(ax1, 'Csillapítóerő F_d [N]');
    title(ax1, 'a) Csapat 4-utas damper karakterisztika (Click 3–6)', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.6);

    % Jobb: Szlalom (54 km/h, 9 m bójatávolság => f=0.833 Hz) válasz
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    t = linspace(0, 2.4, 500); f_sl = 0.833; w = 2*pi*f_sl;
    M_in = sin(w*t);
    % Valós f_roll = 6.94 Hz, zeta_roll = 0.949, g_s = 0.268
    r = f_sl / 6.94; z = 0.949; gs = 0.268;
    H_with_c = gs + (1 - gs) * (1 + 2j*z*r) / (1 - r^2 + 2j*z*r);
    H_no_c   = gs + (1 - gs) * (1) / (1 - r^2 + 2j*z*r);
    plot(ax2, t, M_in, '--', 'Color', S.slate, 'LineWidth', 1.4, 'DisplayName', 'Gerjesztés M_{roll}(t) (FSG 54 km/h)');
    plot(ax2, t, abs(H_with_c)*sin(w*t + angle(H_with_c)), '-', 'Color', S.green, 'LineWidth', 2.2, ...
        'DisplayName', sprintf('Valós H_{tot} (\\phi_{lag} = %.2f°)', -rad2deg(angle(H_with_c))));
    plot(ax2, t, abs(H_no_c)*sin(w*t + angle(H_no_c)), '-.', 'Color', S.red, 'LineWidth', 1.9, ...
        'DisplayName', sprintf('Régi modell csillapító-nyomaték nélkül (\\phi = %.1f°)', -rad2deg(angle(H_no_c))));
    xlabel(ax2, 'Idő t [s]'); ylabel(ax2, 'Normalizált terhelésátadás [-]');
    title(ax2, 'b) FSG szlalom tranziens válasz (f_{sl} = 0.833 Hz)', 'FontWeight', 'bold');
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 1, 'FontSize', 7.9);
    S.save(fig, 'fig_8_2');
end

%% FIG 9.1: DAA vs 5-linkes Multilink 10" felni/agymotor burkolóban (valós pontokkal)
function gen_fig_9_1(S, resF)
    fig = S.new_fig(24, 10);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    P0 = resF.L.positions(:, :, resF.zero_wheel, resF.zero_steer, resF.zero_roll);

    % Bal: Valós DAA Front elölnézet (YZ) 10" felnivel és agymotorral
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    % Felni belső kontúr (R_inner=119 mm, width=195 mm, WC=[0,600,193])
    rectangle(ax1, 'Position', [600-97.5, 193-119, 195, 238], 'FaceColor', [0.92 0.94 0.96], 'EdgeColor', S.slate, 'LineWidth', 1.5);
    % Agymotor henger (r=48mm, L=160.2mm, y_off=-63.4mm)
    rectangle(ax1, 'Position', [600-63.4-80.1, 193-48, 160.2, 96], 'FaceColor', [0.98 0.88 0.88], 'EdgeColor', S.red, 'LineWidth', 1.4);
    text(ax1, 536, 193, 'Agymotor', 'HorizontalAlignment', 'center', 'FontSize', 7.8, 'FontWeight', 'bold', 'Color', S.red);
    % Lengőkarok
    plot(ax1, [P0(1,2) P0(3,2)], [P0(1,3) P0(3,3)], '-', 'Color', S.navy, 'LineWidth', 2.4, 'DisplayName', 'Felső A-arm (UF/UR)');
    plot(ax1, [P0(4,2) P0(6,2)], [P0(4,3) P0(6,3)], '-', 'Color', S.blue, 'LineWidth', 2.4, 'DisplayName', 'Alsó A-arm (LF/LR)');
    plot(ax1, [P0(7,2) P0(8,2)], [P0(7,3) P0(8,3)], '--', 'Color', S.amber, 'LineWidth', 2.0, 'DisplayName', 'Tie-rod (kormányrúd)');
    % Fizikai Kingpin tengely (UBJ - LBJ -> talaj)
    kp = P0(3,:) - P0(6,:); kg = P0(3,:) - (P0(3,3)/kp(3))*kp;
    plot(ax1, [P0(3,2) kg(2)], [P0(3,3) 0], '-.', 'Color', S.green, 'LineWidth', 2.0, 'DisplayName', 'Fizikai Kingpin (KPI=11.9°)');
    plot(ax1, [P0(3,2) P0(6,2)], [P0(3,3) P0(6,3)], 'o', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 6, 'HandleVisibility', 'off');
    yline(ax1, 0, 'k-', 'LineWidth', 1.5, 'HandleVisibility', 'off');
    xlabel(ax1, 'Y [mm] (jármű középvonalától balra)'); ylabel(ax1, 'Z [mm] (talajtól)');
    title(ax1, 'a) Valós DAA Front (10" felni + agymotor)', 'FontWeight', 'bold');
    xlim(ax1, [180 720]); ylim(ax1, [-20 380]); axis(ax1, 'equal');
    legend(ax1, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 7.6);

    % Jobb: 5-linkes Multilink felülnézeti (XY) virtuális csapszeg elv
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    rectangle(ax2, 'Position', [-203, 600-95, 406, 190], 'Curvature', [0.15 0.15], 'FaceColor', [0.92 0.94 0.96], 'EdgeColor', S.slate, 'LineWidth', 1.4);
    % 2 alsó szétválasztott rúd, amelyek virtuális metszéspontja a kerék belsejében van!
    plot(ax2, [120 45], [226 530], '-', 'Color', S.blue, 'LineWidth', 2.4, 'DisplayName', 'Link 3 (alsó első)');
    plot(ax2, [-162 -55], [226 525], '-', 'Color', S.navy, 'LineWidth', 2.4, 'DisplayName', 'Link 4 (alsó hátsó)');
    % Meghosszabbítás -> virtuális gömbfej!
    plot(ax2, [45 12], [530 605], ':', 'Color', S.blue, 'LineWidth', 1.6, 'HandleVisibility', 'off');
    plot(ax2, [-55 12], [525 605], ':', 'Color', S.navy, 'LineWidth', 1.6, 'HandleVisibility', 'off');
    plot(ax2, 12, 605, 'p', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'k', 'MarkerSize', 12, 'DisplayName', 'Virtuális alsó csapszeg (ISA)');
    plot(ax2, [45 -55], [530 525], 'o', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'k', 'MarkerSize', 6, 'DisplayName', 'Fizikai upright csuklók');
    text(ax2, -160, 625, {'Virtuális tengely áthalad', 'az agymotoron (r_s \rightarrow 0!)'}, 'FontSize', 8.2, 'FontWeight', 'bold', 'Color', S.red);
    xlabel(ax2, 'X [mm] (+ előre)'); ylabel(ax2, 'Y [mm] (+ balra)');
    title(ax2, 'b) 5-linkes Multilink: virtuális csapszegtengely elve', 'FontWeight', 'bold');
    xlim(ax2, [-230 230]); ylim(ax2, [200 720]);
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 7.6);
    S.save(fig, 'fig_9_1');
end

%% FIG 9.2: Valós DAA_Front kormányzási camber & Milliken vs OptG Ackermann
function gen_fig_9_2(S, resF, cfgF)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    zw = resF.zero_wheel; zr = resF.zero_roll;
    sr = resF.steering_range;
    idx = sr >= 0; sr_p = sr(idx); % 0..+25 mm bal kanyar (L=belső, R=külső)
    d_in  = abs(squeeze(resF.L.toe(zw, idx, zr)));
    d_out = abs(squeeze(resF.R.toe(zw, idx, zr)));
    gam_in  = squeeze(resF.L.camber(zw, idx, zr));
    gam_out = squeeze(resF.R.camber(zw, idx, zr));

    % Analitikus camber közelítés
    kpi0 = resF.L.kpi(zw, resF.zero_steer, zr);
    cas0 = resF.L.caster(zw, resF.zero_steer, zr);
    gam_out_an = -cas0*sind(d_out) + kpi0*(1 - cosd(d_out));
    gam_in_an  = +cas0*sind(d_in)  + kpi0*(1 - cosd(d_in));

    % Bal: Kormányzási camber-nyereség (3D solver vs analitikus)
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    plot(ax1, d_out, gam_out, '-o', 'Color', S.navy, 'MarkerSize', 5, 'LineWidth', 2.2, 'DisplayName', 'Külső kerék \gamma_{out} (3D solver)');
    plot(ax1, d_out, gam_out_an, '--', 'Color', S.blue, 'LineWidth', 1.6, 'DisplayName', 'Külső kerék (analitikus: -\tau sin\delta + \sigma(1-cos\delta))');
    plot(ax1, d_in, gam_in, '-s', 'Color', S.red, 'MarkerSize', 5, 'LineWidth', 2.2, 'DisplayName', 'Belső kerék \gamma_{in} (3D solver)');
    plot(ax1, d_in, gam_in_an, '--', 'Color', S.amber, 'LineWidth', 1.6, 'DisplayName', 'Belső kerék (analitikus)');
    yline(ax1, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    xlabel(ax1, 'Kormányzott kerékszög \delta [°]'); ylabel(ax1, 'Kerékdőlés-változás \Delta\gamma [°]');
    title(ax1, 'a) Kormányzási camber-nyereség (DAA\_Front\_Points)', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.8);

    % Jobb: Előjeles Milliken vs OptimumKinematics Ackermann (Anti-Ackermann!)
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    W = cfgF.S.Wheelbase; Tf = 2 * resF.L.half_track(zw, resF.zero_steer, zr);
    ack_m = nan(size(sr_p)); ack_ok = nan(size(sr_p));
    for k = 2:numel(sr_p)
        di_id = atand(W / (W/tand(d_out(k)) - Tf));
        do_id = atand(W / (W/tand(d_in(k))  + Tf));
        ack_m(k)  = (d_in(k) - d_out(k)) / (di_id - d_out(k)) * 100;
        ack_ok(k) = (d_in(k) - d_out(k)) / (d_in(k) - do_id)  * 100;
    end
    plot(ax2, sr_p(2:end), ack_m(2:end),  '-o', 'Color', S.navy, 'MarkerSize', 6, 'LineWidth', 2.2, 'DisplayName', 'Előjeles Milliken Ack_{Mill} [%]');
    plot(ax2, sr_p(2:end), ack_ok(2:end), '-s', 'Color', S.red,  'MarkerSize', 6, 'LineWidth', 2.2, 'DisplayName', 'OptimumKinematics Ack_{OK} [%]');
    yline(ax2, 0, '--', 'Color', S.green, 'LineWidth', 1.5, 'DisplayName', 'Párhuzamos kormányzás (0%)');
    text(ax2, 10, -8, 'Anti-Ackermann tartomány (< 0%)', 'Color', S.red, 'FontWeight', 'bold', 'FontSize', 8.5);
    xlabel(ax2, 'Fogasléc-elmozdulás y_{rack} [mm]'); ylabel(ax2, 'Ackermann százalék [%]');
    title(ax2, 'b) Milliken vs. OptimumKinematics Ackermann', 'FontWeight', 'bold');
    ylim(ax2, [-40 15]); legend(ax2, 'Location', 'southwest', 'FontSize', 8.0);
    S.save(fig, 'fig_9_2');
end

%% FIG 9.3: b_nokp hatása + 3D RC migráció (heave & roll)
function gen_fig_9_3(S, resF)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    zw = resF.zero_wheel; zs = resF.zero_steer; zr = resF.zero_roll;
    wt = resF.wheel_travel_range;
    rr = resF.roll_range;

    % Bal: h_RC(z_w) és b_nokp korrigált vs nyers FVIC_y
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    rc_z = squeeze(resF.roll_center(:, zs, zr, 3));
    yyaxis(ax1, 'left');
    plot(ax1, wt, rc_z, '-o', 'Color', S.navy, 'MarkerSize', 4.5, 'LineWidth', 2.3, 'DisplayName', '3D RC magasság h_{RC}(z_w) [mm]');
    yregion(ax1, 20, 50, 'FaceColor', S.green, 'FaceAlpha', 0.12, 'DisplayName', 'FS célzóna (20–50 mm)');
    ylabel(ax1, '3D Roll Center magasság h_{RC} [mm]', 'Color', S.navy);
    yyaxis(ax1, 'right');
    fvsa = squeeze(resF.L.front_vsa(:, zs, zr));
    plot(ax1, wt, fvsa/1000, '--s', 'Color', S.amber, 'MarkerSize', 4.5, 'LineWidth', 1.9, 'DisplayName', 'FVSA hossz [m]');
    ylabel(ax1, 'FVSA virtuális lengőkarhossz [m]', 'Color', S.amber);
    xlabel(ax1, 'Kerékút z_w [mm] (+ berugózás)');
    title(ax1, 'a) 3D RC magasság (k_{RC}=1.54!) és FVSA heave alatt', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'north', 'FontSize', 7.8);

    % Jobb: RC roll-migráció (y_RC, z_RC)
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    rc_y = squeeze(resF.roll_center(zw, zs, :, 2));
    rc_zr = squeeze(resF.roll_center(zw, zs, :, 3));
    plot(ax2, rc_y, rc_zr, '-o', 'Color', S.red, 'MarkerFaceColor', S.red, 'MarkerSize', 6, 'LineWidth', 2.2, ...
        'DisplayName', '3D RC pálya (\phi = -3° → +3°)');
    for k = [1 3 4 5 7]
        text(ax2, rc_y(k), rc_zr(k)+0.6, sprintf('%+.0f°', rr(k)), 'HorizontalAlignment', 'center', 'FontSize', 8.2, 'FontWeight', 'bold', 'Color', S.slate);
    end
    text(ax2, 0, 72.5, {'b_{nokp} korrekció @ +20 mm heave:', '480 mm (22%) FVIC-hiba eliminálva!'}, ...
        'HorizontalAlignment', 'center', 'BackgroundColor', S.lgray, 'EdgeColor', S.navy, 'FontSize', 8.0, 'Margin', 4);
    xlabel(ax2, '3D RC oldalirányú pozíció y_{RC} [mm]'); ylabel(ax2, '3D RC magasság z_{RC} [mm]');
    title(ax2, 'b) 3D Roll Center migráció dőlés alatt (\pm47 mm/°)', 'FontWeight', 'bold');
    ylim(ax2, [70 80]); legend(ax2, 'Location', 'southwest', 'FontSize', 8.2);
    S.save(fig, 'fig_9_3');
end

%% FIG 9.4: Anti-Dive (92.4%), Caster-vándorlás, Bump Steer és Ütközésvizsgálat
function gen_fig_9_4(S, resF, cfgF)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    zs = resF.zero_steer; zr = resF.zero_roll;
    wt = resF.wheel_travel_range;

    % Bal: Anti-Dive (65% FBB) + Caster & Bump Steer heave alatt
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    cas = squeeze(resF.L.caster(:, zs, zr));
    toe = squeeze(resF.L.toe(:, zs, zr));
    yyaxis(ax1, 'left');
    plot(ax1, wt, cas, '-o', 'Color', S.navy, 'MarkerSize', 4.5, 'LineWidth', 2.2, 'DisplayName', 'Caster \tau(z_w) [°] (+1.23°/10mm!)');
    ylabel(ax1, 'Caster szög \tau [°]', 'Color', S.navy);
    yyaxis(ax1, 'right');
    plot(ax1, wt, toe, '-s', 'Color', S.red, 'MarkerSize', 4.5, 'LineWidth', 2.2, 'DisplayName', 'Bump Steer \delta_{toe}(z_w) [°] (össz. 1.48°!)');
    yregion(ax1, -0.10, 0.10, 'FaceColor', S.green, 'FaceAlpha', 0.15, 'DisplayName', 'FS Bump Steer cél (\pm0.10°)');
    ylabel(ax1, 'Bump Steer \delta_{toe} [°]', 'Color', S.red);
    xlabel(ax1, 'Kerékút z_w [mm] (+ berugózás)');
    title(ax1, 'a) Rövid SVSA (92.4% AD) → extrém Caster & Bump Steer', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'southwest', 'FontSize', 7.6);

    % Jobb: 3D Ericson ütközésvizsgálat összefoglaló (minimális hézagok)
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    cats = categorical({'Tie-rod ↔ Agymotor', 'LCA első ↔ Tie-rod', 'LCA hátsó ↔ 10" Felni'});
    cats = reordercats(cats, {'Tie-rod ↔ Agymotor', 'LCA első ↔ Tie-rod', 'LCA hátsó ↔ 10" Felni'});
    gaps = [-3.042, 4.734, 13.358];
    b = bar(ax2, cats, gaps, 0.52, 'FaceColor', 'flat', 'HandleVisibility', 'off');
    b.CData = [S.red; S.amber; S.green];
    yline(ax2, 3.0, '--', 'Color', S.navy, 'LineWidth', 1.6, 'DisplayName', 'Min. biztonsági hézag (+3.0 mm)');
    yline(ax2, 0.0, '-',  'Color', 'k', 'LineWidth', 1.0, 'HandleVisibility', 'off');
    for k = 1:3
        yo = gaps(k) + sign(gaps(k))*0.9;
        text(ax2, k, yo, sprintf('%+.2f mm', gaps(k)), 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'FontSize', 8.8);
    end
    ylabel(ax2, 'Minimális felületi hézag (Ericson 3D) [mm]');
    title(ax2, 'b) Ütközésvizsgálat (77 állapot: 4 ütközés!)', 'FontWeight', 'bold');
    ylim(ax2, [-6 17]); legend(ax2, 'Location', 'northwest', 'FontSize', 8.2);
    S.save(fig, 'fig_9_4');
end

%% FIG 10.1: Zárt tervezési hurok + Iter 0 -> Iter 3 konvergencia-görbék
function gen_fig_10_1(S)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Zárt iterációs blokkdiagram
    ax1 = nexttile(tl); hold(ax1, 'on'); axis(ax1, 'off'); xlim(ax1, [0 100]); ylim(ax1, [0 65]);
    title(ax1, 'a) 3-modulos zárt tervezési hurok', 'FontWeight', 'bold', 'Color', S.navy);
    S.draw_box(ax1, 22, 49, 56, 12, {'1. Suspension 2027', 'K_s, K_{ARB}, MR(z), Klikk, Handover'}, S.navy, S.navy, 'w', 8.5);
    S.draw_box(ax1, 22, 28, 56, 12, {'2. Optimalization (3 fázis)', 'Rudazat → 9D Rocker → 2D ARB'}, [0.91 0.95 1.0], S.blue, S.navy, 8.5);
    S.draw_box(ax1, 22, 7,  56, 12, {'3. KinematicTools + ANSYS / OK', 'Valós h_{RC}, k_{RC}, MR, K_{ARB,FEM}, Ericson'}, [0.92 0.98 0.95], S.green, S.green, 8.2);
    S.draw_arrow(ax1, 50, 49, 50, 40, S.slate, 1.8);
    S.draw_arrow(ax1, 50, 28, 50, 19, S.slate, 1.8);
    % Visszacsatoló ág (bal oldal)
    plot(ax1, [22 8 8 22], [13 13 55 55], '-', 'Color', S.red, 'LineWidth', 2.0);
    S.draw_arrow(ax1, 12, 55, 22, 55, S.red, 2.0);
    text(ax1, 4, 34, {'Visszacsatolás', '(h_{RC}, k_{RC}, MR, K_{ARB})'}, 'Rotation', 90, ...
        'HorizontalAlignment', 'center', 'Color', S.red, 'FontWeight', 'bold', 'FontSize', 8.0);

    % Jobb: Iter 0 -> Iter 3 konvergencia (valós compute_ch10_closed_loop számok!)
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    it = 0:3;
    tltd = [47.45, 44.97, 48.36, 48.34];
    jack = [2.21,  4.60,  2.05,  2.08];
    yyaxis(ax2, 'left');
    plot(ax2, it, tltd, '-o', 'Color', S.navy, 'MarkerFaceColor', S.navy, 'MarkerSize', 7, 'LineWidth', 2.3, 'DisplayName', 'TLLTD [%] (cél: 48–55%)');
    yregion(ax2, 48, 55, 'FaceColor', S.green, 'FaceAlpha', 0.12, 'DisplayName', 'TLLTD célzóna');
    ylabel(ax2, 'TLLTD (első tengely) [%]', 'Color', S.navy); ylim(ax2, [43 52]);
    yyaxis(ax2, 'right');
    plot(ax2, it, jack, '--s', 'Color', S.red, 'MarkerFaceColor', S.red, 'MarkerSize', 7, 'LineWidth', 2.1, 'DisplayName', 'Jacking emelkedés \Delta h_{jack} [mm]');
    ylabel(ax2, 'Jacking emelkedés \Delta h_{jack} [mm]', 'Color', S.red); ylim(ax2, [1 5.5]);
    xticks(ax2, 0:3); xticklabels(ax2, {'Iter 0 (becslés)', 'Iter 1 (KT sokk)', 'Iter 2 (opt+FEM)', 'Iter 3 (konverg.)'});
    title(ax2, 'b) Valós zárt iterációs konvergencia (3 lépés!)', 'FontWeight', 'bold');
    legend(ax2, 'Location', 'north', 'FontSize', 7.8);
    S.save(fig, 'fig_10_1');
end

%% FIG 10.2: Formula Student futóműfejlesztési V-modell
function gen_fig_10_2(S)
    fig = S.new_fig(24, 11);
    ax = axes(fig, 'Position', [0.02 0.04 0.96 0.88]);
    hold(ax, 'on'); axis(ax, 'off'); xlim(ax, [0 100]); ylim(ax, [0 64]);
    title(ax, 'Formula Student futóműfejlesztési V-modell: Elmélet → MATLAB → Validáció → Pályateszt', ...
        'FontWeight', 'bold', 'FontSize', 11.5, 'Color', S.navy);

    % Bal ág (Tervezés — fentről lefelé)
    S.draw_box(ax, 3,  48, 28, 10, {'1. Járműcélok & Gumiadat', 'Ch01–04: Tömeg, TTC, Aero'}, S.navy, S.navy, 'w', 8.3);
    S.draw_box(ax, 10, 33, 28, 10, {'2. Merevség & Csillapítás', 'Ch05–08: Suspension 2027'}, [0.91 0.95 1.0], S.blue, S.navy, 8.3);
    S.draw_box(ax, 18, 18, 28, 10, {'3. 3D Kinematika & Rudazat', 'Ch09: Optimalization (3 fázis)'}, [0.91 0.95 1.0], S.blue, S.navy, 8.3);

    % Alsó csúcs (Gyártás & CAD)
    S.draw_box(ax, 36, 3, 28, 10, {'4. Részletes CAD & Gyártás', 'Hardpointok, Rocker, ARB, Upright'}, S.amber, S.amber, 'w', 8.5);

    % Jobb ág (Validáció — lentről felfelé)
    S.draw_box(ax, 54, 18, 28, 10, {'5. Szoftveres Validáció', 'OptimumKinematics + ANSYS FEM'}, [0.92 0.98 0.95], S.green, S.green, 8.3);
    S.draw_box(ax, 62, 33, 28, 10, {'6. Labor & 4-Post Rig', 'K_w, K_{ARB}, K_{ch}, A_{RMS}, Mérleg'}, [0.92 0.98 0.95], S.green, S.green, 8.3);
    S.draw_box(ax, 69, 48, 28, 10, {'7. Pályateszt & Kalibrálás', 'Potik, IMU, IR gumi, Skidpad'}, S.red, S.red, 'w', 8.3);

    % V-nyilak
    S.draw_arrow(ax, 17, 48, 22, 43, S.navy, 1.8);
    S.draw_arrow(ax, 24, 33, 30, 28, S.blue, 1.8);
    S.draw_arrow(ax, 34, 18, 43, 13, S.amber, 1.8);
    S.draw_arrow(ax, 57, 13, 66, 18, S.green, 1.8);
    S.draw_arrow(ax, 70, 28, 75, 33, S.green, 1.8);
    S.draw_arrow(ax, 78, 43, 83, 48, S.red, 1.8);

    % Vízszintes kereszt-ellenőrzési nyilak
    plot(ax, [31 69], [53 53], ':', 'Color', S.slate, 'LineWidth', 1.3);
    text(ax, 50, 55.2, 'C_L A, \partial\phi/\partial a_y, K_{US} kalibrálás', 'HorizontalAlignment', 'center', 'FontSize', 7.8, 'Color', S.slate);
    plot(ax, [38 62], [38 38], ':', 'Color', S.slate, 'LineWidth', 1.3);
    text(ax, 50, 40.2, 'K_w, K_{ARB}, A_{RMS} validáció', 'HorizontalAlignment', 'center', 'FontSize', 7.8, 'Color', S.slate);
    plot(ax, [46 54], [23 23], ':', 'Color', S.slate, 'LineWidth', 1.3);
    text(ax, 50, 25.2, '<0.05°, <1mm', 'HorizontalAlignment', 'center', 'FontSize', 7.6, 'Color', S.slate);
    S.save(fig, 'fig_10_2');
end
