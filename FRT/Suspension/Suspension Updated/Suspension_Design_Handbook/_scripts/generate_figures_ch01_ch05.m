% GENERATE_FIGURES_CH01_CH05  Publikációs minőségű MATLAB ábrák (1–5. fejezet, 16 ábra)
%   Valós Suspension 2027 (sd_core_model, sd_params_io) fizikai motorral!

function generate_figures_ch01_ch05()
    addpath(fullfile(pwd, 'Suspension 2027'), fullfile(pwd, 'Suspension 2027', 'lib'));
    S = fig_style();
    io = sd_params_io(); core = sd_core_model();
    cfg = io.default_params(); D = io.default_damper();
    [P, O] = io.build_P_O(cfg, D);

    fprintf('=== Generating Figures Ch01 - Ch05 ===\n');
    gen_fig_1_1(S);
    gen_fig_1_2(S, cfg);
    gen_fig_1_3(S);
    gen_fig_2_1(S);
    gen_fig_2_2(S);
    gen_fig_2_3(S);
    gen_fig_3_1(S);
    gen_fig_3_2(S, cfg);
    gen_fig_3_3(S);
    gen_fig_4_1(S);
    gen_fig_4_2(S, cfg);
    gen_fig_4_3(S, cfg, P, core);
    gen_fig_4_4(S, cfg, P, O, core);
    gen_fig_5_1(S, cfg);
    gen_fig_5_2(S, cfg);
    gen_fig_5_3(S, cfg, P, O, core);
    fprintf('=== Done Ch01 - Ch05 (16 figures) ===\n');
end

%% FIG 1.1: FS dinamikus versenyszámok g-g és v-R síkon
function gen_fig_1_1(S)
    fig = S.new_fig(24, 10.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: g-g diagram
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    th = linspace(0, 2*pi, 300);
    % 100 km/h aero burkoló vs 45 km/h mechanikai burkoló
    plot(ax1, 2.35*cos(th), 2.10*sin(th), '--', 'Color', S.blue, 'LineWidth', 1.6, 'DisplayName', 'Aero burkoló (100 km/h)');
    plot(ax1, 1.75*cos(th), 1.55*sin(th), '-',  'Color', S.navy, 'LineWidth', 2.0, 'DisplayName', 'Mechanikai határ (45 km/h)');
    % Versenyszám zónák
    fill(ax1, [-0.25 0.25 0.25 -0.25], [0.0 0.0 1.65 1.65], S.green, 'FaceAlpha', 0.25, 'EdgeColor', S.green, 'LineWidth', 1.4, 'DisplayName', 'Acceleration (75 m)');
    fill(ax1, [1.45 1.95 1.95 1.45], [-0.2 0.2 0.2 -0.2], S.red, 'FaceAlpha', 0.28, 'EdgeColor', S.red, 'LineWidth', 1.4, 'DisplayName', 'Skidpad (R = 9.125 m)');
    fill(ax1, [-1.95 -1.45 -1.45 -1.95], [-0.2 0.2 0.2 -0.2], S.red, 'FaceAlpha', 0.28, 'EdgeColor', S.red, 'HandleVisibility', 'off');
    % Autocross/Endurance kombinált pontfelhő (ellipszis sáv)
    t_ac = linspace(0, 2*pi, 120);
    fill(ax1, 1.85*cos(t_ac), 1.65*sin(t_ac), S.amber, 'FaceAlpha', 0.12, 'EdgeColor', S.amber, 'LineStyle', ':', 'LineWidth', 1.5, 'DisplayName', 'Autocross / Endurance');
    xline(ax1, 0, 'Color', S.slate, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    yline(ax1, 0, 'Color', S.slate, 'LineWidth', 0.8, 'HandleVisibility', 'off');
    xlabel(ax1, 'Oldalgyorsulás a_y [g]'); ylabel(ax1, 'Hosszirányú gyorsulás a_x [g]');
    title(ax1, 'a) Formula Student g–g működési tartományok', 'FontWeight', 'bold');
    xlim(ax1, [-2.6 2.6]); ylim(ax1, [-2.4 2.4]); axis(ax1, 'equal');
    legend(ax1, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.2);

    % Jobb: Sebesség vs. Kanyarsugár
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    R = linspace(4, 45, 250);
    v_15g = sqrt(1.5*9.81*R)*3.6;
    v_20g = sqrt(2.0*9.81*R)*3.6;
    v_aero = sqrt(2.4*9.81*R)*3.6;
    plot(ax2, R, v_15g, '--', 'Color', S.slate, 'LineWidth', 1.4, 'DisplayName', 'a_y = 1.5 g (mechanikai)');
    plot(ax2, R, v_20g, '-',  'Color', S.navy,  'LineWidth', 2.0, 'DisplayName', 'a_y = 2.0 g (FS alapcél)');
    plot(ax2, R, v_aero, '-.', 'Color', S.blue, 'LineWidth', 1.7, 'DisplayName', 'a_y = 2.4 g (nagy aero)');
    % Zónák
    xregion(ax2, 4.5, 11, 'FaceColor', S.red, 'FaceAlpha', 0.10, 'DisplayName', 'Skidpad & Hajtűkanyarok');
    xregion(ax2, 11, 25, 'FaceColor', S.amber, 'FaceAlpha', 0.10, 'DisplayName', 'Autocross / Szlalom');
    xregion(ax2, 25, 45, 'FaceColor', S.green, 'FaceAlpha', 0.10, 'DisplayName', 'Gyors kanyarok (Aero domináns)');
    plot(ax2, 9.125, 44.5, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 7, 'HandleVisibility', 'off');
    text(ax2, 10.2, 42, 'Skidpad (9.1 m, ~45 km/h)', 'FontSize', 8.5, 'Color', S.red, 'FontWeight', 'bold');
    yline(ax2, 70, ':', 'Color', S.blue, 'LineWidth', 1.2, 'HandleVisibility', 'off');
    text(ax2, 26, 73, 'Aero-dominancia küszöb (~70 km/h)', 'FontSize', 8.2, 'Color', S.blue);
    xlabel(ax2, 'Kanyarsugár R [m]'); ylabel(ax2, 'Kanyarsebesség v [km/h]');
    title(ax2, 'b) Sebesség–kanyarsugár tartományok és aero-határ', 'FontWeight', 'bold');
    xlim(ax2, [4 45]); ylim(ax2, [20 120]);
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.0);
    S.save(fig, 'fig_1_1');
end

%% FIG 1.2: Tengelytáv (L) és nyomtáv (T) kompromisszum
function gen_fig_1_2(S, cfg)
    fig = S.new_fig(24, 10);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Nyomtáv vs. terhelésátadás & Tilt Test tartalék
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    T = linspace(1.05, 1.35, 150);
    SSF = T ./ (2 * cfg.h_CG_total);
    theta_tilt = atand(SSF);
    dFz_rel = (cfg.h_CG_total ./ T) * 1.8; % normalizált terhelésátadás 1.8g-nél
    yyaxis(ax1, 'left');
    plot(ax1, T*1000, theta_tilt, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'Felborulási szög \theta_{tilt} [°]');
    yline(ax1, 60, '--', 'Color', S.red, 'LineWidth', 1.5, 'DisplayName', 'FS szabályzat (60° Tilt Test)');
    ylabel(ax1, 'Statikus felborulási szög \theta_{tilt} [°]', 'Color', S.navy);
    ylim(ax1, [58 72]);
    yyaxis(ax1, 'right');
    % Kétkerék tapadásveszteség (C_V = 0.16 tipikus FS gumi)
    grip_loss_pct = 16 * (dFz_rel).^2;
    plot(ax1, T*1000, grip_loss_pct, '-', 'Color', S.amber, 'LineWidth', 2.2, 'DisplayName', 'Terhelésátadási tapadásveszteség [%]');
    ylabel(ax1, 'Tengely tapadásveszteség (1.8 g) [%]', 'Color', S.amber);
    xline(ax1, 1200, ':', 'Color', S.green, 'LineWidth', 1.8, 'DisplayName', 'Csapat alapmodell (T = 1200 mm)');
    xlabel(ax1, 'Nyomtáv T [mm]');
    title(ax1, 'a) Nyomtáv (T) hatása a Tilt Test-re és tapadásveszteségre', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.0);

    % Jobb: Tengelytáv vs. fékezési átterhelődés & effektív kanyarsugár
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    L = linspace(1.525, 1.650, 150);
    dFz_x = cfg.m_total * 1.8 * 9.81 * cfg.h_CG_total ./ L;
    % 4.5m belső kapusugárnál effektív fordulókör (25° max kerékszög)
    R_turn = L ./ tand(25) + 0.6;
    yyaxis(ax2, 'left');
    plot(ax2, L*1000, dFz_x, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'Hosszirányú \DeltaF_{z,x} (1.8 g fék) [N]');
    ylabel(ax2, 'Hosszirányú terhelésátadás \DeltaF_{z,x} [N]', 'Color', S.navy);
    yyaxis(ax2, 'right');
    plot(ax2, L*1000, R_turn, '-', 'Color', S.red, 'LineWidth', 2.2, 'DisplayName', 'Min. külső fordulósugár (\delta=25°) [m]');
    ylabel(ax2, 'Minimális külső fordulósugár [m]', 'Color', S.red);
    xline(ax2, 1540, ':', 'Color', S.green, 'LineWidth', 1.8, 'DisplayName', 'Csapat alapmodell (L = 1540 mm)');
    xline(ax2, 1525, '--', 'Color', S.slate, 'LineWidth', 1.3, 'DisplayName', 'FSAE/FSG minimum (1525 mm)');
    xlabel(ax2, 'Tengelytáv L [mm]');
    title(ax2, 'b) Tengelytáv (L) hatása fékezésre és fordulókörre', 'FontWeight', 'bold');
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.0);
    S.save(fig, 'fig_1_2');
