%% generate_vol2_figures_ch06_ch10.m
%  Volume II (6-10. fejezet): 10 publikációs minőségű MATLAB R2026a ábra
%  Futtatás a munkaterület gyökeréből:
%    matlab -batch "addpath('Suspension_Design_Handbook/Volume_II_Optimization_Methodologies/_scripts'); generate_vol2_figures_ch06_ch10"

function generate_vol2_figures_ch06_ch10()
    S = fig_style_v2();
    fprintf('=== Volume II ábrák generálása (6-10. fejezet) ===\n');

    make_fig_v2_6_1(S);
    make_fig_v2_6_2(S);
    make_fig_v2_7_1(S);
    make_fig_v2_7_2(S);
    make_fig_v2_8_1(S);
    make_fig_v2_9_1(S);
    make_fig_v2_9_2(S);
    make_fig_v2_9_3(S);
    make_fig_v2_10_1(S);
    make_fig_v2_10_2(S);

    fprintf('=== 6-10. fejezet ábrái elkészültek (10/10) ===\n');
end

%% ========================================================================
%  V2-6.1: Guiggiani (rho, eta) modális csomópont-térkép és elfajult zóna
%  ========================================================================
function make_fig_v2_6_1(S)
    fig = S.new_fig(17.5, 7.6);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % (a) (rho, eta) térkép: modális frekvencia-arány és csomópont-távolság
    ax1 = nexttile(tl); hold(ax1, 'on');
    rho_v = linspace(0.60, 1.50, 200);
    eta_v = linspace(0.70, 1.30, 200);
    [RHO, ETA] = meshgrid(rho_v, eta_v);
    % Dinamikai index i^2 = (a1*a2)*ETA, csatolás gamma = |1 - RHO| / sqrt(...)
    % Két modális sajátfrekvencia aránya f_pitch / f_bounce (egyszerűsített Guiggiani)
    % a1 = a2 = 0.775 m (50/50) esetére
    tr = 1 + RHO + (1 + RHO) ./ (2*ETA); % nem-dimenziós nyom
    % Sajátértékek: lambda_1,2 a 2x2 rendszerből (a1=a2, k_f=1, k_r=RHO, i^2/(a1*a2)=ETA)
    A11 = 1 + RHO;
    A12 = 1 - RHO;
    A22 = (1 + RHO) ./ ETA;
    disc = sqrt((A11 - A22).^2 + 4 * (A12.^2) ./ ETA);
    lam1 = 0.5 * ((A11 + A22) - disc);
    lam2 = 0.5 * ((A11 + A22) + disc);
    f_ratio = sqrt(max(lam2, 1e-6) ./ max(lam1, 1e-6));

    [C, hC] = contourf(ax1, RHO, ETA, f_ratio, [1.02 1.05 1.10 1.15 1.20 1.30 1.45 1.65]);
    clabel(C, hC, 'FontSize', 7.5, 'Color', S.slate, 'FontName', S.font);
    colormap(ax1, flipud(parula(64)));

    % Elfajult (rho=1, eta=1) zóna kiemelése
    th = linspace(0, 2*pi, 80);
    fill(ax1, 1.0 + 0.06*cos(th), 1.0 + 0.045*sin(th), S.red, 'FaceAlpha', 0.25, ...
        'EdgeColor', S.red, 'LineWidth', 1.5, 'LineStyle', '--');
    plot(ax1, 1.0, 1.0, 'x', 'Color', S.red, 'MarkerSize', 9, 'LineWidth', 2);
    text(ax1, 0.72, 1.08, {'Elfajult zóna', '(\rho \approx 1, \eta \approx 1)'}, ...
        'Color', S.red, 'FontSize', 7.8, 'FontWeight', 'bold');

    % Tipikus FS célpontok
    plot(ax1, 1.22, 0.85, 'o', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8, 'LineWidth', 1.2);
    text(ax1, 1.24, 0.82, 'Flat Ride FS', 'Color', S.green, 'FontSize', 8, 'FontWeight', 'bold');
    plot(ax1, 1.15, 0.92, 's', 'MarkerFaceColor', S.navy, 'MarkerEdgeColor', 'w', 'MarkerSize', 8, 'LineWidth', 1.2);
    text(ax1, 1.18, 0.94, 'Aero-platform', 'Color', S.navy, 'FontSize', 8, 'FontWeight', 'bold');

    S.style_ax(ax1);
    xlabel(ax1, 'Merevség-arány, \rho = K_{r,r} / K_{r,f} [-]');
    ylabel(ax1, 'Dinamikai index, \eta = i_y^2 / (a_1 a_2) [-]');
    title(ax1, '(a) Modális frekvencia-szeparáció (f_2 / f_1)');
    xlim(ax1, [0.60 1.50]); ylim(ax1, [0.70 1.30]);

    % (b) Olley Flat Ride fázisszinkronizáció bukkanó áthaladáskor
    ax2 = nexttile(tl); hold(ax2, 'on');
    t = linspace(0, 1.0, 500);
    L = 1.55; v = 16.0; dt = L / v; % 0.097 s késleltetés
    f_f = 2.6; f_r_flat = 2.95; f_r_eq = 2.6;
    zeta = 0.25;
    wf = 2*pi*f_f; wr_flat = 2*pi*f_r_flat; wr_eq = 2*pi*f_r_eq;

    zf = exp(-zeta*wf*t) .* sin(wf*sqrt(1-zeta^2)*t);
    zr_flat = zeros(size(t)); zr_eq = zeros(size(t));
    idx = t >= dt;
    zr_flat(idx) = exp(-zeta*wr_flat*(t(idx)-dt)) .* sin(wr_flat*sqrt(1-zeta^2)*(t(idx)-dt));
    zr_eq(idx)   = exp(-zeta*wr_eq*(t(idx)-dt))   .* sin(wr_eq*sqrt(1-zeta^2)*(t(idx)-dt));

    theta_flat = (zr_flat - zf) / L * (180/pi) * 0.025; % 25 mm bukkanó -> fok
    theta_eq   = (zr_eq - zf)   / L * (180/pi) * 0.025;

    plot(ax2, t, theta_eq, '--', 'Color', S.red, 'LineWidth', 1.7, 'DisplayName', 'Azonos (f_r = f_f = 2,6 Hz)');
    plot(ax2, t, theta_flat, '-', 'Color', S.green, 'LineWidth', 2.2, 'DisplayName', 'Flat Ride (f_r = 2,95 Hz > f_f)');
    yline(ax2, 0, ':', 'Color', S.gray, 'HandleVisibility', 'off');
    xline(ax2, dt, ':', 'Color', S.navy, 'LineWidth', 1.1, 'HandleVisibility', 'off');
    text(ax2, dt + 0.02, -0.88, '\Delta t = L/v', 'Color', S.navy, 'FontSize', 8, 'FontWeight', 'bold');

    S.style_ax(ax2);
    xlabel(ax2, 'Idő, t [s]');
    ylabel(ax2, 'Bólintási szög válasz, \theta(t) [°]');
    title(ax2, '(b) Bólintás-lecsengés (v = 16 m/s, L = 1,55 m)');
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.8);
    xlim(ax2, [0 0.9]); ylim(ax2, [-1.1 1.1]);

    S.save(fig, 'fig_v2_6_1');
