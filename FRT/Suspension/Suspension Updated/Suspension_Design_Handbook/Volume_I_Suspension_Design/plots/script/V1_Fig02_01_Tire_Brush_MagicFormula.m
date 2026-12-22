function varargout = V1_Fig02_01_Tire_Brush_MagicFormula(varargin)
%V1_FIG02_01_TIRE_BRUSH_MAGICFORMULA  Interaktív kefe-modell, Magic Formula Fy/Mz és súrlódási ellipszis.
%   I. kötet, 2. fejezet (fig_2_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 2.1. ábra';
    spec.filePrefix   = 'V1_Fig02_01_Tire_Brush_MF';
    spec.title        = 'Kefe-modell, F_y/M_z(\alpha) és súrlódási ellipszis';
    spec.chapterRef   = 'I. kötet, 2. fejezet — Gumiabroncs-mechanika és Pacejka Magic Formula';
    spec.overview     = [ ...
        'Ez a 3-paneles ábra a gumiabroncs erőépítésének mikromechanikai és fenomenológiai leírását kapcsolja össze. ' ...
        'Az (a) kefe-modell a kontaktfolt tapadási és csúszási zónájának eloszlását mutatja; a (b) Magic Formula ' ...
        'diagram az oldalerő F_y(\alpha) és a visszaállító nyomaték M_z(\alpha) fáziseltolódását (M_z korábban tetőzik, ' ...
        'előrejelezve a tapadásvesztést a pilótának); a (c) súrlódási ellipszis pedig a kombinált hosszirányú és ' ...
        'oldalirányú tapadási határt ábrázolja.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 3];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('mu_p',  'Tapadási tényező, \mu',          '-',   'mu',  1.10, 2.30, 1.60, 0.4, 3.0, '%.2f', true, ...
            'A gumiabroncs és az aszfalt közötti effektív súrlódási (tapadási) együttható, amely a keverék összetételétől, a gumi hőmérsékletétől és az aszfalt makro-/mikroérdességétől függ.', ...
            'Megemelkedik a kontaktfolt \mu\cdot p(x) tapadási burkolója (a), arányosan nő az F_y és M_z csúcsértéke (b), és minden irányban kiterjed a súrlódási ellipszis (c).', ...
            'Csökken a maximálisan átvihető oldal- és hosszirányú erő, összemegy a súrlódási ellipszis (pl. hideg gumi vagy nedves aszfalt esetén).', ...
            'Üzemi hőmérsékletű FS slick abroncsokon (pl. Hoosier LC0/R20) 1.50–2.10; nedves pályán 0.90–1.25.'); ...
        make_p('xt',    'Tapadás–csúszás határ, x_t/a',   '-',   'xt', -0.85, 0.85,-0.15,-0.95,0.95,'%.2f', true, ...
            'A kontaktfolton belüli dimenzió nélküli átmeneti koordináta (x_t/a \in [-1, +1]), amely elválasztja az elülső tapadási zónát (x \geq x_t) a hátsó csúszási zónától (x < x_t).', ...
            'A csúszási zóna (piros) előrenyomul a kontaktfoltban — nagyobb kúszási szöget (\alpha) szimulálva, ahol a gumi egyre közelebb kerül a teljes megcsúszáshoz.', ...
            'A tapadási zóna (kék) növekszik a kontaktfolt hátsó része felé — kis kúszási szögnél a gumi szinte teljes felületén elasztikusan tapad.', ...
            'Kis \alpha esetén x_t/a \approx -0.7 \dots -0.3; csúcstapadásnál már a kontaktfolt nagyobb része csúszik (x_t/a > 0).'); ...
        make_p('Fz',    'Kerékterhelés, F_z',             'N',   'Fz',  250,  1500, 800,  100, 2500,'%.0f', true, ...
            'A kerékre ható pillanatnyi függőleges normálerő (statikus súly + aero leszorítóerő \pm terhelésátadás), amely terhelésérzékeny módon határozza meg a D csúcs-oldalerőt.', ...
            'Nő az F_y(\alpha) és M_z(\alpha) görbe amplitúdója (b) és tágul a súrlódási ellipszis (c), de a terhelésérzékenység miatt a növekedés az F_z-hez képest degresszív (egyre laposabb).', ...
            'Csökken az elérhető csúcserő (belső kanyarívű, tehermentesített kerék), összezsugorodik a súrlódási ellipszis.', ...
            'FS sarokterhelés statikusan 550–700 N; kanyarodáskor és aero-terheléssel a külső keréken 900–1400 N, belső keréken 150–350 N.'); ...
        make_p('B_mf',  'Magic Formula merevség, B',      '1/°', 'B',   0.10, 0.40, 0.22, 0.05,0.80,'%.2f', true, ...
            'A Pacejka Magic Formula merevségi tényezője (B), amely a kezdeti kanyarodási merevséget (C_\alpha = B\cdot C\cdot D) szabályozza kis kúszási szögeknél.', ...
            'Meredekebben fut fel az F_y(\alpha) görbe és kisebb kúszási szögnél (\alpha_{peak}) éri el a csúcsát — közvetlenebb, élesebb kormányreakciót adva.', ...
            'Lassabban épül fel az oldalerő és nagyobb \alpha szükséges a csúcstapadáshoz — „puhább”, fokozatosabb, jobban megérezhető határviselkedés.', ...
            'FS slick abroncsokon tipikusan 0.16–0.28 1/° (\alpha_{peak} \approx 6–10°); referencia: 0.22 1/°.'); ...
        make_p('C_mf',  'Magic Formula alaktényező, C',   '-',   'C',   1.20, 2.10, 1.65, 1.0, 2.6, '%.2f', false, ...
            'A Magic Formula alaktényezője (C), amely azt határozza meg, hogy a csúcs elérése után milyen meredeken esik vissza az oldalerő a nagy kúszási szögek tartományában.', ...
            'Hangsúlyosabbá válik a csúcs utáni tapadásesés (élesebb „leszakadás” nagy \alpha-nál), ami nehezebben kontrollálható határviselkedést eredményez.', ...
            'Laposabb, szélesebb plató alakul ki a csúcs körül, így a gumi megbocsátóbb marad a csúszáshatár túllépésekor is.', ...
            'Oldalerőre tipikusan C = 1.3–1.8 (verseny-slickeknél gyakran 1.5–1.75); referencia: 1.65.'); ...
        make_p('tp0',   'Pneumatikus utánfutás, t_{p,0}', 'mm',  'tp',  15,   50,   32.0, 5,   80,  '%.1f', false, ...
            'A kontaktfolt középpontja és az oldalerő eredőjének támadáspontja közötti távolság zéró kúszási szögnél, amely a visszaállító nyomaték (M_z = F_y \cdot t_p) erőkarja.', ...
            'Arányosan megemelkedik a (b) diagram piros M_z(\alpha) görbéje, erősebb kormány-visszajelzést (önbeálló nyomatékot) adva a pilótának.', ...
            'Gyengül a visszaállító nyomaték és a kormányérzet, nehezebbé téve a tapadáshatár előtti „könnyülés” megérzését.', ...
            '10" és 13" FS abroncsoknál tipikusan 20–40 mm a terheléstől és töltőnyomástól függően; referencia: 32.0 mm.') ...
    ];

    spec.drawFn = @draw_figure;

    if nargout > 0
        varargout{1} = ihb_launch(spec, varargin{:});
    else
        ihb_launch(spec, varargin{:});
    end