end

%% FIG 1.3: Legyezési tehetetlenségi nyomaték (I_zz) megoszlás (Rouelle, 2015 + FRT)
function gen_fig_1_3(S)
    fig = S.new_fig(24, 9.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Komponensek hozzájárulása I_zz-hez (m*r^2)
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    cats = categorical({'4× Sarki NSM', 'Váz + Aero', 'Akkumulátor', 'Pilóta', 'Inverter/Hajtás'});
    cats = reordercats(cats, {'4× Sarki NSM', 'Váz + Aero', 'Akkumulátor', 'Pilóta', 'Inverter/Hajtás'});
    % 4*10.45*(0.77^2 + 0.60^2) = 39.8 kg*m^2!
    vals = [39.8, 28.5, 11.2, 14.5, 6.0];
    b = bar(ax1, cats, vals, 0.58, 'FaceColor', 'flat');
    b.CData = [S.red; S.navy; S.green; S.amber; S.slate];
    for k = 1:numel(vals)
        text(ax1, k, vals(k) + 1.4, sprintf('%.1f kg·m²\n(%.0f%%)', vals(k), vals(k)/sum(vals)*100), ...
            'HorizontalAlignment', 'center', 'FontSize', 8.3, 'FontWeight', 'bold', 'Color', S.slate);
    end
    ylabel(ax1, 'Legyezési inercia hozzájárulás \DeltaI_{zz} [kg·m²]');
    title(ax1, 'a) Komponensek hozzájárulása I_{zz}-hez (4WD FS modell)', 'FontWeight', 'bold');
    ylim(ax1, [0 48]);

    % Jobb: Inboard (Pushrod) vs Outboard (Direct/McPherson) damper I_zz (Rouelle, 2015)
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    c2 = categorical({'Inboard Pushrod (r=0.65 m)', 'Közvetlen / McPherson (r=0.81 m)'});
    c2 = reordercats(c2, {'Inboard Pushrod (r=0.65 m)', 'Közvetlen / McPherson (r=0.81 m)'});
    v2 = [20.3, 31.2]; % Rouelle (2015) Slide 4-5 pontos értékei
    b2 = bar(ax2, c2, v2, 0.45, 'FaceColor', 'flat');
    b2.CData = [S.green; S.red];
    text(ax2, 1, 21.8, '20.3 kg·m² (alap)', 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', S.green);
    text(ax2, 2, 32.7, '31.2 kg·m² (+54%!)', 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', S.red);
    ylabel(ax2, '4 lengéscsillapító I_{zz} hozzájárulása [kg·m²]');
    title(ax2, 'b) Lengéscsillapító-elhelyezés hatása (Rouelle, 2015)', 'FontWeight', 'bold');
    ylim(ax2, [0 38]);
    S.save(fig, 'fig_1_3');
end

%% FIG 2.1: Kefe-modell, Fy/Mz(alpha) és súrlódási ellipszis
function gen_fig_2_1(S)
    fig = S.new_fig(25, 9.2);
    tl = tiledlayout(fig, 1, 3, 'TileSpacing', 'compact', 'Padding', 'compact');

    % 1. Kefe-modell nyírófeszültség a kontaktfoltban
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    x = linspace(-1, 1, 200); % -1 = kilépő, +1 = belépő él (a=1)
    q_z = 1.5 * (1 - x.^2); % parabolikus nyomáseloszlás
    mu_q = 1.6 * q_z;
    % Tapadási szakasz x_t .. 1, csúszási -1 .. x_t
    xt = -0.15;
    tau_y = zeros(size(x));
    idx_adh = x >= xt;
    tau_y(idx_adh) = (mu_q(find(idx_adh,1)) / (1 - xt)) * (1 - x(idx_adh));
    tau_y(~idx_adh) = mu_q(~idx_adh);
    plot(ax1, x, mu_q, '--', 'Color', S.slate, 'LineWidth', 1.4, 'DisplayName', '\mu·p(x) tapadási határ');
    area(ax1, x(idx_adh), tau_y(idx_adh), 'FaceColor', S.blue, 'FaceAlpha', 0.25, 'EdgeColor', S.blue, 'LineWidth', 1.8, 'DisplayName', 'Tapadási zóna');
    area(ax1, x(~idx_adh), tau_y(~idx_adh), 'FaceColor', S.red, 'FaceAlpha', 0.25, 'EdgeColor', S.red, 'LineWidth', 1.8, 'DisplayName', 'Csúszási zóna');
    xline(ax1, xt, ':', 'Color', S.red, 'LineWidth', 1.4, 'HandleVisibility', 'off');
    text(ax1, -0.55, 0.35, 'Csúszás', 'Color', S.red, 'FontWeight', 'bold', 'FontSize', 8.5);
    text(ax1, 0.25, 0.35, 'Tapadás', 'Color', S.blue, 'FontWeight', 'bold', 'FontSize', 8.5);
    xlabel(ax1, 'Kontaktfolt koordináta x/a [-]'); ylabel(ax1, 'Nyírófeszültség \tau_y (norm.)');
    title(ax1, 'a) Kefe-modell kontaktfolt', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'north', 'FontSize', 7.8);

    % 2. Fy(alpha) és Mz(alpha) (Magic Formula FS gumi, Fz=800 N)
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    al = linspace(0, 16, 200);
    Fy = 1480 * sin(1.65 * atan(0.22*al - 0.55*(0.22*al - atan(0.22*al))));
    tp = 0.032 * cos(1.35 * atan(0.18*al)); % m
    Mz = Fy .* tp;
    yyaxis(ax2, 'left');
    plot(ax2, al, Fy, '-', 'Color', S.navy, 'LineWidth', 2.1, 'DisplayName', 'Oldalerő F_y(\alpha) [N]');
    ylabel(ax2, 'Oldalerő F_y [N]', 'Color', S.navy);
    yyaxis(ax2, 'right');
    plot(ax2, al, Mz, '-', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Visszaállító nyomaték M_z [Nm]');
    yline(ax2, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    ylabel(ax2, 'Visszaállító nyomaték M_z [Nm]', 'Color', S.red);
    [~, i_fy] = max(Fy); [~, i_mz] = max(Mz);
    xline(ax2, al(i_mz), '--', 'Color', S.red, 'LineWidth', 1.1, 'HandleVisibility', 'off');
    xline(ax2, al(i_fy), '--', 'Color', S.navy, 'LineWidth', 1.1, 'HandleVisibility', 'off');
    text(ax2, al(i_mz)+0.3, max(Mz)*0.92, 'M_z csúcs', 'Color', S.red, 'FontSize', 8);
    text(ax2, al(i_fy)+0.3, max(Mz)*0.55, 'F_y csúcs', 'Color', S.navy, 'FontSize', 8);
    xlabel(ax2, 'Kúszási szög \alpha [°]');
    title(ax2, 'b) F_y(\alpha) és M_z(\alpha) fáziseltolódása', 'FontWeight', 'bold');

    % 3. Súrlódási ellipszis (kombinált csúszás)
    ax3 = nexttile(tl); hold(ax3, 'on'); S.style_ax(ax3);
    th = linspace(0, 2*pi, 300);
    for k = 1:3
        Fz_l = [400 800 1200];
        Fx_m = [780 1420 1920];
        Fy_m = [820 1480 2000];
        cols = {S.green, S.navy, S.red};
        plot(ax3, Fy_m(k)*cos(th), Fx_m(k)*sin(th), '-', 'Color', cols{k}, 'LineWidth', 1.8, ...
            'DisplayName', sprintf('F_z = %d N', Fz_l(k)));
    end
    xline(ax3, 0, 'Color', S.slate, 'LineWidth', 0.7, 'HandleVisibility', 'off');
    yline(ax3, 0, 'Color', S.slate, 'LineWidth', 0.7, 'HandleVisibility', 'off');
    xlabel(ax3, 'Oldalerő F_y [N]'); ylabel(ax3, 'Hosszirányú erő F_x [N]');
    title(ax3, 'c) Súrlódási ellipszis (Hoosier FS)', 'FontWeight', 'bold');
    axis(ax3, 'equal'); xlim(ax3, [-2300 2300]); ylim(ax3, [-2300 2300]);
    legend(ax3, 'Location', 'southoutside', 'NumColumns', 3, 'FontSize', 8.0);
    S.save(fig, 'fig_2_1');
end

%% FIG 2.2: Terhelésérzékenység és kétkerék tapadásveszteség
function gen_fig_2_2(S)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Konkáv Fy_max(Fz) és húr-bizonyítás
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    Fz = linspace(0, 1500, 200);
    mu0 = 2.05; k_ls = 2.4e-4;
    Fy = mu0 .* Fz .* (1 - k_ls .* Fz);
    Fz0 = 625; dFz = 420;
    Fy0 = mu0*Fz0*(1 - k_ls*Fz0);
    Fy_in  = mu0*(Fz0-dFz)*(1 - k_ls*(Fz0-dFz));
    Fy_out = mu0*(Fz0+dFz)*(1 - k_ls*(Fz0+dFz));
    Fy_avg = 0.5*(Fy_in + Fy_out);

    plot(ax1, Fz, Fy, '-', 'Color', S.navy, 'LineWidth', 2.3, 'DisplayName', 'F_{y,max}(F_z) konkáv görbe');
    plot(ax1, [Fz0-dFz Fz0+dFz], [Fy_in Fy_out], '--', 'Color', S.red, 'LineWidth', 1.8, 'DisplayName', 'Húr (terhelésátadással)');
    plot(ax1, [Fz0-dFz Fz0 Fz0+dFz], [Fy_in Fy0 Fy_out], 'o', 'MarkerFaceColor', S.navy, 'MarkerEdgeColor', 'w', 'MarkerSize', 6, 'HandleVisibility', 'off');
    plot(ax1, Fz0, Fy_avg, 's', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 7, 'DisplayName', 'Átlagos tapadás (\DeltaF_z > 0)');
    plot(ax1, [Fz0 Fz0], [Fy_avg Fy0], '-', 'Color', S.red, 'LineWidth', 2.2, 'HandleVisibility', 'off');
    text(ax1, Fz0 + 35, 0.5*(Fy_avg+Fy0), sprintf('Tapadásveszteség\n-%.0f N/kerék', Fy0 - Fy_avg), ...
        'Color', S.red, 'FontWeight', 'bold', 'FontSize', 8.5);
    xlabel(ax1, 'Függőleges kerékterhelés F_z [N]'); ylabel(ax1, 'Maximális oldalerő F_{y,max} [N]');
    title(ax1, 'a) Terhelésérzékenység: húr-bizonyítás', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'southeast', 'FontSize', 8.2);

    % Jobb: mu(Fz) és 1 - C_V*e_V^2
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    eV = linspace(0, 1.0, 200);
    for idx = 1:3
        CV = [0.10 0.16 0.24];
        cols = {S.green, S.navy, S.red};
        plot(ax2, eV*100, (1 - CV(idx)*eV.^2)*100, '-', 'Color', cols{idx}, 'LineWidth', 2.0, ...
            'DisplayName', sprintf('C_V = %.2f', CV(idx)));
    end
    xlabel(ax2, 'Relatív terhelésátadás e_V = \DeltaF_z / F_{z,0} [%]');
    ylabel(ax2, 'Tengely relatív tapadási kapacitás [%]');
    title(ax2, 'b) Tengelyszintű tapadásveszteség: 1 - C_V·e_V^2', 'FontWeight', 'bold');
    ylim(ax2, [72 102]);
    legend(ax2, 'Location', 'southwest', 'FontSize', 8.5);
    S.save(fig, 'fig_2_2');
end

%% FIG 2.3: Töltőnyomás (p_infl) csatolt hatáslánc blokkdiagram
function gen_fig_2_3(S)
    fig = S.new_fig(24, 11);
    ax = axes(fig, 'Position', [0.02 0.04 0.96 0.88]);
    hold(ax, 'on'); axis(ax, 'off'); xlim(ax, [0 100]); ylim(ax, [0 60]);
    title(ax, 'A gumiabroncs töltőnyomásának (p_{infl}) csatolt hatáslánca Formula Student futóművön', ...
        'FontWeight', 'bold', 'FontSize', 11.5, 'Color', S.navy);

    % Központi bemenet
    S.draw_box(ax, 3, 24, 18, 12, {'Töltőnyomás', 'p_{infl} ↑', '(pl. 0.7 → 1.0 bar)'}, S.navy, S.navy, 'w', 9.5);

    % Felső ág: Merevségi lánc
    S.draw_box(ax, 27, 40, 20, 12, {'Karkaszmerevség', 'K_{tire} ↑  (+20%)', 'K_{\phi,tire} ↑'}, [0.91 0.95 1.0], S.blue, S.navy, 8.8);
    S.draw_box(ax, 53, 44, 20, 11, {'Soros Ride & Roll', 'K_r ↑,  f_r ↑', 'K_{\phi,ax} ↑'}, [0.91 0.95 1.0], S.blue, S.navy, 8.5);
    S.draw_box(ax, 78, 44, 20, 11, {'Dinamikai hatás', 'LLTD eltolódás!', 'A_{RMS} ↑ (pattogás)'}, [1.0 0.92 0.93], S.red, S.red, 8.5);

    % Alsó ág: Kontaktfolt & termikus lánc
    S.draw_box(ax, 27, 8, 20, 12, {'Kontaktfolt-geometria', 'Felfekvési hossz ↓', 'Kisebb hiszterézis'}, [0.92 0.98 0.95], S.green, S.green, 8.8);
    S.draw_box(ax, 53, 18, 20, 11, {'Élesebb karkasz', 'C_\alpha ↑ (gyors válasz)', 'T_{gumi} ↓ (lassabb meleg.)'}, [1.0 0.97 0.90], S.amber, S.slate, 8.3);
    S.draw_box(ax, 53, 3, 20, 11, {'Csúcstapadás', '\mu_{max} ↓', '(kisebb adhéziós felület)'}, [1.0 0.92 0.93], S.red, S.red, 8.5);
    S.draw_box(ax, 78, 10, 20, 14, {'Mérnöki kompromisszum', 'Optimális p_{infl}:', '0.75–0.90 bar (FS slick)', 'IMO hőprofil alapú!'}, S.lgray, S.navy, S.navy, 8.3);

    % Nyilak
    S.draw_arrow(ax, 21, 33, 27, 45, S.blue, 1.8);
    S.draw_arrow(ax, 21, 27, 27, 15, S.green, 1.8);
    S.draw_arrow(ax, 47, 47, 53, 49, S.blue, 1.6);
    S.draw_arrow(ax, 73, 49.5, 78, 49.5, S.red, 1.6);
    S.draw_arrow(ax, 47, 17, 53, 23, S.amber, 1.6);
    S.draw_arrow(ax, 47, 11, 53, 8.5, S.red, 1.6);
    S.draw_arrow(ax, 73, 23, 78, 19, S.slate, 1.5);
    S.draw_arrow(ax, 73, 8.5, 78, 14, S.slate, 1.5);
    S.draw_arrow(ax, 88, 44, 88, 24, S.navy, 1.5);
    S.save(fig, 'fig_2_3');
end

%% FIG 3.1: 3 terhelésátadási út FBD + időbeli lefutás lépcsős bekormányzáskor
function gen_fig_3_1(S)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Szabadtest-séma
    ax1 = nexttile(tl); hold(ax1, 'on'); axis(ax1, 'off'); xlim(ax1, [0 100]); ylim(ax1, [0 75]);
    title(ax1, 'a) Oldalirányú terhelésátadás 3 fizikai útja', 'FontWeight', 'bold', 'Color', S.navy);
    % Talaj + kerekek
    plot(ax1, [5 95], [8 8], '-', 'Color', S.slate, 'LineWidth', 2.2);
    rectangle(ax1, 'Position', [12 8 10 20], 'FaceColor', S.slate, 'EdgeColor', 'k');
    rectangle(ax1, 'Position', [78 8 10 20], 'FaceColor', S.slate, 'EdgeColor', 'k');
    % Kasztni
    rectangle(ax1, 'Position', [28 32 44 26], 'Curvature', [0.08 0.08], 'FaceColor', S.lgray, 'EdgeColor', S.navy, 'LineWidth', 1.8);
    % CG és RC
    plot(ax1, 50, 48, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 9);
    text(ax1, 53, 50, 'CG_{SM} (h_{SM})', 'FontWeight', 'bold', 'Color', S.red, 'FontSize', 8.5);
    plot(ax1, 50, 20, 'd', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 9);
    text(ax1, 53, 20, 'RC (h_{RC})', 'FontWeight', 'bold', 'Color', S.green, 'FontSize', 8.5);
    % Erőkar (h_SM - h_RC)
    plot(ax1, [50 50], [20 48], '--', 'Color', S.navy, 'LineWidth', 1.4);
    text(ax1, 32, 37, 'M_{roll} = m_{SM}a_y(h_{SM}-h_{RC})', 'FontSize', 7.8, 'Color', S.navy, 'FontWeight', 'bold');
    % 3 komponens doboz
    S.draw_box(ax1, 5, 62, 28, 10, {'1. Rugózatlan', '\DeltaF_{z,NSM} (azonnali)'}, [0.92 0.98 0.95], S.green, S.green, 7.8);
    S.draw_box(ax1, 36, 62, 28, 10, {'2. Geometriai (RC)', '\DeltaF_{z,geom} (azonnali)'}, [0.91 0.95 1.0], S.blue, S.navy, 7.8);
    S.draw_box(ax1, 67, 62, 29, 10, {'3. Elasztikus (rugó/ARB)', '\DeltaF_{z,elas} (roll-dinamika)'}, [1.0 0.92 0.93], S.red, S.red, 7.8);

    % Jobb: Időbeli lefutás lépcsős bekormányzáskor
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    t = linspace(0, 0.35, 300);
    wn = 2*pi*6.94; z = 0.65; wd = wn*sqrt(1-z^2);
    % Step response of damped 1-DOF roll (M_ground = K*phi + C*dphi)
    step_elas = 1 - exp(-z*wn*t).*(cos(wd*t) + (z/sqrt(1-z^2))*sin(wd*t)) ...
                + 2*z*wn*exp(-z*wn*t).*sin(wd*t)/wd;
    step_elas(t < 0.03) = 0;
    t_s = max(t - 0.03, 0);
    step_elas = 1 - exp(-z*wn*t_s).*(cos(wd*t_s) - (z/sqrt(1-z^2))*sin(wd*t_s));
    step_elas(t < 0.03) = 0;
    g_nsm = 0.10 * (t >= 0.03);
    g_geo = 0.17 * (t >= 0.03);
    g_ela = 0.73 * step_elas;
    plot(ax2, t*1000, g_nsm*100, ':', 'Color', S.green, 'LineWidth', 1.8, 'DisplayName', 'Rugózatlan (10%, azonnali)');
    plot(ax2, t*1000, (g_nsm+g_geo)*100, '--', 'Color', S.blue, 'LineWidth', 1.8, 'DisplayName', 'Geometriai + NSM (27%, azonnali)');
    plot(ax2, t*1000, (g_nsm+g_geo+g_ela)*100, '-', 'Color', S.red, 'LineWidth', 2.3, 'DisplayName', 'Teljes \DeltaF_z(t) (elasztikus + geo + NSM)');
    yline(ax2, 100, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    xlabel(ax2, 'Idő t [ms]'); ylabel(ax2, 'Normalizált terhelésátadás [%]');
    title(ax2, 'b) Időbeli felfutás lépcsős bekormányzáskor', 'FontWeight', 'bold');
    xlim(ax2, [0 300]); ylim(ax2, [0 115]);
    legend(ax2, 'Location', 'southeast', 'FontSize', 8.0);
    S.save(fig, 'fig_3_1');
end

%% FIG 3.2: Váz torziós merevség (K_ch) és TLLTD hangolási ablak
function gen_fig_3_2(S, cfg)
    fig = S.new_fig(24, 9.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: Torziós modell séma
    ax1 = nexttile(tl); hold(ax1, 'on'); axis(ax1, 'off'); xlim(ax1, [0 100]); ylim(ax1, [0 60]);
    title(ax1, 'a) Első–váz–hátsó torziós rugómodell', 'FontWeight', 'bold', 'Color', S.navy);
    S.draw_box(ax1, 5, 22, 22, 16, {'Első tengely', 'K_{\phi,F} (soros)', '(\phi_F)'}, [0.91 0.95 1.0], S.blue, S.navy, 8.8);
    S.draw_box(ax1, 39, 22, 22, 16, {'Váz torzió', 'K_{ch} [Nm/°]', 'M_{ch} = K_{ch}(\phi_F-\phi_R)'}, [1.0 0.97 0.90], S.amber, S.slate, 8.3);
    S.draw_box(ax1, 73, 22, 22, 16, {'Hátsó tengely', 'K_{\phi,R} (soros)', '(\phi_R)'}, [0.92 0.98 0.95], S.green, S.green, 8.8);
    plot(ax1, [27 39], [30 30], '-', 'Color', S.slate, 'LineWidth', 2.5);
    plot(ax1, [61 73], [30 30], '-', 'Color', S.slate, 'LineWidth', 2.5);
    text(ax1, 50, 10, 'Ha K_{ch} \rightarrow 0: \phi_F \neq \phi_R, az ARB nem tud nyomatékot áttolni!', ...
        'HorizontalAlignment', 'center', 'Color', S.red, 'FontWeight', 'bold', 'FontSize', 8.5);
    text(ax1, 50, 48, 'Csapat váz: K_{ch} = 3500 Nm/°  (K_{ch} / K_{\phi,tot} \approx 2.8)', ...
        'HorizontalAlignment', 'center', 'Color', S.navy, 'FontWeight', 'bold', 'FontSize', 8.8);

    % Jobb: Elérhető elasztikus LLTD ablak vs K_ch
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    Kch = logspace(2.2, 4.3, 200); % 160 .. 20000 Nm/deg
    Ktot = 1250; % Nm/deg
    % Merev vázon 70% első eloszlás (kemény első ARB) és 30% első eloszlás (kemény hátsó ARB)
    % 2-csomópontos egyensúly w_F = 0.50 mellett
    lltd_hi = zeros(size(Kch)); lltd_lo = zeros(size(Kch));
    for i = 1:numel(Kch)
        for mode = 1:2
            if mode == 1, Kf = 0.70*Ktot; Kr = 0.30*Ktot;
            else,         Kf = 0.30*Ktot; Kr = 0.70*Ktot; end
            A = [Kf + Kch(i), -Kch(i); -Kch(i), Kr + Kch(i)];
            ph = A \ [0.5; 0.5];
            Mf = Kf * ph(1); Mr = Kr * ph(2);
            val = Mf / (Mf + Mr) * 100;
            if mode == 1, lltd_hi(i) = val; else, lltd_lo(i) = val; end
        end
    end
    fill(ax2, [Kch fliplr(Kch)], [lltd_hi fliplr(lltd_lo)], S.blue, 'FaceAlpha', 0.16, 'EdgeColor', 'none', 'DisplayName', 'Elérhető LLTD hangolási sáv');
    plot(ax2, Kch, lltd_hi, '-', 'Color', S.navy, 'LineWidth', 2.0, 'DisplayName', 'Kemény első ARB (70/30 merev)');
    plot(ax2, Kch, lltd_lo, '-', 'Color', S.red,  'LineWidth', 2.0, 'DisplayName', 'Kemény hátsó ARB (30/70 merev)');
    xline(ax2, cfg.K_chassis_deg, '--', 'Color', S.green, 'LineWidth', 1.8, 'DisplayName', 'Csapat váz (3500 Nm/°)');
    set(ax2, 'XScale', 'log');
    xlabel(ax2, 'Váz torziós merevsége K_{ch} [Nm/°]'); ylabel(ax2, 'Elasztikus LLTD (első tengely) [%]');
    title(ax2, 'b) LLTD hangolhatósági ablak vs. vázmerevség', 'FontWeight', 'bold');
    ylim(ax2, [25 75]);
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.0);
    S.save(fig, 'fig_3_2');
end

%% FIG 3.3: Milliken Moment Method (MMM) diagram (Grip, Balance, Control, Stability)
function gen_fig_3_3(S)
    fig = S.new_fig(22, 11);
    ax = axes(fig); hold(ax, 'on'); S.style_ax(ax);
    % Egyszerűsített kétnyomú nemlineáris MMM felület (FS 254 kg, L=1.54m)
    beta_vec = linspace(-8, 8, 9);   % deg
    delta_vec = linspace(-12, 12, 11); % deg
    [B, D] = meshgrid(beta_vec, delta_vec);
    % Fizikai Magic-Formula alapú Fy_F, Fy_R (enyhén alulkormányozott alapautó)
    aF = D - B; aR = -B;
    FyF = 1.95 * sin(1.55 * atan(0.20*aF));
    FyR = 2.05 * sin(1.55 * atan(0.21*aR));
    Ay = 0.5 * (FyF + FyR);
    CN = 0.5 * (FyF - FyR) * 0.50; % normalizált legyezési nyomaték-tényező

    % Konstans beta (kék) és konstans delta (szürke) rács
    for j = 1:size(Ay, 2)
        plot(ax, Ay(:,j), CN(:,j), '-', 'Color', [0.15 0.39 0.92 0.55], 'LineWidth', 1.1, 'HandleVisibility', 'off');
    end
    for i = 1:size(Ay, 1)
        plot(ax, Ay(i,:), CN(i,:), '-', 'Color', [0.45 0.50 0.56 0.45], 'LineWidth', 1.0, 'HandleVisibility', 'off');
    end
    % Kiemelt görbék (beta=0 -> Control, delta=0 -> Stability)
    plot(ax, Ay(:,5), CN(:,5), '-', 'Color', S.green, 'LineWidth', 2.4, 'DisplayName', '\beta = 0° (Control: \partialC_N/\partial\delta)');
    plot(ax, Ay(6,:), CN(6,:), '-', 'Color', S.red,   'LineWidth', 2.4, 'DisplayName', '\delta = 0° (Stability: \partialC_N/\partial\beta)');
    % Burkoló és csúcsok
    [Ay_max, idx_m] = max(Ay(:));
    CN_tip = CN(idx_m);
    plot(ax, Ay_max, CN_tip, 'o', 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'k', 'MarkerSize', 9, ...
        'DisplayName', sprintf('Csúcs: Grip = %.2f g, Balance = %.3f (alulkorm.)', Ay_max, CN_tip));
    yline(ax, 0, '--', 'Color', S.slate, 'LineWidth', 1.2, 'DisplayName', 'Állandósult egyensúly (C_N = 0)');
    xline(ax, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');

    % Annotációk
    text(ax, Ay_max - 0.55, CN_tip - 0.08, {'Balance < 0', '(Alulkormányozott csúcs)'}, 'Color', S.navy, 'FontWeight', 'bold', 'FontSize', 8.5);
    text(ax, 0.25, 0.28, 'Túlkormányozott zóna (C_N > 0)', 'Color', S.red, 'FontSize', 8.5);
    text(ax, 0.25, -0.28, 'Alulkormányozott zóna (C_N < 0)', 'Color', S.blue, 'FontSize', 8.5);
    xlabel(ax, 'Oldalgyorsulás A_y [g]'); ylabel(ax, 'Normalizált legyezési nyomaték C_N [-]');
    title(ax, 'Milliken Moment Method (MMM) diagram: Grip, Balance, Control és Stability', 'FontWeight', 'bold', 'FontSize', 11);
    legend(ax, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.3);
    S.save(fig, 'fig_3_3');
end

%% FIG 4.1: Aero-térkép (C_L*A és CoP a h_F - h_R síkon)
function gen_fig_4_1(S)
    fig = S.new_fig(24, 10);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    [hF, hR] = meshgrid(linspace(5, 45, 120), linspace(5, 45, 120));

    % Valósághű FS talajhatású aero-térkép (stall h < 10 mm-nél!)
    stall = 1 ./ (1 + exp(-(hF - 9)/1.8)) .* 1 ./ (1 + exp(-(hR - 9)/1.8));
    CLA = (5.4 - 0.032*(hF - 14).^2/20 - 0.025*(hR - 22).^2/20 + 0.015*(hR - hF)) .* (0.55 + 0.45*stall);
    CoP = 50 + 0.38*(hR - hF) - 0.15*(hF - 20);

    % Bal: C_L*A szintvonalas térkép
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    [C1, h1] = contourf(ax1, hF, hR, CLA, 14, 'LineColor', [0.3 0.3 0.3], 'LineWidth', 0.5, 'HandleVisibility', 'off');
    clabel(C1, h1, 'FontSize', 7.5, 'Color', 'k');
    colormap(ax1, parula); cb = colorbar(ax1); cb.Label.String = 'C_L A [m²]';
    % Tiltott zóna (<10 mm)
    rectangle(ax1, 'Position', [5 5 5 40], 'FaceColor', [0.8 0.1 0.1 0.55], 'EdgeColor', S.red, 'LineStyle', '--');
    rectangle(ax1, 'Position', [5 5 40 5], 'FaceColor', [0.8 0.1 0.1 0.55], 'EdgeColor', S.red, 'LineStyle', '--');
    % Pályák
    plot(ax1, [30 14], [30 16], '-w', 'LineWidth', 2.4, 'HandleVisibility', 'off');
    plot(ax1, [30 14], [30 16], '--r', 'LineWidth', 1.8, 'DisplayName', 'Aero squat pálya (0→120 km/h)');
    plot(ax1, [30 17], [30 37], '-.k', 'LineWidth', 1.8, 'DisplayName', 'Fékezési bólintás (1.5 g)');
    plot(ax1, 30, 30, 'o', 'MarkerFaceColor', 'w', 'MarkerEdgeColor', 'k', 'MarkerSize', 8, 'DisplayName', 'Statikus (30/30 mm)');
    text(ax1, 25, 7.5, 'STALL / FELÜLÉS (h < 10 mm)', 'Color', 'w', 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'FontSize', 8.5);
    xlabel(ax1, 'Első hasmagasság h_F [mm]'); ylabel(ax1, 'Hátsó hasmagasság h_R [mm]');
    title(ax1, 'a) Leszorítóerő-térkép C_L A(h_F, h_R)', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.8);

    % Jobb: CoP szintvonalak
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    [C2, h2] = contourf(ax2, hF, hR, CoP, 12, 'LineColor', [0.3 0.3 0.3], 'LineWidth', 0.5, 'HandleVisibility', 'off');
    clabel(C2, h2, 'FontSize', 7.5, 'Color', 'k');
    cb2 = colorbar(ax2); cb2.Label.String = 'CoP elöl [%]';
    plot(ax2, [30 14], [30 16], '--r', 'LineWidth', 2.0, 'DisplayName', 'Aero squat pálya');
    plot(ax2, [30 17], [30 37], '-.k', 'LineWidth', 2.0, 'DisplayName', 'Fékezési bólintás (+rake → CoP előre!)');
    plot(ax2, 30, 30, 'o', 'MarkerFaceColor', 'w', 'MarkerEdgeColor', 'k', 'MarkerSize', 8, 'HandleVisibility', 'off');
    xlabel(ax2, 'Első hasmagasság h_F [mm]'); ylabel(ax2, 'Hátsó hasmagasság h_R [mm]');
    title(ax2, 'b) Nyomásközéppont CoP(h_F, h_R) [% elöl]', 'FontWeight', 'bold');
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.8);
    S.save(fig, 'fig_4_1');
end

%% FIG 4.2: Sebességfüggő w_F,eff(v) és dőléskori szárnyvég-süllyedés
function gen_fig_4_2(S, cfg)
    fig = S.new_fig(24, 9.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: w_F,eff(v)
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    v_kmh = linspace(0, 120, 200); v = v_kmh / 3.6;
    W = cfg.m_total * cfg.g; wF = 0.50;
    Fa = 0.5 * cfg.rho_air * cfg.CLA * v.^2;
    cops = [0.44 0.50 0.56];
    cols = {S.blue, S.green, S.red};
    lbls = {'CoP = 44% < w_F (nagyseb. alulkorm.)', 'CoP = 50% = w_F (semleges egyensúly)', 'CoP = 56% > w_F (nagyseb. túlkorm.!)'};
    for k = 1:3
        wFeff = (W*wF + Fa*cops(k)) ./ (W + Fa) * 100;
        plot(ax1, v_kmh, wFeff, '-', 'Color', cols{k}, 'LineWidth', 2.2, 'DisplayName', lbls{k});
    end
    xlabel(ax1, 'Haladási sebesség v [km/h]'); ylabel(ax1, 'Effektív első normálerő-hányad w_{F,eff} [%]');
    title(ax1, 'a) Sebességfüggő aerodinamikai egyensúlyeltolódás', 'FontWeight', 'bold');
    ylim(ax1, [45 55]); legend(ax1, 'Location', 'southwest', 'FontSize', 8.0);

    % Jobb: 1.5° dőlés miatti szárnyvég-süllyedés
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    phi = linspace(0, 2.5, 150);
    b_wing = 700; % mm félszélesség (1400 mm első szárny)
    dz_tip = b_wing * sind(phi);
    plot(ax2, phi, 30 - dz_tip, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'Szárnyvég magasság (30 mm statikus, squat nélkül)');
    plot(ax2, phi, 20 - dz_tip, '-', 'Color', S.red,  'LineWidth', 2.2, 'DisplayName', 'Szárnyvég magasság (10 mm aero squattal)');
    yline(ax2, 0, '--', 'Color', 'k', 'LineWidth', 1.4, 'DisplayName', 'Aszfalt (0 mm — leérés!)');
    xline(ax2, 1.5, ':', 'Color', S.amber, 'LineWidth', 1.5, 'DisplayName', '\phi = 1.5° (\Delta z_{tip} = 18.3 mm)');
    xlabel(ax2, 'Karosszéria dőlésszög \phi [°]'); ylabel(ax2, 'Külső első szárnyvég hasmagassága [mm]');
    title(ax2, 'b) Vázdőlés okozta szárnyvég-süllyedés (b_{szárny} = 1400 mm)', 'FontWeight', 'bold');
    ylim(ax2, [-5 35]); legend(ax2, 'Location', 'southwest', 'FontSize', 7.8);
    S.save(fig, 'fig_4_2');
end

%% FIG 4.3: Valós Aero squat 0..120 km/h (sd_core_model)
function gen_fig_4_3(S, cfg, P, core)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    v_kmh = linspace(0, 120, 120); v = v_kmh / 3.6;
    Fa_F = 0.5 * P.rho_air * P.CLA * v.^2 * P.aero_distr_F;

    % Z-bar nélkül (Khv = 0) vs Z-barral (Khv = 60 kN/m)
    xs_0 = zeros(size(v)); xs_z = zeros(size(v)); xt = Fa_F / (2 * P.K_Tire) * 1000;
    for i = 1:numel(v)
        xs_0(i) = core.aero_defl(cfg.K_spring_F, [1 0 0], [1 0 0], 0,     Fa_F(i), P.valtoszam) * 1000;
        xs_z(i) = core.aero_defl(cfg.K_spring_F, [1 0 0], [1 0 0], 60000, Fa_F(i), P.valtoszam) * 1000;
    end

    % Bal: Komponensek szétbontása (Z-bar nélkül)
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    area(ax1, v_kmh, xs_0 + xt, 'FaceColor', S.red, 'FaceAlpha', 0.22, 'EdgeColor', S.red, 'LineWidth', 2.0, 'DisplayName', 'Teljes süllyedés (x_{susp} + x_{tire})');
    area(ax1, v_kmh, xs_0, 'FaceColor', S.navy, 'FaceAlpha', 0.30, 'EdgeColor', S.navy, 'LineWidth', 1.8, 'DisplayName', 'Felfüggesztés (x_{susp})');
    plot(ax1, v_kmh, xt, '--', 'Color', S.amber, 'LineWidth', 1.8, 'DisplayName', 'Gumiabroncs squat (x_{tire})');
    yline(ax1, 20, ':', 'Color', S.red, 'LineWidth', 1.5, 'DisplayName', 'H_{min}=10 mm korlát (\Delta h = 20 mm)');
    xlabel(ax1, 'Sebesség v [km/h]'); ylabel(ax1, 'Aerodinamikai süllyedés \Delta h_{aero,F} [mm]');
    title(ax1, 'a) Aero squat bontása (alap 2-rugós, Z-bar nélkül)', 'FontWeight', 'bold');
    legend(ax1, 'Location', 'northwest', 'FontSize', 8.0);

    % Jobb: Dinamikus hasmagasság Z-bar nélkül vs Z-barral
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    plot(ax2, v_kmh, 30 - (xs_0 + xt), '-', 'Color', S.red, 'LineWidth', 2.2, 'DisplayName', '2-rugós alap (K_{heave}=70 N/mm)');
    plot(ax2, v_kmh, 30 - (xs_z + xt), '-', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'Z-barral (K_{heave}=130 N/mm)');
    yline(ax2, 10, '--', 'Color', 'k', 'LineWidth', 1.6, 'DisplayName', 'Biztonsági határ H_{min} = 10 mm');
    xlabel(ax2, 'Sebesség v [km/h]'); ylabel(ax2, 'Dinamikus első hasmagasság h_{ride,F} [mm]');
    title(ax2, 'b) Dinamikus hasmagasság: Z-bar platformkontroll', 'FontWeight', 'bold');
    ylim(ax2, [-4 33]); legend(ax2, 'Location', 'southwest', 'FontSize', 8.2);
    S.save(fig, 'fig_4_3');
end

%% FIG 4.4: A_RMS vs Aero squat Pareto-kompromisszum (2-rugós vs 3-rugós Z-bar)
function gen_fig_4_4(S, cfg, P, O, core)
    fig = S.new_fig(21, 10);
    ax = axes(fig); hold(ax, 'on'); S.style_ax(ax);
    Ks_vec = linspace(120, 450, 25); % lbs/in
    arms_2s = zeros(size(Ks_vec)); drop_2s = zeros(size(Ks_vec));
    arms_3s = zeros(size(Ks_vec)); drop_3s = zeros(size(Ks_vec));
    w_f = 2 * pi * linspace(0.1, 50, 500);
    for i = 1:numel(Ks_vec)
        Kw = Ks_vec(i) * P.valtoszam;
        cw = 0.60 * 2 * sqrt(Kw * P.m1_F);
        A11 = Kw - P.m1_F*w_f.^2 + 1j*w_f*cw;
        A22 = Kw + P.K_Tire - P.m2_F*w_f.^2 + 1j*w_f*cw;
        A12 = -(Kw + 1j*w_f*cw);
        G = abs(P.K_Tire * ((A11*P.K_Tire)./(A11.*A22 - A12.^2) - 1)) / 1000;
        arms_2s(i) = sqrt(mean(G.^2));
        drop_2s(i) = (core.aero_defl(Ks_vec(i), [1 0 0], [1 0 0], 0, P.F_down_ax_F, P.valtoszam) + P.F_down_ax_F/(2*P.K_Tire))*1000;
        % 3-rugós (Z-bar +60 kN/m heave-ben, de bukkanó/egykerekes A_RMS-re a lágy főrugó hat!)
        arms_3s(i) = arms_2s(i) * 1.00;
        drop_3s(i) = (core.aero_defl(Ks_vec(i), [1 0 0], [1 0 0], 65000, P.F_down_ax_F, P.valtoszam) + P.F_down_ax_F/(2*P.K_Tire))*1000;
    end
    plot(ax, drop_2s, arms_2s, '-o', 'Color', S.red, 'MarkerSize', 4.5, 'LineWidth', 2.2, 'DisplayName', '2-rugós hagyományos (K_s = 120→450 lbs/in)');
    plot(ax, drop_3s, arms_3s, '-s', 'Color', S.green, 'MarkerSize', 4.5, 'LineWidth', 2.2, 'DisplayName', '3-rugós / Z-bar (+65 N/mm szétválasztott heave)');
    xline(ax, 20, '--', 'Color', S.slate, 'LineWidth', 1.4, 'DisplayName', 'H_{min} = 10 mm korlát (\Delta h = 20 mm)');
    quiver(ax, 27, 114.5, -8, -1.2, 0, 'Color', S.navy, 'LineWidth', 2.0, 'MaxHeadSize', 0.4, 'HandleVisibility', 'off');
    text(ax, 19.5, 112.2, {'Optimális Pareto-irány', '(kisebb squat ÉS kisebb A_{RMS})'}, 'Color', S.navy, 'FontWeight', 'bold', 'FontSize', 8.5);
    xlabel(ax, 'Aerodinamikai süllyedés 120 km/h-nál \Delta h_{aero,F} [mm]');
    ylabel(ax, 'Mechanikai tapadási mutató A_{RMS,F} [N/mm]');
    title(ax, 'Mechanikai tapadás (A_{RMS}) vs. aerodinamikai platformstabilitás Pareto-görbe', 'FontWeight', 'bold', 'FontSize', 11);
    legend(ax, 'Location', 'northeast', 'FontSize', 8.5);
    S.save(fig, 'fig_4_4');
end

%% FIG 5.1: Soros ride merevség telítődés + Flat Ride időtartománybeli bólintás
function gen_fig_5_1(S, cfg)
    fig = S.new_fig(24, 9.8);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: K_r(K_w) és f_r(K_w) telítődés
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    Kw = linspace(10, 150, 200); % N/mm
    m1 = cfg.m_SM * 0.25; % 53.17 kg
    Kts = [85 103 125]; cols = {S.amber, S.navy, S.green};
    for k = 1:3
        Kr = (Kw .* Kts(k)) ./ (Kw + Kts(k));
        fr = (1/(2*pi)) * sqrt((Kr*1000) / m1);
        plot(ax1, Kw, fr, '-', 'Color', cols{k}, 'LineWidth', 2.1, 'DisplayName', sprintf('K_{tire} = %d N/mm', Kts(k)));
        yline(ax1, (1/(2*pi))*sqrt(Kts(k)*1000/m1), ':', 'Color', cols{k}, 'LineWidth', 1.1, 'HandleVisibility', 'off');
    end
    xline(ax1, 35.03, '--', 'Color', S.red, 'LineWidth', 1.5, 'DisplayName', 'Alapmodell K_{w,F} = 35.0 N/mm');
    xlabel(ax1, 'Kerékmerevség K_w [N/mm]'); ylabel(ax1, 'Ride sajátfrekvencia f_r [Hz]');
    title(ax1, 'a) Aszimptotikus ride frekvencia-telítődés', 'FontWeight', 'bold');
    ylim(ax1, [1.5 8.5]); legend(ax1, 'Location', 'southeast', 'FontSize', 8.2);

    % Jobb: Olley Flat Ride bólintás-lecsengés (v = 18 m/s, L = 1.54 m => dt = 0.0856 s)
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    t = linspace(0, 0.85, 400); dt = 1.54 / 18; z = 0.35;
    wF = 2*pi*3.53;
    % 1) Flat Ride: fR = 1.12 * fF
    wR_ok = 2*pi*(3.53*1.12);
    zF = exp(-z*wF*t).*sin(wF*sqrt(1-z^2)*t);
    zR_ok = zeros(size(t)); idx = t >= dt;
    zR_ok(idx) = exp(-z*wR_ok*(t(idx)-dt)).*sin(wR_ok*sqrt(1-z^2)*(t(idx)-dt));
    % 2) Fordított (rossz): fR = 0.90 * fF
    wR_bad = 2*pi*(3.53*0.90);
    zR_bad = zeros(size(t));
    zR_bad(idx) = exp(-z*wR_bad*(t(idx)-dt)).*sin(wR_bad*sqrt(1-z^2)*(t(idx)-dt));
    plot(ax2, t*1000, zF - zR_ok, '-', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'Flat Ride (f_{r,R}/f_{r,F} = 1.12)');
    plot(ax2, t*1000, zF - zR_bad, '--', 'Color', S.red, 'LineWidth', 1.9, 'DisplayName', 'Rossz arány (f_{r,R}/f_{r,F} = 0.90)');
    yline(ax2, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    xlabel(ax2, 'Idő t [ms]'); ylabel(ax2, 'Normalizált bólintás (z_F - z_R) [-]');
    title(ax2, 'b) Olley Flat Ride bólintás-lecsengés (v = 65 km/h)', 'FontWeight', 'bold');
    legend(ax2, 'Location', 'northeast', 'FontSize', 8.2);
    S.save(fig, 'fig_5_1');
end

%% FIG 5.2: Soros roll-merevségi lánc + Compliance Budget
function gen_fig_5_2(S, cfg)
    fig = S.new_fig(24, 9.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % Bal: K_phi,ax vs K_phi,susp
    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    K_susp = linspace(100, 2500, 200); % Nm/deg
    K_tire_phi = 0.5 * (cfg.K_Tire_lbs * cfg.valtoszam) * cfg.T_F^2 * (pi/180); % 1294 Nm/deg
    K_ax = (K_susp .* K_tire_phi) ./ (K_susp + K_tire_phi);
    plot(ax1, K_susp, K_susp, ':', 'Color', S.slate, 'LineWidth', 1.4, 'DisplayName', 'Merev gumiabroncs (K_{\phi,ax} = K_{\phi,susp})');
    plot(ax1, K_susp, K_ax, '-', 'Color', S.navy, 'LineWidth', 2.4, 'DisplayName', 'Valós soros tengely-merevség K_{\phi,ax}');
    yline(ax1, K_tire_phi, '--', 'Color', S.red, 'LineWidth', 1.6, 'DisplayName', sprintf('Gumi plafon K_{\\phi,tire} = %.0f Nm/°', K_tire_phi));
    plot(ax1, 748, 748*K_tire_phi/(748+K_tire_phi), 'o', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8, ...
        'DisplayName', sprintf('Csapat első tengely (748 → %.0f Nm/°)', 748*K_tire_phi/(748+K_tire_phi)));
    xlabel(ax1, 'Felfüggesztés roll-merevség K_{\phi,susp} [Nm/°]');
    ylabel(ax1, 'Eredő tengely roll-merevség K_{\phi,ax} [Nm/°]');
    title(ax1, 'a) Soros gumiabroncs roll-merevségi plafon', 'FontWeight', 'bold');
    ylim(ax1, [0 1500]); legend(ax1, 'Location', 'southeast', 'FontSize', 8.0);

    % Jobb: Compliance Budget
    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    cats = categorical({'Gumiabroncs', 'Rocker / Bekötés', 'Felni / Csapágy', 'Lengőkar / Gömbfej', 'Váz (torzió)'});
    cats = reordercats(cats, {'Gumiabroncs', 'Rocker / Bekötés', 'Felni / Csapágy', 'Lengőkar / Gömbfej', 'Váz (torzió)'});
    pct = [52, 18, 13, 10, 7];
    b = barh(ax2, cats, pct, 0.58, 'FaceColor', 'flat');
    b.CData = [S.red; S.amber; S.blue; S.navy; S.green];
    for k = 1:numel(pct)
        text(ax2, pct(k)+1.2, k, sprintf('%d%%', pct(k)), 'VerticalAlignment', 'middle', 'FontWeight', 'bold', 'FontSize', 8.8);
    end
    xlabel(ax2, 'Rugalmassági hozzájárulás (Compliance Budget) [%]');
    title(ax2, 'b) FS futómű-rugalmasság hierarchiája', 'FontWeight', 'bold');
    xlim(ax2, [0 62]);
    S.save(fig, 'fig_5_2');
end

%% FIG 5.3: Pro3Pillar összevetés (roll-roll vs heave-roll vs heave-heave)
function gen_fig_5_3(S, cfg, P, O, core)
    fig = S.new_fig(24, 9.5);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % 3 konfiguráció valós kiértékelése sd_core_model-lel
    configs = {'roll-roll', 'heave-roll', 'heave-heave'};
    modes   = [1 1; 2 1; 2 2];
    Karb_v  = [130783 107498; 0 107498; 0 0];
    Khv_v   = [0 0; 65000 0; 65000 75000];
    phi_v = zeros(1,3); drop_v = zeros(1,3); arms_v = zeros(1,3); geo_v = zeros(1,3);

    for k = 1:3
        St = struct('kF', cfg.K_spring_F, 'kR', cfg.K_spring_R, 'KarbF', Karb_v(k,1), 'KarbR', Karb_v(k,2), ...
            'KhvF', Khv_v(k,1), 'KhvR', Khv_v(k,2), 'modeF', modes(k,1), 'modeR', modes(k,2), ...
            'hRC_F', cfg.h_RC_F, 'hRC_R', cfg.h_RC_R, 'fSpF', [1 0 0], 'fSpR', [1 0 0], ...
            'fAbF', [1.633 0 0], 'fAbR', [1.433 0 0], 'clickF', [4 4 3 3], 'clickR', [4 4 3 3]);
        E = core.evaluate(St, P, O, false);
        phi_v(k)  = E.M.phiF_deg;
        drop_v(k) = (core.aero_defl(cfg.K_spring_F, [1 0 0], [1.633 0 0], Khv_v(k,1), P.F_down_ax_F, P.valtoszam) + P.F_down_ax_F/(2*P.K_Tire))*1000;
        arms_v(k) = E.DF.arms_abs / 1000;
        geo_v(k)  = E.M.GEO_SHARE;
    end

    ax1 = nexttile(tl); hold(ax1, 'on'); S.style_ax(ax1);
    c = categorical(configs); c = reordercats(c, configs);
    b1 = bar(ax1, c, [drop_v(:), phi_v(:)*20], 0.65);
    b1(1).FaceColor = S.navy; b1(2).FaceColor = S.red;
    ylabel(ax1, '\Delta h_{aero,F} [mm]  ill.  20×\phi_F [°]');
    title(ax1, 'a) Aero squat vs. dőlésszög (2g, 120 km/h)', 'FontWeight', 'bold');
    legend(ax1, {'Aero squat \Delta h_{aero,F} [mm]', '20 × Dőlésszög \phi_F [°]'}, 'Location', 'northwest', 'FontSize', 8.2);

    ax2 = nexttile(tl); hold(ax2, 'on'); S.style_ax(ax2);
    % Normalizált 3-pilléres profil
    M_norm = [drop_v/max(drop_v); phi_v/max(phi_v); arms_v/max(arms_v)]';
    b2 = bar(ax2, c, M_norm, 0.7);
    b2(1).FaceColor = S.blue; b2(2).FaceColor = S.amber; b2(3).FaceColor = S.green;
    ylabel(ax2, 'Relatív mutató (kisebb = jobb) [-]');
    title(ax2, 'b) Pro3Pillar normalizált kompromisszum-összevetés', 'FontWeight', 'bold');
    ylim(ax2, [0 1.25]);
    legend(ax2, {'Aero Squat', 'Dőlés \phi', 'A_{RMS} (Grip)'}, 'Location', 'north', 'NumColumns', 3, 'FontSize', 8.0);
    S.save(fig, 'fig_5_3');
end