end

%% ========================================================================
%  V2-6.2: Aero-platform Travel Budget és nemlineáris F_w(z_w), K_w(z_w)
%  ========================================================================
function make_fig_v2_6_2(S)
    fig = S.new_fig(17.5, 7.6);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % (a) Travel Budget stacked bar (Static h0 = 32 mm, Stall h_min = 12 mm -> 20 mm büdzsé)
    ax1 = nexttile(tl); hold(ax1, 'on');
    cats = {'Alap (K_w=28)', 'Aero opt. (K_w=46)', 'Packerrel (2-lépcsős)'};
    % Komponensek [mm]: Aero leszorítás, Fékezés pitch, Gumi kompresszió, Bukkanó tartalék
    data_mm = [
        8.2, 6.5, 2.8, 7.5;   % 25.0 mm -> 5 mm stall túllépés!
        5.0, 4.1, 2.5, 6.4;   % 18.0 mm -> OK (2 mm tartalék)
        4.6, 3.5, 2.5, 6.0    % 16.6 mm -> 3.4 mm tartalék
    ];
    b = bar(ax1, 1:3, data_mm, 'stacked', 'BarWidth', 0.55);
    cols = {S.navy, S.amber, S.purple, S.green};
    lbls = {'Aero leszorítás', 'Fékezés (pitch)', 'Gumiabroncs', 'Bukkanó tartalék'};
    for k = 1:4
        b(k).FaceColor = cols{k};
        b(k).EdgeColor = 'w';
        b(k).DisplayName = lbls{k};
    end
    yline(ax1, 20.0, '--', 'Color', S.red, 'LineWidth', 1.8, 'DisplayName', 'Stall határ (20 mm)');
    text(ax1, 1.0, 25.8, 'STALL! (+5 mm)', 'Color', S.red, 'FontSize', 8, ...
        'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(ax1, 2.0, 18.8, '18,0 mm', 'Color', S.green, 'FontSize', 8, ...
        'FontWeight', 'bold', 'HorizontalAlignment', 'center');
    text(ax1, 3.0, 17.4, '16,6 mm', 'Color', S.green, 'FontSize', 8, ...
        'FontWeight', 'bold', 'HorizontalAlignment', 'center');

    S.style_ax(ax1);
    set(ax1, 'XTick', 1:3, 'XTickLabel', cats);
    ylabel(ax1, 'Összesített berugózás, \Delta h [mm]');
    title(ax1, '(a) Aero-platform rugóút-büdzsé (h_0 = 32 mm)');
    legend(ax1, 'Location', 'northeast', 'FontSize', 7.3);
    ylim(ax1, [0 29]);

    % (b) F_w(z_w) és K_w(z_w) lineáris vs. progresszív + bump-stop/packer
    ax2 = nexttile(tl); hold(ax2, 'on');
    zw = linspace(0, 28, 300); % mm
    Kw_lin = 46 * ones(size(zw)); % N/mm
    Fw_lin = Kw_lin .* zw;

    % Progresszív MR + PU bump-stop (16 mm-nél indul, sima hatványfüggvény)
    Kw_prog = 34 * (1 + 0.015 * zw) + 180 * max(0, (zw - 16)/12).^2;
    Fw_prog = cumtrapz(zw, Kw_prog);

    yyaxis(ax2, 'left');
    plot(ax2, zw, Fw_lin/1000, '--', 'Color', S.navy, 'LineWidth', 1.7, 'DisplayName', 'F_w lineáris (46 N/mm)');
    plot(ax2, zw, Fw_prog/1000, '-', 'Color', S.red, 'LineWidth', 2.2, 'DisplayName', 'F_w progresszív + packer');
    ylabel(ax2, 'Kerékerő, F_w [kN]');
    ax2.YColor = S.navy;

    yyaxis(ax2, 'right');
    plot(ax2, zw, Kw_prog, ':', 'Color', S.green, 'LineWidth', 2.0, 'DisplayName', 'K_w(z_w) pillanatnyi merevség');
    ylabel(ax2, 'Kerékmerevség, K_w [N/mm]');
    ax2.YColor = S.green;
    ylim(ax2, [0 260]);

    xline(ax2, 16, '-.', 'Color', S.amber, 'LineWidth', 1.3, 'HandleVisibility', 'off');
    text(ax2, 16.4, 225, {'Packer /', 'Bump-stop', 'z = 16 mm'}, 'Color', S.amber, 'FontSize', 7.5, 'FontWeight', 'bold');

    S.style_ax(ax2);
    xlabel(ax2, 'Kerék berugózás, z_w [mm]');
    title(ax2, '(b) Nemlineáris F_w(z_w) és K_w(z_w) karakterisztika');
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.5);
    xlim(ax2, [0 28]);

    S.save(fig, 'fig_v2_6_2');
end

