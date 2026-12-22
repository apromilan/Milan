function varargout = V3_Fig02_02_AntiTension_RollMR_Shaping(varargin)
%V3_FIG02_02_ANTITENSION_ROLLMR_SHAPING  Interaktív NR konvergencia, anti-tension és roll-MR formálás.
%   III. kötet, 2. fejezet (fig_v3_2_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V3 — 2.2. ábra';
    spec.filePrefix   = 'V3_Fig02_02_AntiTension_RollMR';
    spec.title        = '3D NR konvergencia, Anti-Tension nulla-átmenet és Roll-MR formálás';
    spec.chapterRef   = 'III. kötet, 2. fejezet — Anti-tension mechanizmus és egyéni roll-MR formálás';
    spec.overview     = [ ...
        'Ez a 3-paneles mélyelemzés a szétválasztott mechanizmus három finom tervezési részletét mutatja be. ' ...
        'Az (a) panel a 3D kényszeregyenletek kvadratikus Newton–Raphson konvergenciáját; a (b) panel a lebegő ' ...
        'roll-elem anti-tension nulla-átmenetét (holtsáv, előfeszítés és szimulációs tanh simítás hatása); ' ...
        'a (c) panel pedig az egyéni roll-MR görbeformálás elasztikus jackingre és dinamikus LLTD-re gyakorolt hatását ábrázolja.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 3];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('k_r',       'Roll-elem merevség, k_r',              'N/mm', 'kr',   20,   120,  50.0, 5,   300, '%.0f', true, ...
            'A lebegő roll-rugó saját lineáris merevsége, amely a (b) panel F_r(x_r) karakterisztikájának meredekségét határozza meg a nulla-átmeneten kívül.', ...
            'Meredekebben emelkedik mind a négy anti-tension erőgörbe a (b) ábrán: nagyobb roll-merevséget ad, csökkentve az előfeszítés relatív ugrását.', ...
            'Laposabb roll-erő görbe: azonos előfeszítés (F_{pre}) relatíve nagyobb kezdeti ugrást okoz egyenesfutás körül.', ...
            'FS decoupled roll-rugó merevsége tipikusan 35–85 N/mm; referencia: 50 N/mm.'); ...
        make_p('d_clear',   'Anti-tension holtsáv, \delta_{clear}', 'mm',   'dCl',  0.0,  1.5,  0.50, 0.0, 3.0, '%.2f', true, ...
            'A nem előfeszített anti-tension csúszó hüvely mechanikai hézaga (deadband) a nulla-átmenet körül.', ...
            'Kiszélesedik a narancs szaggatott görbe vízszintes holtsávja (b): kis kormány- és dőlésszögnél zéró roll-támasz lép fel, „üres” középállást és kopogást okozva.', ...
            '0 mm felé csökkentve eltűnik a holtsáv, a görbe rááll az ideális lineáris sötétkék egyenesre.', ...
            'Gyártási tűréssel a holtsávot < 0.1 mm-en vagy előfeszítéssel 0 mm-en kell tartani; a 0.50 mm a tipikus hibás hézagot illusztrálja.'); ...
        make_p('F_pre',     'Anti-tension előfeszítés, F_{pre}',    'N',    'Fpr',  0,    300,  150,  0,   600, '%.0f', true, ...
            'A kétirányú (kétoldali nyomott) roll-rugó szerelési előfeszítő ereje, amely teljesen kizárja a mechanikai holtsávot.', ...
            'Nő a piros pontozott és a zöld tanh görbe függőleges ugrása x_r = 0-nál (b): nagy kezdeti bekormányzási merevséget ad, de túl nagy F_{pre} darabossá teheti a kis szögű átmenetet.', ...
            'Szelídebb, lineárisabb nulla-átmenet; F_{pre} = 0-nál az előfeszített görbe megegyezik az ideális zéró-hézagú egyenessel.', ...
            'FS anti-tension egységnél jellemzően 80–180 N; referencia: 150 N.'); ...
        make_p('phi_eps',   'Simulink simítási sáv, x_\epsilon',    'mm',   'xEp',  0.05, 0.80, 0.25, 0.01,2.0, '%.2f', false, ...
            'A numerikus szimulációban (Simulink/ODE) a diszkontinuus sign(x_r) helyett használt tanh(x_r/x_\epsilon) regularizációs átmeneti szélesség.', ...
            'Szelídebb, S-alakú lesz a zöld görbe (b): gyorsabb és stabilabb az ODE integrátor, de elkeni a kis elmozdulású valós előfeszítés-lépcsőt.', ...
            'Élesebben közelíti a piros fizikai lépcsőfüggvényt, viszont merevebb (stiff) differenciálegyenletet eredményez a szimulációban.', ...
            'Simulink / Adams futómű-szimulációkban tipikusan 0.10–0.35 mm; referencia: 0.25 mm.'); ...
        make_p('k_jack_mr', 'Roll-MR jacking-formálás, k_{MR}',     'mm/g²','kMR',  0.05, 0.60, 0.18, 0.0, 1.5, '%.2f', true, ...
            'A pozitív \alpha_{MR} roll-MR görbeformálással elérhető negatív (lefelé húzó) elasztikus jacking tényező a (c) ábrán.', ...
            'A zöld \Deltaz_{jack,el} görbe mélyebbre (negatívabbba) süllyed kanyarodáskor: a karosszéria enyhén közelebb húzódik az aszfalthoz, növelve a talajhatást (vigyázva a stall-ra!).', ...
            'Nullához közelítve tiszta, jacking-mentes kanyarodási hasmagasságot kapunk.', ...
            'Finom aero-kompenzációhoz 0.10–0.25 mm/g² (~0.4–1.0 mm süllyedés 2 g-nél); referencia: 0.18 mm/g².'); ...
        make_p('dLLTD_k',   'Fékezési \DeltaLLTD meredekség',       '%/g',  'dLL',  0.5,  4.0,  1.8,  0.0, 8.0, '%.1f', false, ...
            'Az egyéni roll-MR formálás és bólintás összhatásából adódó dinamikus LLTD-eltolódás kanyarodás közbeni fékezésnél (trail-braking) a (c) ábra jobb tengelyén.', ...
            'Meredekebben emelkedik a kék pontozott \DeltaLLTD görbe: erősebb trail-braking alulkormányozottsági/túlkormányozottsági hangolás, de kevésbé állandó kanyaregyensúly.', ...
            'Állandóbb LLTD fékezés és kanyarodás kombinációjában is, kiszámíthatóbb pilótaérzettel.', ...
            'FS trail-braking stabilitáshoz általában 1.0–2.5 %/g; referencia: 1.8 %/g.') ...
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

function r = eval_v322(p)
    r.iter   = 0:5;
    r.res_nr = [1.2e-1, 4.5e-3, 1.8e-5, 2.4e-10, 1.1e-15, 1.1e-15];

    r.xr      = linspace(-3, 3, 400);
    r.F_ideal = p.k_r * r.xr;
    r.F_dead  = p.k_r * sign(r.xr) .* max(0, abs(r.xr) - p.d_clear);
    r.F_pre   = sign(r.xr) .* (p.F_pre + p.k_r * abs(r.xr));
    r.F_tanh  = tanh(r.xr / p.phi_eps) .* (p.F_pre + p.k_r * abs(r.xr));

    r.ay        = linspace(0, 2.2, 150);
    r.dz_pos    = -p.k_jack_mr * r.ay.^2;
    r.dz_neg    = +(2.33 * p.k_jack_mr) * r.ay.^2;
    r.dLLTD_pos = p.dLLTD_k * r.ay;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2); ax3 = axList(3);
    hold(ax1, 'on'); hold(ax2, 'on'); hold(ax3, 'on');

    live = eval_v322(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_v322(ov.params);
        plot(ax2, r.xr, r.F_tanh, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        yyaxis(ax3, 'left');
        plot(ax3, r.ay, r.dz_pos, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % (a) 3D NR convergence
    semilogy(ax1, live.iter, live.res_nr, '-o', 'Color', S.navy, 'MarkerFaceColor', S.blue, 'LineWidth', 2.2, ...
        'DisplayName', 'Newton–Raphson maradék');
    yline(ax1, 1e-10, '--', 'Color', S.red, 'LineWidth', 1.4, 'DisplayName', 'Küszöb (10^{-10})');
    set(ax1, 'YScale', 'log');
    xlabel(ax1, 'Iterációszám, k [-]', 'FontWeight', 'bold');
    ylabel(ax1, '|f(\phi_{bc})| [m²]', 'FontWeight', 'bold');
    title(ax1, 'a) 3D Newton–Raphson konvergencia', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0 5]); ylim(ax1, [1e-16 1]);
    legend(ax1, 'Location', 'southwest', 'FontSize', 7.8);

    % (b) Anti-tension zero crossing
    plot(ax2, live.xr, live.F_ideal, '-',  'Color', S.navy,  'LineWidth', 1.8, 'DisplayName', 'Ideális zéró-hézag');
    plot(ax2, live.xr, live.F_dead,  '--', 'Color', S.amber, 'LineWidth', 1.9, 'DisplayName', sprintf('Holtsáv (%.2f mm)', p.d_clear));
    plot(ax2, live.xr, live.F_pre,   ':',  'Color', S.red,   'LineWidth', 1.9, 'DisplayName', sprintf('Előfeszítés (%.0f N)', p.F_pre));
    plot(ax2, live.xr, live.F_tanh,  '-',  'Color', S.green, 'LineWidth', 2.2, 'DisplayName', sprintf('Simulink tanh (x_\\epsilon=%.2f)', p.phi_eps));
    xlabel(ax2, 'Roll-elem elmozdulás, x_r [mm]', 'FontWeight', 'bold');
    ylabel(ax2, 'Roll-erő, F_r [N]', 'FontWeight', 'bold');
    title(ax2, 'b) Anti-tension nulla-átmenet', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [-3 3]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.5);

    % (c) Roll-MR shaping
    yyaxis(ax3, 'left');
    plot(ax3, live.ay, live.dz_pos, '-',  'Color', S.green, 'LineWidth', 2.2, 'DisplayName', '\Deltaz_{jack,el} (\alpha_{MR}>0)');
    plot(ax3, live.ay, live.dz_neg, '--', 'Color', S.red,   'LineWidth', 2.0, 'DisplayName', '\Deltaz_{jack,el} (\alpha_{MR}<0)');
    ylabel(ax3, 'Elasztikus jacking, \Deltaz_{jack,el} [mm]', 'Color', S.slate, 'FontWeight', 'bold');
    ax3.YColor = S.slate;
    yyaxis(ax3, 'right');
    plot(ax3, live.ay, live.dLLTD_pos, ':', 'Color', S.blue, 'LineWidth', 2.1, 'DisplayName', '\DeltaLLTD fékezéskor [%]');
    ylabel(ax3, 'Dinamikus \DeltaLLTD [%]', 'Color', S.blue, 'FontWeight', 'bold');
    ax3.YColor = S.blue;
    xlabel(ax3, 'Oldalgyorsulás, a_y [g]', 'FontWeight', 'bold');
    title(ax3, 'c) Egyéni roll-MR formálás hatása', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax3, 'Location', 'northwest', 'FontSize', 7.4);
end
