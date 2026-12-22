function varargout = V1_Fig03_01_LoadTransfer_StepResponse(varargin)
%V1_FIG03_01_LOADTRANSFER_STEPRESPONSE  Interaktív 3 terhelésátadási út és lépcsős bekormányzási válasz.
%   I. kötet, 3. fejezet (fig_3_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 3.1. ábra';
    spec.filePrefix   = 'V1_Fig03_01_LoadTransfer_Step';
    spec.title        = 'Oldalirányú terhelésátadás 3 útja és időbeli felfutása';
    spec.chapterRef   = 'I. kötet, 3. fejezet — Oldalirányú terhelésátadás és tranziens válasz';
    spec.overview     = [ ...
        'Ez az ábra az oldalirányú terhelésátadás három fizikai útját — a rugózatlan (NSM), a geometriai ' ...
        '(lengőkarokon át ható RC) és az elasztikus (rugókon, ARB-n és csillapítókon át ható) komponenseket — ' ...
        'elemzi. A bal oldali (a) panel a Roll Center magasság (h_{RC}) hatását mutatja a geometriai és elasztikus ' ...
        'részarányra, a jobb oldali (b) panel pedig lépcsős bekormányzásra adott időbeli felfutást ábrázolja: ' ...
        'az NSM és a geometriai komponens azonnal megjelenik, míg az elasztikus rész a roll-dinamikán (f_{roll}, \zeta_r) keresztül fut fel.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('f_roll',    'Roll sajátfrekvencia, f_{roll}',     'Hz',  'fR',   3.0,  12.0, 6.94, 1.0,  25.0, '%.2f', true, ...
            'A rugózott tömeg roll-tengely körüli sajátfrekvenciája (f_{roll} = (1/2\pi)\sqrt{K_{\phi,tot}/I_{xx,RA}}), amely az elasztikus terhelésátadás felfutási sebességét szabja meg.', ...
            'Rövidül a (b) ábrán a piros \DeltaF_z(t) görbe felfutási és beállási ideje, élesebbé és közvetlenebbé téve a bekormányzási reakciót szlalomban.', ...
            'Lassul az elasztikus terhelésátadás felépülése, „lomhább”, késleltetett roll-választ okozva gyors irányváltásoknál.', ...
            'FS autókban tipikusan 5.0–9.0 Hz (merev aero-platformnál akár 8–10 Hz); referencia: 6.94 Hz.'); ...
        make_p('zeta_roll', 'Roll csillapítási tényező, \zeta_r', '-',   'zr',   0.20, 1.40, 0.65, 0.05, 2.50, '%.2f', true, ...
            'A dőlési szabadságfok dimenzió nélküli relatív csillapítása, amely meghatározza a lépcsős terhelésátadási válasz túllövését és csillapodási karakterét.', ...
            'Csökken a túllövés a (b) ábrán, és a csillapító kezdeti erőimpulzusa gyorsítja az azonnali terhelésátadás-érzetet; \zeta_r > 1 felett azonban elnyúlik a 100%-os beállás.', ...
            'Jelentős túllövés (>100%) és csillapodó lengés jelenik meg a \DeltaF_z(t) görbén, ami kanyarbejáraton instabil, „bizonytalan” far- vagy orrviselkedést okozhat.', ...
            'Kanyarbejárati stabilitás és gyors beállás kompromisszumaként tipikusan \zeta_r = 0.55–0.85; referencia: 0.65.'); ...
        make_p('h_RC',      'Roll Center magasság, h_{RC}',       'mm',  'hRC',  0,    120,  46.0,-50,   200,  '%.1f', true, ...
            'A futómű pillanatnyi elölnézeti dőlési középpontjának (Roll Center) magassága a talajtól, amely a lengőkarokon át közvetlenül (rugózás nélkül) átadott geometriai terhelésátadás arányát szabja meg.', ...
            'Nő a kék geometriai hányad (a) és a (b) ábra t = 30 ms-nál jelentkező azonnali lépcsője (gyorsabb kezdeti reakció, kisebb vázdőlés), de nő a jacking-erő és csökken az ARB-vel hangolható elasztikus részarány.', ...
            'Csökken a geometriai hányad és a jacking, több terhelésátadás megy a rugókon/ARB-n át (jobban hangolható LLTD), viszont nő a roll-erőkar (h_{SM} - h_{RC}) és a dőlési szög.', ...
            'FS első tengelyen tipikusan 20–55 mm, hátsó tengelyen 35–75 mm; referencia: 46.0 mm.'); ...
        make_p('h_SM',      'Rugózott CG magasság, h_{SM}',       'mm',  'hSM',  230,  360,  290,  150,  500,  '%.0f', true, ...
            'A rugózott tömeg (váz, akkumulátor, pilóta, hajtáslánc) súlypontjának magassága a talajtól, amely a h_{RC}/h_{SM} arányon keresztül osztja szét a geometriai és elasztikus utat.', ...
            'Adott h_{RC} mellett csökken a geometriai hányad (h_{RC}/h_{SM}) és nő az elasztikus (rugó/ARB) részarány, miközben nő a vázat döntő nyomaték.', ...
            'Adott h_{RC} mellett nő a geometriai hányad aránya, és kisebb roll-nyomaték terheli a rugókat és a stabilizátort.', ...
            'FS autókban jellemzően 260–315 mm (kissé magasabb, mint az össz-h_{CG}, mivel a nehéz kerekek lejjebb vannak); referencia: 290 mm.'); ...
        make_p('g_nsm_pct', 'Rugózatlan (NSM) hányad, g_{NSM}',   '%',   'nsm',  4,    20,   10.0, 0,    35,   '%.1f', false, ...
            'A négy sarok rugózatlan tömegéből származó oldalirányú terhelésátadás százalékos részaránya a teljes terhelésátadásból; ez az út a felfüggesztést megkerülve azonnal hat.', ...
            'Felfelé tolódik a zöld NSM vonal (a) és a (b) ábra alsó azonnali lépcsője, arányosan csökkentve a rugókkal/ARB-vel befolyásolható elasztikus tartományt.', ...
            'Kisebb lesz a hangolhatatlan NSM hányad (könnyebb kerekek/agymotorok), így nagyobb arányban szabályozható a kanyaregyensúly a futóművön keresztül.', ...
            'FS autókban tipikusan 7–14% (agymotoros 4WD esetén a felső sávban); referencia: 10.0%.') ...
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

function res = eval_step(p)
    res.t = linspace(0, 0.35, 350);
    t0 = 0.03;
    t_s = max(res.t - t0, 0);
    wn = 2 * pi * p.f_roll;
    z  = p.zeta_roll;

    if abs(z - 1.0) < 1e-4
        step_elas = 1 - exp(-wn * t_s) .* (1 - wn * t_s);
    elseif z < 1.0
        wd = wn * sqrt(1 - z^2);
        step_elas = 1 - exp(-z * wn * t_s) .* (cos(wd * t_s) - (z / sqrt(1 - z^2)) * sin(wd * t_s));
    else
        r1 = wn * (-z + sqrt(z^2 - 1));
        r2 = wn * (-z - sqrt(z^2 - 1));
        step_elas = 1 + (r2 * exp(r1 * t_s) - r1 * exp(r2 * t_s)) / (r1 - r2) ...
                      + 2 * z * wn * (exp(r1 * t_s) - exp(r2 * t_s)) / (r1 - r2);
    end
    step_elas(res.t < t0) = 0;

    res.g_nsm = p.g_nsm_pct / 100;
    rem = max(0, 1 - res.g_nsm);
    geo_ratio = max(0, min(0.95, p.h_RC / max(p.h_SM, 1)));
    res.g_geo = rem * geo_ratio;
    res.g_ela = rem * (1 - geo_ratio);

    res.y_nsm = res.g_nsm * (res.t >= t0) * 100;
    res.y_geo = (res.g_nsm + res.g_geo) * (res.t >= t0) * 100;
    res.y_tot = (res.g_nsm * (res.t >= t0) + res.g_geo * (res.t >= t0) + res.g_ela * step_elas) * 100;

    res.hRC_vec = linspace(0, 120, 150);
    res.geo_curve = rem * max(0, min(0.95, res.hRC_vec / max(p.h_SM, 1))) * 100;
    res.ela_curve = (rem * 100) - res.geo_curve;
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_step(p);

    % Overlays
    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_step(ov.params);
        plot(ax1, r.hRC_vec, r.geo_curve, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
        plot(ax2, r.t * 1000, r.y_tot, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.8, 'DisplayName', ov.tag);
    end

    % Subplot (a): Static 3-path share vs h_RC
    plot(ax1, live.hRC_vec, live.geo_curve, '-', 'Color', S.blue, 'LineWidth', 2.3, ...
        'DisplayName', 'Geometriai (RC) hányad [%]');
    plot(ax1, live.hRC_vec, live.ela_curve, '--', 'Color', S.red, 'LineWidth', 2.2, ...
        'DisplayName', 'Elasztikus (rugó/ARB) hányad [%]');
    yline(ax1, live.g_nsm * 100, ':', 'Color', S.green, 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Rugózatlan (NSM) = %.1f%%', live.g_nsm*100));
    xline(ax1, p.h_RC, '-.', 'Color', S.navy, 'LineWidth', 1.4, 'HandleVisibility', 'off');
    plot(ax1, p.h_RC, live.g_geo*100, 'o', 'MarkerFaceColor', S.blue, 'MarkerEdgeColor', 'w', 'MarkerSize', 7.5, 'HandleVisibility', 'off');
    plot(ax1, p.h_RC, live.g_ela*100, 's', 'MarkerFaceColor', S.red,  'MarkerEdgeColor', 'w', 'MarkerSize', 7.5, 'HandleVisibility', 'off');
    xlabel(ax1, 'Roll Center magasság, h_{RC} [mm]', 'FontWeight', 'bold');
    ylabel(ax1, 'Terhelésátadási részarány [%]', 'FontWeight', 'bold');
    title(ax1, sprintf('a) 3 terhelésátadási út megoszlása (h_{SM}=%.0f mm)', p.h_SM), 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax1, [0 100]);
    legend(ax1, 'Location', 'east', 'FontSize', 8.0);

    % Subplot (b): Time-domain step response
    plot(ax2, live.t*1000, live.y_nsm, ':', 'Color', S.green, 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Rugózatlan (%.0f%%, azonnali)', live.g_nsm*100));
    plot(ax2, live.t*1000, live.y_geo, '--', 'Color', S.blue, 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Geometriai + NSM (%.0f%%, azonnali)', (live.g_nsm+live.g_geo)*100));
    plot(ax2, live.t*1000, live.y_tot, '-', 'Color', S.red, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális teljes \\DeltaF_z(t) (f_r=%.1f Hz, \\zeta=%.2f)', p.f_roll, p.zeta_roll));
    yline(ax2, 100, ':', 'Color', S.slate, 'HandleVisibility', 'off');
    xlabel(ax2, 'Idő, t [ms]', 'FontWeight', 'bold');
    ylabel(ax2, 'Normalizált terhelésátadás [%]', 'FontWeight', 'bold');
    title(ax2, 'b) Időbeli felfutás lépcsős bekormányzáskor', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 320]); ylim(ax2, [0 max(118, ceil(max(live.y_tot)/5)*5 + 5)]);
    legend(ax2, 'Location', 'southeast', 'FontSize', 8.0);
end