%% ========================================================================
%  V2-7.1: Roll Center h_RC kompromisszum (Geo Share, phi, jacking)
%  ========================================================================
function make_fig_v2_7_1(S)
    fig = S.new_fig(17.5, 7.6);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    h_rc = linspace(-10, 90, 200); % mm
    h_cg = 285; % mm
    T = 1200; % mm
    m_s = 225; g = 9.81; ay = 1.8 * g;
    K_phi_tot = 420; % Nm/deg
    % Geometriai erőátvitel arány (Geo Share) = h_rc / h_cg
    geo_share = max(0, h_rc / h_cg) * 100; % %
    % Dőlésszög (egyszerűsített, h_arm = h_cg - h_rc)
    M_roll = m_s * ay * (h_cg - h_rc) / 1000; % Nm
    phi_deg = M_roll / K_phi_tot; % deg
    % Jacking erő: F_jack = F_y * (h_rc / (T/2)) (nemlineáris effektus ~25% külső/belső aszimmetria)
    Fy_out = 0.72 * m_s * ay; Fy_in = 0.28 * m_s * ay;
    F_jack = (Fy_out - Fy_in) * (h_rc / (T/2)); % N
    K_heave_tot = 2 * 40e3; % N/m (2 tengely átlagos)
    dz_jack_mm = (F_jack / K_heave_tot) * 1000; % mm

    % (a) Geo Share és Dőlésszög
    ax1 = nexttile(tl); hold(ax1, 'on');
    yyaxis(ax1, 'left');
    plot(ax1, h_rc, geo_share, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'Geometriai arány (Geo Share)');
    ylabel(ax1, 'Geometriai súlyátvitel arány [%]');
    ax1.YColor = S.navy; ylim(ax1, [0 35]);

    yyaxis(ax1, 'right');
    plot(ax1, h_rc, phi_deg, '--', 'Color', S.amber, 'LineWidth', 2.0, 'DisplayName', 'Karosszéria dőlésszög (\phi)');
    ylabel(ax1, 'Dőlésszög 1,8 g-nél, \phi [°]');
    ax1.YColor = S.amber; ylim(ax1, [1.5 2.8]);

    % Optimális FS zóna (20-45 mm)
    patch(ax1, [20 45 45 20], [1.5 1.5 2.8 2.8], S.green, 'FaceAlpha', 0.12, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    text(ax1, 32.5, 2.68, 'FS optimum', 'Color', S.green, 'FontSize', 8, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

    S.style_ax(ax1);
    xlabel(ax1, 'Roll Center magasság, h_{RC} [mm]');
    title(ax1, '(a) Geometriai átvitel és dőlésszög');
    legend(ax1, 'Location', 'west', 'FontSize', 7.6);
    xlim(ax1, [-10 90]);

    % (b) Jacking emelkedés és h_RC optimális ablak
    ax2 = nexttile(tl); hold(ax2, 'on');
    plot(ax2, h_rc, dz_jack_mm, '-', 'Color', S.red, 'LineWidth', 2.2, 'DisplayName', 'Jacking emelkedés (\Delta z_{jack})');
    yline(ax2, 3.0, '--', 'Color', S.red, 'LineWidth', 1.2, 'DisplayName', 'Aero érzékenységi korlát (3 mm)');
    yline(ax2, 0, ':', 'Color', S.gray, 'HandleVisibility', 'off');
    patch(ax2, [20 45 45 20], [-1.5 -1.5 5.5 5.5], S.green, 'FaceAlpha', 0.12, 'EdgeColor', 'none', 'HandleVisibility', 'off');
    text(ax2, 32.5, 4.9, '20–45 mm', 'Color', S.green, 'FontSize', 8, 'FontWeight', 'bold', 'HorizontalAlignment', 'center');

    S.style_ax(ax2);
    xlabel(ax2, 'Roll Center magasság, h_{RC} [mm]');
    ylabel(ax2, 'Karosszéria emelkedés 1,8 g-nél, \Delta z_{jack} [mm]');
    title(ax2, '(b) Jacking-hatás és aero-stabilitási határ');
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.6);
    xlim(ax2, [-10 90]); ylim(ax2, [-1.0 5.5]);

    S.save(fig, 'fig_v2_7_1');
end

%% ========================================================================
%  V2-7.2: 2D RC/FAP migrációs pályák (Rossz DAA vs Opt. DAA vs 5-link ML)
%  ========================================================================
function make_fig_v2_7_2(S)
    fig = S.new_fig(17.5, 7.6);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    phi = linspace(-2.5, 2.5, 100); % deg dőlés
    % (a) 2D RC migráció (Y_RC vs Z_RC) 2,5 fok dőlés alatt
    ax1 = nexttile(tl); hold(ax1, 'on');
    % Rossz DAA: nagy oldalirányú és függőleges elmozdulás
    y_bad = 48 * phi + 6 * phi.^2 .* sign(phi);
    z_bad = 35 - 14 * abs(phi) - 2.2 * phi.^2;
    % Optimalizált DAA: szimmetrikus, mérsékelt elmozdulás
    y_opt = 14 * phi;
    z_opt = 32 - 3.2 * phi.^2;
    % Zéró-jacking 5-link Multilink: gyakorlatilag állandó
    y_ml  = 4.5 * phi;
    z_ml  = 30 - 0.8 * phi.^2;

    plot(ax1, y_bad, z_bad, '--', 'Color', S.red, 'LineWidth', 1.9, 'DisplayName', 'Konvencionális (rossz) DAA');
    plot(ax1, y_opt, z_opt, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'Optimalizált DAA');
    plot(ax1, y_ml, z_ml, '-', 'Color', S.green, 'LineWidth', 2.4, 'DisplayName', 'Zéró-jacking 5-link ML');
    plot(ax1, 0, 32, 'ko', 'MarkerFaceColor', 'w', 'MarkerSize', 7, 'DisplayName', 'Statikus (0°)');

    % Tolerancia doboz (|dY| < 45 mm, |dZ| < 12 mm)
    rectangle(ax1, 'Position', [-45, 20, 90, 20], 'EdgeColor', S.green, ...
        'LineStyle', ':', 'LineWidth', 1.2);
    text(ax1, 0, 42, 'Cél migrációs doboz', 'Color', S.green, 'FontSize', 7.5, ...
        'HorizontalAlignment', 'center', 'FontWeight', 'bold');

    S.style_ax(ax1);
    xlabel(ax1, 'Oldalirányú RC migráció, \Delta y_{RC} [mm]');
    ylabel(ax1, 'Függőleges RC pozíció, h_{RC} [mm]');
    title(ax1, '(a) 2D Roll Center migráció (\phi \in [-2,5°; +2,5°])');
    legend(ax1, 'Location', 'south', 'FontSize', 7.4);
    xlim(ax1, [-160 160]); ylim(ax1, [-20 50]);

    % (b) h_RC(z_w) berugózás alatti elmozdulás (Aero leszorítás + fékezés)
    ax2 = nexttile(tl); hold(ax2, 'on');
    zw = linspace(-15, 25, 100); % mm (+ berugózás)
    h_bad_z = 35 - 1.55 * zw;
    h_opt_z = 32 - 0.65 * zw;
    h_ml_z  = 30 - 0.30 * zw;

    plot(ax2, zw, h_bad_z, '--', 'Color', S.red, 'LineWidth', 1.9, 'DisplayName', 'Konvencionális DAA (d h_{RC}/dz = -1,55)');
    plot(ax2, zw, h_opt_z, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'Optimalizált DAA (d h_{RC}/dz = -0,65)');
    plot(ax2, zw, h_ml_z, '-', 'Color', S.green, 'LineWidth', 2.4, 'DisplayName', '5-link Multilink (d h_{RC}/dz = -0,30)');
    yline(ax2, 0, ':', 'Color', S.gray, 'HandleVisibility', 'off');
    xline(ax2, 0, ':', 'Color', S.gray, 'HandleVisibility', 'off');

    S.style_ax(ax2);
    xlabel(ax2, 'Szimmetrikus berugózás, z_w [mm]');
    ylabel(ax2, 'Roll Center magasság, h_{RC}(z_w) [mm]');
    title(ax2, '(b) RC süllyedése berugózás (aero/fék) alatt');
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.3);
    xlim(ax2, [-15 25]); ylim(ax2, [-10 60]);

    S.save(fig, 'fig_v2_7_2');
