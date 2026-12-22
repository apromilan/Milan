function varargout = V3_Fig05_02_WarpResonance_CurbImpact(varargin)
%V3_FIG05_02_WARPRESONANCE_CURBIMPACT  Interaktív Warp rezonancia és egykerekes kerékvető-ütés.
%   III. kötet, 5. fejezet (fig_v3_5_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V3 — 5.2. ábra';
    spec.filePrefix   = 'V3_Fig05_02_WarpRes_CurbImpact';
    spec.title        = 'Warp rezonancia |G_{Fz,warp}(f)| és egykerekes kerékvető-ütés';
    spec.chapterRef   = 'III. kötet, 5. fejezet — Warp módus rezonanciája és rotációs warp-damper';
    spec.overview     = [ ...
        'Ez az ábra a teljesen szétválasztott (K_{warp} \approx 0) hidraulikus vagy mechanikus rendszerek ' ...
        'jellegzetes veszélyét, a csillapítatlan warp (átlós csavarodási) rezonanciát vizsgálja. A bal oldali ' ...
        '(a) panel a warp-módusú dinamikus kerékterhelés-átviteli függvényt |G_{Fz,warp}(f)| mutatja csillapítás ' ...
        'nélkül (\zeta = 0.07) és rotációs warp-damperrel (\zeta_{warp}); a jobb oldali (b) panel pedig az ' ...
        'egykerekes kerékvető-ütés utáni F_z(t) lecsengést ábrázolja, megmutatva a kerék-elemelkedés elkerülését.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('f_warp',    'FS warp sajátfrekvencia, f_{warp}', 'Hz', 'fw',  10.0, 25.0, 17.5, 5.0, 40.0, '%.1f', true, ...
            'A rugózatlan tömegek és gumiabroncsok által meghatározott átlós warp-módus sajátfrekvenciája (K_{warp} \approx 0 esetén f_{warp} \approx (1/2\pi)\sqrt{K_{tire}/m_u}).', ...
            'A rezonanciacsúcs jobbra (magasabb frekvenciára) tolódik az (a) ábrán (könnyebb NSM vagy merevebb gumi), és sűrűbb, gyorsabban lecsengő lengést ad a (b) ábrán.', ...
            'A rezonancia közelebb kerül az alacsonyabb frekvenciás, nagyobb energiájú útfelületi gerjesztésekhez (hasonlóan a sárga ~10 Hz-es sportautó referenciához).', ...
            'FS autókban tipikusan 15–20 Hz; referencia: 17.5 Hz.'); ...
        make_p('zeta_warp', 'Warp-damper csillapítás, \zeta_{warp}','-','zw', 0.05, 0.75, 0.30, 0.02,1.50, '%.2f', true, ...
            'A dedikált rotációs warp-damper vagy hidraulikus warp-fojtás által biztosított relatív csillapítási tényező a warp módusban.', ...
            'Drasztikusan letöri a zöld rezonanciacsúcsot az (a) ábrán (7×-es csúcs helyett ~1.7×), és a (b) ábrán 2–3 félperióduson belül elcsendesíti a kerékvető-ütés okozta F_z(t) ingadozást.', ...
            '0.07–0.10 alá csökkentve a zöld görbe visszaugrik a piros csillapítatlan csúcsra, elhúzódó kerék-pattogást okozva kerékvető után.', ...
            'Optimális rotációs warp-damper cél: \zeta_{warp} = 0.25–0.40 (elég a rezonancia letörésére, de még nem keményíti fel a warp-ot); referencia: 0.30.'); ...
        make_p('F_0',       'Statikus sarokterhelés, F_0',       'N',  'F0',  400,  1100, 700,  200, 2000, '%.0f', false, ...
            'A kerék normálterhelésének egyensúlyi középértéke a kerékvető-ütés pillanatában (statikus súly + aero \pm kanyarodási átterhelődés).', ...
            'A (b) panel mindkét F_z(t) görbéje felfelé tolódik: nagyobb a biztonsági tartalék az F_z = 0 N kerék-elemelkedési határ fölött.', ...
            'Alacsonyabb F_0 esetén (pl. kanyar belső kerekén) a piros csillapítatlan lengés könnyen 0 N alá zuhan (kerék-elemelkedés és tapadásvesztés).', ...
            'FS statikus/aero sarokterhelés tipikusan 600–900 N; referencia: 700 N.'); ...
        make_p('F_imp',     'Kerékvető ütés-amplitúdó, F_{imp}', 'N',  'Fim', 200,  900,  520,  50,  1800, '%.0f', true, ...
            'Az egykerekes kerékvető-ütés által keltett kezdeti dinamikus kerékterhelés-amplitúdó a (b) ábrán.', ...
            'Nagyobb kezdeti F_z(t) lengés-amplitúdót okoz: csillapítás nélkül (piros) a negatív félperiódus elérheti a 0 N-os elemelkedést, míg warp-damperrel (zöld) a második lengés már töredéke.', ...
            'Kisebb kerékvető-ütésnél mérséklődik az F_z-ingadozás.', ...
            'FS rázóköveken tipikusan 350–650 N dinamikus csúcsimpulzus; referencia: 520 N.') ...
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

function r = eval_v352(p)
    r.f = linspace(1, 30, 500);
    H_fn = @(f0, z) 1 ./ sqrt((1 - (r.f/f0).^2).^2 + (2*z*(r.f/f0)).^2);
    r.G_car = H_fn(10.2, 0.06);
    r.G_u   = H_fn(p.f_warp, 0.07);
    r.G_d   = H_fn(p.f_warp, p.zeta_warp);

    r.t    = linspace(0, 0.45, 500);
    w_fs   = 2 * pi * p.f_warp;
    r.Fz_u = p.F_0 + p.F_imp * exp(-0.07 * w_fs * r.t) .* sin(w_fs * r.t);
    r.Fz_d = p.F_0 + p.F_imp * exp(-p.zeta_warp * w_fs * r.t) .* sin(w_fs * r.t);
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_v352(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_v352(ov.params);
        plot(ax1, r.f,     r.G_d,  ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.t*1e3, r.Fz_d, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % (a) Warp FRF
    plot(ax1, live.f, live.G_car, ':', 'Color', S.amber, 'LineWidth', 1.7, 'DisplayName', 'Ref: Sportautó (~10 Hz, \zeta=0.06)');
    plot(ax1, live.f, live.G_u,   '-', 'Color', S.red,   'LineWidth', 2.0, ...
        'DisplayName', sprintf('Csillapítatlan FS (%.1f Hz, \\zeta=0.07)', p.f_warp));
    plot(ax1, live.f, live.G_d,   '-', 'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális warp-damper (\\zeta_{warp}=%.2f)', p.zeta_warp));
    xlabel(ax1, 'Frekvencia, f [Hz]', 'FontWeight', 'bold');
    ylabel(ax1, 'Normalizált |G_{Fz,warp}(f)| [-]', 'FontWeight', 'bold');
    title(ax1, 'a) Warp-módusú kerékterhelés-átviteli függvény', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [1 30]); ylim(ax1, [0 9.5]);
    legend(ax1, 'Location', 'northeast', 'FontSize', 7.6);

    % (b) Curb impact F_z(t) decay
    plot(ax2, live.t*1e3, live.Fz_u, '--', 'Color', S.red,   'LineWidth', 1.9, 'DisplayName', 'Warp-damper nélkül (\zeta=0.07)');
    plot(ax2, live.t*1e3, live.Fz_d, '-',  'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális warp-damperrel (\\zeta=%.2f)', p.zeta_warp));
    yline(ax2, p.F_0, ':', 'Color', S.slate, 'LineWidth', 1.2, 'HandleVisibility', 'off');
    yline(ax2, 0,     '-', 'Color', S.navy,  'LineWidth', 1.2, 'DisplayName', 'Kerék-elemelkedés (F_z = 0 N)');
    xlabel(ax2, 'Idő a kerékvető-ütés után, t [ms]', 'FontWeight', 'bold');
    ylabel(ax2, 'Kerék normálerő, F_z(t) [N]', 'FontWeight', 'bold');
    title(ax2, 'b) Egykerekes kerékvető-ütés F_z(t) lecsengése', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 400]); ylim(ax2, [min(-50, min(live.Fz_u)-50), max(1300, max(live.Fz_u)+100)]);
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.6);
end