end

function d = make_p(name, label, unit, shortTag, mn, mx, def, hMin, hMax, fmt, isKey, desc, effUp, effDn, fsNote)
    d = struct('name', name, 'label', label, 'unit', unit, 'shortTag', shortTag, ...
        'min', mn, 'max', mx, 'default', def, ...
        'hardMin', hMin, 'hardMax', hMax, 'displayFmt', fmt, 'isKey', isKey, ...
        'description', desc, 'effect_up', effUp, 'effect_down', effDn, 'fs_note', fsNote);
end

function res = eval_tire(p)
    res.x = linspace(-1, 1, 200);
    q_z = 1.5 * (1 - res.x.^2);
    res.mu_q = p.mu_p * q_z;
    res.idx_adh = res.x >= p.xt;
    tau_y = zeros(size(res.x));
    iFirst = find(res.idx_adh, 1, 'first');
    if ~isempty(iFirst) && (1 - p.xt) > 1e-6
        tau_y(res.idx_adh) = (res.mu_q(iFirst) / (1 - p.xt)) * (1 - res.x(res.idx_adh));
    end
    tau_y(~res.idx_adh) = res.mu_q(~res.idx_adh);
    res.tau_y = tau_y;

    res.al = linspace(0, 16, 200);
    % Load-sensitive peak Fy scaling around Fz=800 N -> 1480 N at mu=1.6
    D_fy = (p.mu_p / 1.60) * 1.85 * p.Fz * (1 - 2.0e-4 * (p.Fz - 800));
    D_fy = max(100, D_fy);
    E_mf = -0.55;
    Bx = p.B_mf * res.al;
    res.Fy = D_fy * sin(p.C_mf * atan(Bx - E_mf * (Bx - atan(Bx))));
    tp = (p.tp0 / 1000) * cos(1.35 * atan(0.18 * res.al));
    res.Mz = res.Fy .* tp;

    res.th = linspace(0, 2*pi, 300);
    res.Fy_max = max(res.Fy);
    res.Fx_max = res.Fy_max * 0.96;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2); ax3 = axList(3);
    hold(ax1, 'on'); hold(ax2, 'on'); hold(ax3, 'on');

    live = eval_tire(p);

    % --- Overlays across all 3 subplots ---
    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_tire(ov.params);
        plot(ax1, r.x, r.tau_y, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        yyaxis(ax2, 'left');
        plot(ax2, r.al, r.Fy, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        yyaxis(ax2, 'right');
        plot(ax2, r.al, r.Mz, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.3, 'HandleVisibility', 'off');
        plot(ax3, r.Fy_max * cos(r.th), r.Fx_max * sin(r.th), ov.lineStyle, ...
            'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % --- Subplot (a): Brush Model ---
    plot(ax1, live.x, live.mu_q, '--', 'Color', S.slate, 'LineWidth', 1.4, 'DisplayName', '\mu·p(x) tapadási határ');
    area(ax1, live.x(live.idx_adh), live.tau_y(live.idx_adh), 'FaceColor', S.blue, ...
        'FaceAlpha', 0.22, 'EdgeColor', S.blue, 'LineWidth', 1.9, 'DisplayName', 'Tapadási zóna');
    area(ax1, live.x(~live.idx_adh), live.tau_y(~live.idx_adh), 'FaceColor', S.red, ...
        'FaceAlpha', 0.22, 'EdgeColor', S.red, 'LineWidth', 1.9, 'DisplayName', 'Csúszási zóna');
    xline(ax1, p.xt, ':', 'Color', S.red, 'LineWidth', 1.5, 'HandleVisibility', 'off');
    xlabel(ax1, 'Kontaktfolt koordináta, x/a [-]', 'FontWeight', 'bold');
    ylabel(ax1, 'Nyírófeszültség, \tau_y (norm.)', 'FontWeight', 'bold');
    title(ax1, 'a) Kefe-modell kontaktfolt', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'north', 'FontSize', 7.8);

    % --- Subplot (b): Magic Formula Fy & Mz ---
    yyaxis(ax2, 'left');
    plot(ax2, live.al, live.Fy, '-', 'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Aktuális F_y (F_z=%.0f N)', p.Fz));
    ylabel(ax2, 'Oldalerő, F_y [N]', 'Color', S.navy, 'FontWeight', 'bold');
    ax2.YColor = S.navy;

    yyaxis(ax2, 'right');
    plot(ax2, live.al, live.Mz, '-', 'Color', S.red, 'LineWidth', 2.0, 'DisplayName', 'Visszaállító nyomaték M_z [Nm]');
    yline(ax2, 0, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    ylabel(ax2, 'Visszaállító nyomaték, M_z [Nm]', 'Color', S.red, 'FontWeight', 'bold');
    ax2.YColor = S.red;

    [~, i_fy] = max(live.Fy); [~, i_mz] = max(live.Mz);
    xline(ax2, live.al(i_mz), '--', 'Color', S.red,  'LineWidth', 1.1, 'HandleVisibility', 'off');
    xline(ax2, live.al(i_fy), '--', 'Color', S.navy, 'LineWidth', 1.1, 'HandleVisibility', 'off');
    xlabel(ax2, 'Kúszási szög, \alpha [°]', 'FontWeight', 'bold');
    title(ax2, 'b) F_y(\alpha) és M_z(\alpha) fáziseltolódása', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'southoutside', 'NumColumns', 1, 'FontSize', 7.8);

    % --- Subplot (c): Friction Ellipse ---
    plot(ax3, live.Fy_max * cos(live.th), live.Fx_max * sin(live.th), '-', 'Color', S.navy, 'LineWidth', 2.3, ...
        'DisplayName', sprintf('Aktuális (F_z=%.0f N, F_{y,max}=%.0f N)', p.Fz, live.Fy_max));
    xline(ax3, 0, 'Color', S.slate, 'LineWidth', 0.7, 'HandleVisibility', 'off');
    yline(ax3, 0, 'Color', S.slate, 'LineWidth', 0.7, 'HandleVisibility', 'off');
    lim3 = max(2300, ceil(live.Fy_max * 1.18 / 200) * 200);
    xlabel(ax3, 'Oldalerő, F_y [N]', 'FontWeight', 'bold');
    ylabel(ax3, 'Hosszirányú erő, F_x [N]', 'FontWeight', 'bold');
    title(ax3, 'c) Súrlódási ellipszis', 'FontWeight', 'bold', 'Color', S.navy);
    axis(ax3, 'equal'); xlim(ax3, [-lim3 lim3]); ylim(ax3, [-lim3 lim3]);
    legend(ax3, 'Location', 'southoutside', 'NumColumns', 1, 'FontSize', 7.8);
end