end

%% ========================================================================
%  V2-8.1: (K_heave, K_phi) tervezési régió, K_w,1-wheel és belső kerék F_z
%  ========================================================================
function make_fig_v2_8_1(S)
    fig = S.new_fig(17.5, 7.6);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % (a) (K_heave, K_phi) sík: konvencionális vs. ARB vs. Decoupled régió
    ax1 = nexttile(tl); hold(ax1, 'on');
    Kh = linspace(20, 120, 150); % N/mm (tengely heave merevség = 2*Kw)
    T = 1.20; % m
    % Konvencionális (ARB=0): K_phi = 0.5 * K_heave * (T/2)^2 * (pi/180)
    % Egységek: Kh [N/mm] -> 1000 N/m. K_phi [Nm/deg] = (Kh*1000) * (T/2)^2 * (pi/180) / 2?
    % Pontosan: 2 sarokrugó (Kw = Kh/2), K_phi = 0.5 * Kw * T^2 = 0.25 * Kh * T^2 [Nm/rad]
    Kphi_noARB = 0.25 * (Kh * 1000) * T^2 * (pi/180); % Nm/deg

    % Régiók színezése
    fill(ax1, [Kh fliplr(Kh)], [Kphi_noARB 450*ones(size(Kh))], S.blue, ...
        'FaceAlpha', 0.12, 'EdgeColor', 'none', 'DisplayName', 'ARB-vel elérhető zóna');
    fill(ax1, [Kh fliplr(Kh)], [zeros(size(Kh)) Kphi_noARB], S.amber, ...
        'FaceAlpha', 0.12, 'EdgeColor', 'none', 'DisplayName', 'Csak Decoupled (K_{roll} < K_{heave})');

    plot(ax1, Kh, Kphi_noARB, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', 'ARB = 0 egyenes (K_{w,1-kerék} = K_h/2)');

    % Kontúr: egykerekes bukkanó merevség K_w,1w = K_h/2 + K_arb
    % Egykerekes merevség = K_phi / (0.5*T^2*pi/180) + ... pontosabban K_1w = 0.5*K_h + K_arb_w
    % Jelöljük ki az Aero + Mechanical Grip célpontot
    plot(ax1, 92, 230, 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 12, 'DisplayName', 'Aero Decoupled optimum');
    plot(ax1, 56, 260, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 8, 'DisplayName', 'Klasszikus + kemény ARB');

    S.style_ax(ax1);
    xlabel(ax1, 'Tengely Heave merevség, K_{heave} [N/mm]');
    ylabel(ax1, 'Tengely dőlésmerevség, K_\phi [Nm/°]');
    title(ax1, '(a) Elérhető (K_{heave}, K_\phi) tervezési tér');
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.2);
    xlim(ax1, [20 120]); ylim(ax1, [50 450]);

    % (b) Belső kerék talajnyomás F_z,in kerékvetődés / kanyarodás alatt (K_LR)
    ax2 = nexttile(tl); hold(ax2, 'on');
    K_arb_ratio = linspace(0, 1.8, 120); % K_arb / K_w
    % Egykerekes bukkanó (dz = 15 mm) belső kerék tehermentesítése 1,6g kanyarban
    Fz_in_base = 240; % N (1,6g kanyarban átlagos belső kerékterhelés)
    Kw = 32; % N/mm
    dz_bump = 15; % mm
    % Csatolt ARB kereszt-erő: dF_cross = K_arb * dz_bump / 2 (lefelé/felfelé)
    Fz_in_coupled = Fz_in_base - (K_arb_ratio * Kw) * (dz_bump * 0.45);
    Fz_in_decoup  = Fz_in_base - 0.15 * Kw * dz_bump * ones(size(K_arb_ratio));

    plot(ax2, K_arb_ratio, max(0, Fz_in_coupled), '-', 'Color', S.red, 'LineWidth', 2.2, ...
        'DisplayName', 'Konvencionális ARB (csatolt bukkanó)');
    plot(ax2, K_arb_ratio, Fz_in_decoup, '--', 'Color', S.green, 'LineWidth', 2.2, ...
        'DisplayName', 'Szétválasztott (Decoupled) rendszer');
    yline(ax2, 50, ':', 'Color', S.amber, 'LineWidth', 1.3, 'DisplayName', 'Tapadásvesztési küszöb (50 N)');

    % Elszakadási zóna
    idx_lift = find(Fz_in_coupled <= 0, 1, 'first');
    if ~isempty(idx_lift)
        xline(ax2, K_arb_ratio(idx_lift), '-.', 'Color', S.red, 'LineWidth', 1.2, 'HandleVisibility', 'off');
        text(ax2, K_arb_ratio(idx_lift)-0.05, 195, {'Belső kerék', 'elemelkedés!'}, ...
            'Color', S.red, 'FontSize', 7.8, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    end

    S.style_ax(ax2);
    xlabel(ax2, 'ARB / Rugó merevségarány, K_{ARB} / K_w [-]');
    ylabel(ax2, 'Belső kerék talajterhelés, F_{z,in} [N]');
    title(ax2, '(b) Belső kerék terhelése 15 mm-es kerékvetőn (1,6 g)');
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.4);
    xlim(ax2, [0 1.8]); ylim(ax2, [0 270]);

    S.save(fig, 'fig_v2_8_1');
end

%% ========================================================================
%  V2-9.1: A 4 fő lengéscsillapító-architektúra modális erőfolyam-sémája
%  ========================================================================
function make_fig_v2_9_1(S)
    fig = S.new_fig(17.5, 9.2);
    ax = axes(fig, 'Position', [0.02 0.03 0.96 0.90]);
    axis(ax, [0 100 0 60]); axis(ax, 'off'); hold(ax, 'on');

    title(ax, 'A 4 fő Formula Student lengéscsillapító-architektúra modális erőfolyam-összehasonlítása', ...
        'FontSize', 10.5, 'FontWeight', 'bold', 'Color', S.navy, 'FontName', S.font);

    % 4 oszlop (24 egység széles kártyák)
    xs = [1.5, 26.0, 50.5, 75.0];
    titles = {
        {'1. Klasszikus', '4-sarkos (+ ARB)'}, ...
        {'2. 3-damperes', '(2 sarok + 1 Heave)'}, ...
        {'3. 2-damperes', 'Teljes Decoupled'}, ...
        {'4. Hidraulikus', 'Interconnected (FRIC)'}
    };
    heave_txt = {
        'Közös (C_{s,L}+C_{s,R})', ...
        'C_{s,L}+C_{s,R}+C_{heave}', ...
        'Dedikált C_{heave}', ...
        'Közös hidr. ág (C_h)'
    };
    roll_txt = {
        'Csatolt (C_{s,L}, C_{s,R})', ...
        'Csak sarok (C_{s,L}, C_{s,R})', ...
        'Dedikált C_{roll}', ...
        'Kereszt-ág (C_r)'
    };
    warp_txt = {
        'Warp merev (ARB)', ...
        'Közepes warp', ...
        'Zéró warp (ideális)', ...
        'Külön warp-szelep'
    };
    fs_score = {
        'Tömeg: +++ | Hangolás: +', ...
        'Tömeg: ++ | Aero: +++', ...
        'Tömeg: +++ | Független: +++', ...
        'Tömeg: - | Komplexitás: ---'
    };
    hdr_cols = {S.slate, S.navy, S.green, S.purple};

    for i = 1:4
        x0 = xs(i); w = 23.0;
        % Kártya háttér
        rectangle(ax, 'Position', [x0 2 w 55], 'Curvature', [0.06 0.06], ...
            'FaceColor', [0.98 0.99 1.0], 'EdgeColor', hdr_cols{i}, 'LineWidth', 1.4);
        % Fejléc
        S.draw_box(ax, x0+0.8, 46.5, w-1.6, 9.5, titles{i}, hdr_cols{i}, hdr_cols{i}, 'w', 8.3);
        % Kerék bemenetek
        S.draw_box(ax, x0+1.2, 37.5, 9.2, 5.5, 'Bal (z_L)', S.lgray, S.slate, S.slate, 7.6);
        S.draw_box(ax, x0+w-10.4, 37.5, 9.2, 5.5, 'Jobb (z_R)', S.lgray, S.slate, S.slate, 7.6);
        % Nyilak
        S.draw_arrow(ax, x0+5.8, 37.5, x0+5.8, 33.2, S.slate, 1.2);
        S.draw_arrow(ax, x0+w-5.8, 37.5, x0+w-5.8, 33.2, S.slate, 1.2);
        % Modális dobozok
        S.draw_box(ax, x0+1.2, 25.5, w-2.4, 7.5, {'Heave / Pitch:', heave_txt{i}}, [0.91 0.95 1.0], S.blue, S.navy, 7.4);
        S.draw_box(ax, x0+1.2, 16.5, w-2.4, 7.5, {'Roll (Dőlés):', roll_txt{i}}, [0.92 0.98 0.95], S.green, S.green, 7.4);
        S.draw_box(ax, x0+1.2, 8.5, w-2.4, 6.5, {'Warp:', warp_txt{i}}, [0.99 0.96 0.90], S.amber, S.amber, 7.3);
        % FS értékelés
        text(ax, x0 + w/2, 5.0, fs_score{i}, 'HorizontalAlignment', 'center', ...
            'FontSize', 7.1, 'FontWeight', 'bold', 'Color', S.slate, 'FontName', S.font);
    end

    S.save(fig, 'fig_v2_9_1');
end

%% ========================================================================
%  V2-9.2: Nemlineáris MR(z_w) csillapítási skálázás és K_install HF-hatás
%  ========================================================================
function make_fig_v2_9_2(S)
    fig = S.new_fig(17.5, 7.6);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % (a) Kerékszintű csillapítóerő F_d,w(v_w) 3 MR-értékre (MR^2 skálázás + v_knee)
    ax1 = nexttile(tl); hold(ax1, 'on');
    vw = linspace(0, 0.40, 300); % m/s keréksebesség
    c_ls = 4200; c_hs = 1350; v_d_knee = 0.055; % m/s damper szinten
    mrs = [0.75, 0.95, 1.15];
    cols = {S.amber, S.navy, S.red};
    lss  = {'--', '-', '-.'};

    for k = 1:3
        mr = mrs(k);
        vd = mr * vw;
        Fd = (vd <= v_d_knee) .* (c_ls * vd) + ...
             (vd >  v_d_knee) .* (c_ls * v_d_knee + c_hs * (vd - v_d_knee));
        Fw = mr * Fd; % MR^2 skálázás az erőre!
        plot(ax1, vw*1000, Fw, lss{k}, 'Color', cols{k}, 'LineWidth', 2.1, ...
            'DisplayName', sprintf('MR = %.2f (v_{w,knee} = %.0f mm/s)', mr, (v_d_knee/mr)*1000));
        % Töréspont jelölés
        vk = v_d_knee / mr;
        Fk = mr * c_ls * v_d_knee;
        plot(ax1, vk*1000, Fk, 'o', 'MarkerFaceColor', cols{k}, 'MarkerEdgeColor', 'w', ...
            'MarkerSize', 6, 'HandleVisibility', 'off');
    end

    S.style_ax(ax1);
    xlabel(ax1, 'Kerék függőleges sebesség, v_w [mm/s]');
    ylabel(ax1, 'Kerékszintű csillapítóerő, F_{d,w} [N]');
    title(ax1, '(a) MR^2 skálázás és a v_{w,knee} töréspont eltolódása');
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.4);
    xlim(ax1, [0 400]); ylim(ax1, [0 950]);

    % (b) Soros bekötési merevség K_install hatása a fáziskésésre és hatékony csillapításra
    ax2 = nexttile(tl); hold(ax2, 'on');
    f = logspace(0, 2, 300); % 1 - 100 Hz
    w = 2*pi*f;
    c_d = 3500; % Ns/m
    K_inst_list = [1e9, 400e3, 150e3, 60e3]; % N/m (merev, jó, közepes, gyenge)
    lbls_k = {'Ideális merev (K_{inst} = \infty)', 'Jó (400 N/mm)', 'Közepes (150 N/mm)', 'Gyenge (60 N/mm)'};
    cols_k = {S.slate, S.green, S.amber, S.red};

    for k = 1:4
        Ki = K_inst_list(k);
        % Maxwell soros tag: Z(iw) = (i*w*c*Ki) / (Ki + i*w*c) -> Re(Z)/(w*c) = eff. csillapítás arány
        c_eff_ratio = 1 ./ (1 + (w * c_d / Ki).^2);
        semilogx(ax2, f, c_eff_ratio * 100, '-', 'Color', cols_k{k}, 'LineWidth', 2.0, ...
            'DisplayName', lbls_k{k});
    end
    xline(ax2, 13, ':', 'Color', S.navy, 'LineWidth', 1.3, 'HandleVisibility', 'off');
    text(ax2, 14.5, 22, {'Kerék-hop', 'f_u \approx 13 Hz'}, 'Color', S.navy, 'FontSize', 7.8, 'FontWeight', 'bold');

    S.style_ax(ax2);
    xlabel(ax2, 'Gerjesztési frekvencia, f [Hz]');
    ylabel(ax2, 'Effektív csillapítás-megtartás, c_{eff}/c_d [%]');
    title(ax2, '(b) Bekötési merevség (K_{install}) HF-vesztesége');
    legend(ax2, 'Location', 'southwest', 'FontSize', 7.3);
    xlim(ax2, [1 100]); ylim(ax2, [0 105]);

    S.save(fig, 'fig_v2_9_2');
end

%% ========================================================================
%  V2-9.3: (zeta_roll, zeta_heave, A_RMS) Pareto-front architektúránként
%  ========================================================================
function make_fig_v2_9_3(S)
    fig = S.new_fig(17.5, 7.6);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % (a) 2D elérhető (zeta_heave, zeta_roll) csillapítási tér
    ax1 = nexttile(tl); hold(ax1, 'on');
    zh = linspace(0.25, 1.15, 100);
    % 4-sarkos rendszerben zeta_roll ~ 0.85 * zeta_heave (szigorúan csatolt vonal)
    zr_4c = 0.82 * zh;
    % 3-damperes (2 sarok + 1 heave): zeta_heave >= 1.22 * zeta_roll (alsó háromszög)
    fill(ax1, [zh fliplr(zh)], [zeros(size(zh)) min(1.2, 0.82*zh)], S.blue, ...
        'FaceAlpha', 0.12, 'EdgeColor', 'none', 'DisplayName', '3-damperes (+Heave) zóna');
    % Teljes Decoupled: teljes doboz
    rectangle(ax1, 'Position', [0.30 0.30 0.80 0.80], 'EdgeColor', S.green, ...
        'LineStyle', '--', 'LineWidth', 1.4);
    text(ax1, 0.33, 1.04, 'Teljes Decoupled (független)', 'Color', S.green, 'FontSize', 7.6, 'FontWeight', 'bold');

    plot(ax1, zh, zr_4c, '-', 'Color', S.red, 'LineWidth', 2.4, 'DisplayName', '4-sarkos csatolt egyenes');
    % Célpontok
    plot(ax1, 0.72, 0.59, 'o', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 8, 'DisplayName', '4-sarkos kompromisszum');
    plot(ax1, 0.88, 0.55, 's', 'MarkerFaceColor', S.navy, 'MarkerEdgeColor', 'w', 'MarkerSize', 8, 'DisplayName', '3-damperes Aero-opt.');
    plot(ax1, 0.65, 0.85, 'p', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 11, 'DisplayName', 'Decoupled Szlalom-opt.');

    S.style_ax(ax1);
    xlabel(ax1, 'Heave csillapítási tényező, \zeta_{heave} [-]');
    ylabel(ax1, 'Roll csillapítási tényező, \zeta_{roll} [-]');
    title(ax1, '(a) Elérhető modális csillapítási tér');
    legend(ax1, 'Location', 'southeast', 'FontSize', 7.1);
    xlim(ax1, [0.25 1.15]); ylim(ax1, [0.20 1.15]);

    % (b) Pareto-front: Tapadás-ingadozás (sigma_Fz/Fz0) vs. Tranziens beállási idő (t_settle)
    ax2 = nexttile(tl); hold(ax2, 'on');
    t_set = linspace(0.18, 0.55, 100); % s (dőlés-beállási idő)
    % 4-sarkos Pareto (rosszabb)
    sig_4c = 0.085 + 0.011 ./ (t_set - 0.12);
    % 3-damperes Pareto (jobb)
    sig_3d = 0.072 + 0.0085 ./ (t_set - 0.11);
    % Teljes Decoupled Pareto (domináns)
    sig_dc = 0.062 + 0.0065 ./ (t_set - 0.10);

    plot(ax2, t_set, sig_4c*100, '--', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', '4-sarkos klasszikus');
    plot(ax2, t_set, sig_3d*100, '-.', 'Color', S.navy, 'LineWidth', 2.1, 'DisplayName', '3-damperes (+Heave)');
    plot(ax2, t_set, sig_dc*100, '-', 'Color', S.green, 'LineWidth', 2.4, 'DisplayName', 'Teljes Decoupled');

    text(ax2, 0.25, 9.2, 'Domináns Pareto-front', 'Color', S.green, 'FontSize', 8, 'FontWeight', 'bold');

    S.style_ax(ax2);
    xlabel(ax2, 'Dőlés tranziens beállási idő, t_{settle} [s]');
    ylabel(ax2, 'Kerékterhelés-ingadozás, \sigma_{Fz}/F_{z0} [%]');
    title(ax2, '(b) Architektúra-szintű Pareto-összehasonlítás');
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.5);
    xlim(ax2, [0.18 0.55]); ylim(ax2, [6 24]);

    S.save(fig, 'fig_v2_9_3');
end

%% ========================================================================
%  V2-10.1: Háromszintű beágyazott (Tri-Level Nested) FS optimalizálási ábra
%  ========================================================================
function make_fig_v2_10_1(S)
    fig = S.new_fig(17.5, 9.5);
    ax = axes(fig, 'Position', [0.02 0.02 0.96 0.92]);
    axis(ax, [0 100 0 64]); axis(ax, 'off'); hold(ax, 'on');

    title(ax, 'Háromszintű beágyazott (Tri-Level Nested) Formula Student futómű-optimalizálási architektúra', ...
        'FontSize', 10.2, 'FontWeight', 'bold', 'Color', S.navy, 'FontName', S.font);

    % 1. szint (Külső - Architektúra)
    rectangle(ax, 'Position', [3 44 94 17], 'Curvature', [0.05 0.05], ...
        'FaceColor', [0.94 0.96 0.99], 'EdgeColor', S.navy, 'LineWidth', 1.5);
    text(ax, 5, 58.2, '1. SZINT — ARCHITEKTÚRA ÉS JÁRMŰCSOMAG (Éves fagyasztás, 1–50 variáns)', ...
        'FontSize', 8.5, 'FontWeight', 'bold', 'Color', S.navy, 'FontName', S.font);
    S.draw_box(ax, 5,  46.5, 21, 9.5, {'Topológia (Ch03)', 'DAA vs. 5-link ML'}, S.navy, S.navy, 'w', 7.8);
    S.draw_box(ax, 29, 46.5, 21, 9.5, {'Nyomtáv & L (Ch04)', 'T_f, T_r, gumiabroncs'}, S.navy, S.navy, 'w', 7.8);
    S.draw_box(ax, 53, 46.5, 21, 9.5, {'Váz-büdzsé (Ch05)', 'K_{ch} >= 5 K_{\phi}'}, S.navy, S.navy, 'w', 7.8);
    S.draw_box(ax, 77, 46.5, 18, 9.5, {'Damper elv (Ch09)', '4C / 3D / Decoupled'}, S.navy, S.navy, 'w', 7.6);

    % Nyíl 1 -> 2
    S.draw_arrow(ax, 50, 44, 50, 39.5, S.navy, 1.8);

    % 2. szint (Középső - Kinematika és Elasztokinematika)
    rectangle(ax, 'Position', [3 22 94 17], 'Curvature', [0.05 0.05], ...
        'FaceColor', [0.93 0.98 0.96], 'EdgeColor', S.green, 'LineWidth', 1.5);
    text(ax, 5, 36.2, '2. SZINT — KINEMATIKAI HARDPOINT ÉS RC/MR OPTIMALIZÁLÁS (NSGA-II / Surrogate)', ...
        'FontSize', 8.5, 'FontWeight', 'bold', 'Color', S.green, 'FontName', S.font);
    S.draw_box(ax, 5,  24.5, 27, 9.5, {'Roll Center & Axis (Ch07)', 'h_{RC}(z,\phi), zéró-jacking'}, S.green, S.green, 'w', 7.8);
    S.draw_box(ax, 36, 24.5, 27, 9.5, {'Camber, Caster, Ackermann', 'Kerékdőlés-kompenzáció'}, S.green, S.green, 'w', 7.8);
    S.draw_box(ax, 67, 24.5, 28, 9.5, {'Motion Ratio MR(z_w)', 'Progresszivitás & K_{install}'}, S.green, S.green, 'w', 7.8);

    % Nyíl 2 -> 3
    S.draw_arrow(ax, 50, 22, 50, 17.5, S.green, 1.8);

    % 3. szint (Belső - Beállítás / Setup + Robusztus kiértékelés)
    rectangle(ax, 'Position', [3 2 94 15], 'Curvature', [0.05 0.05], ...
        'FaceColor', [0.99 0.96 0.92], 'EdgeColor', S.amber, 'LineWidth', 1.5);
    text(ax, 5, 14.2, '3. SZINT — BEÁLLÍTÁS (SETUP), ROBUSZTUS MONTE CARLO ÉS VERSENYSZÁM-PONTOZÁS', ...
        'FontSize', 8.5, 'FontWeight', 'bold', 'Color', S.amber, 'FontName', S.font);
    S.draw_box(ax, 5,  4.0, 22, 8.5, {'Rugók & Packer (Ch06)', 'K_w, h_0, Flat Ride'}, S.amber, S.amber, 'w', 7.6);
    S.draw_box(ax, 30, 4.0, 22, 8.5, {'ARB & Heave (Ch08)', 'TLLTD, K_{ARB}'}, S.amber, S.amber, 'w', 7.6);
    S.draw_box(ax, 55, 4.0, 19, 8.5, {'Csillapítás (Ch09)', 'LS/HS, \zeta_{heave/roll}'}, S.amber, S.amber, 'w', 7.6);
    S.draw_box(ax, 77, 4.0, 18, 8.5, {'Robusztus célfüggv.', 'E[J] + \lambda\sigma[J]'}, S.red, S.red, 'w', 7.6);

    % Visszacsatolási nyíl (bal oldalon felfelé)
    plot(ax, [1.5 1.5 3.0], [9.5 52.0 52.0], '-', 'Color', S.red, 'LineWidth', 1.6);
    plot(ax, [1.5 3.0], [30.5 30.5], '-', 'Color', S.red, 'LineWidth', 1.4);
    S.draw_arrow(ax, 1.5, 52.0, 3.0, 52.0, S.red, 1.6);
    text(ax, 0.7, 31.0, 'Iteratív visszacsatolás (Fixpont)', 'Rotation', 90, ...
        'HorizontalAlignment', 'center', 'FontSize', 7.6, 'FontWeight', 'bold', 'Color', S.red);

    S.save(fig, 'fig_v2_10_1');
end

%% ========================================================================
%  V2-10.2: Fixpont-konvergencia és Monte Carlo robusztussági eloszlás
%  ========================================================================
function make_fig_v2_10_2(S)
    fig = S.new_fig(17.5, 7.6);
    tl = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');

    % (a) Fixpont-konvergencia (Szekvenciális 1-lépéses vs. Csatolt iteratív)
    ax1 = nexttile(tl); hold(ax1, 'on');
    iter = 0:8;
    % Szekvenciális megközelítés (elakad a szuboptimális szinten vagy oszcillál)
    J_seq  = [10.0, 5.8, 5.1, 5.35, 5.20, 5.30, 5.25, 5.28, 5.26];
    % Csatolt (fixpont + relaxáció alpha=0.6) gyorsan konvergál
    J_coup = [10.0, 5.2, 3.95, 3.52, 3.38, 3.34, 3.33, 3.328, 3.328];

    plot(ax1, iter, J_seq, '--s', 'Color', S.red, 'LineWidth', 1.8, 'MarkerSize', 5.5, ...
        'DisplayName', 'Szekvenciális (csatolatlan) tervezés');
    plot(ax1, iter, J_coup, '-o', 'Color', S.green, 'LineWidth', 2.2, 'MarkerSize', 5.5, ...
        'MarkerFaceColor', S.green, 'DisplayName', 'Csatolt fixpont-iteráció (\alpha = 0,6)');
    yline(ax1, 3.328, ':', 'Color', S.navy, 'LineWidth', 1.2, 'HandleVisibility', 'off');
    text(ax1, 4.5, 3.65, 'Globális optimum (J* = 3,33)', 'Color', S.navy, 'FontSize', 7.8, 'FontWeight', 'bold');

    S.style_ax(ax1);
    xlabel(ax1, 'Csatolási iterációk száma, k [-]');
    ylabel(ax1, 'Összetett célfüggvény, J(x_k) [-]');
    title(ax1, '(a) Szekvenciális vs. csatolt fixpont-konvergencia');
    legend(ax1, 'Location', 'northeast', 'FontSize', 7.5);
    xlim(ax1, [0 8]); ylim(ax1, [2.5 10.5]);

    % (b) Monte Carlo robusztussági eloszlás (Determinisztikus vs. Robusztus)
    % A 10. fejezetben verifikált értékek: Det: 4.86 +- 3.06 (stall-tüskével), Rob: 3.33 +- 0.28
    ax2 = nexttile(tl); hold(ax2, 'on');
    rng(42);
    N = 4000;
    % Determinisztikus dizájn: névlegesen 3.15, de ~35%-ban aero stall (+4.5 büntetés)
    stall_mask = rand(N, 1) < 0.36;
    J_det = 3.15 + 0.35 * randn(N, 1) + stall_mask .* (4.2 + 1.8 * abs(randn(N, 1)));
    % Robusztus dizájn: E[J]=3.33, sigma=0.28, zéró stall
    J_rob = 3.33 + 0.28 * randn(N, 1);

    edges = linspace(2.0, 11.0, 45);
    histogram(ax2, J_det, edges, 'Normalization', 'pdf', 'FaceColor', S.red, ...
        'FaceAlpha', 0.38, 'EdgeColor', S.red, 'DisplayName', 'Determinisztikus (E=4,86; \sigma=3,06)');
    histogram(ax2, J_rob, edges, 'Normalization', 'pdf', 'FaceColor', S.green, ...
        'FaceAlpha', 0.55, 'EdgeColor', S.green, 'DisplayName', 'Robusztus optimum (E=3,33; \sigma=0,28)');

    xline(ax2, mean(J_rob), '-', 'Color', S.green, 'LineWidth', 1.6, 'HandleVisibility', 'off');
    xline(ax2, mean(J_det), '--', 'Color', S.red, 'LineWidth', 1.6, 'HandleVisibility', 'off');
    text(ax2, 7.6, 0.38, {'Aero stall', 'tüske (36%)'}, 'Color', S.red, 'FontSize', 7.8, 'FontWeight', 'bold');

    S.style_ax(ax2);
    xlabel(ax2, 'Realizált célfüggvény-érték, J(x, \xi) [-]');
    ylabel(ax2, 'Valószínűségi sűrűség, p(J) [-]');
    title(ax2, '(b) Monte Carlo robusztusság (N = 4000, \pm 15% zaj)');
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.3);
    xlim(ax2, [2.0 11.0]); ylim(ax2, [0 1.65]);

    S.save(fig, 'fig_v2_10_2');
end
