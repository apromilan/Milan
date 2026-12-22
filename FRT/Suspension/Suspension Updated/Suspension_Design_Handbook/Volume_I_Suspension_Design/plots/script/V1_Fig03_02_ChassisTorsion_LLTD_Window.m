function varargout = V1_Fig03_02_ChassisTorsion_LLTD_Window(varargin)
%V1_FIG03_02_CHASSISTORSION_LLTD_WINDOW  Interaktív váz torziós merevség (K_ch) és LLTD ablak.
%   I. kötet, 3. fejezet (fig_3_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 3.2. ábra';
    spec.filePrefix   = 'V1_Fig03_02_ChassisTorsion_LLTD';
    spec.title        = 'Váz torziós merevség (K_{ch}) és LLTD hangolási ablak';
    spec.chapterRef   = 'I. kötet, 3. fejezet — Váz torziós merevség és LLTD hangolhatóság';
    spec.overview     = [ ...
        'Ez az ábra egy 2-csomópontos torziós vázmodell segítségével mutatja meg, hogyan korlátozza a váz ' ...
        'torziós merevsége (K_{ch}) a stabilizátorral (ARB) elérhető oldalirányú terhelésátadási (LLTD) ' ...
        'hangolási tartományt. A bal oldali (a) panel a kemény első és kemény hátsó ARB közötti elérhető LLTD ' ...
        'sávot ábrázolja K_{ch} függvényében; a jobb oldali (b) panel pedig a megmaradó hangolási hatásfokot ' ...
        'számszerűsíti, megmutatva a 90%-os hatásfokhoz szükséges K_{ch}/K_{\phi,tot} arányt.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Ktot',      'Összes roll-merevség, K_{\phi,tot}', 'Nm/°', 'Ktot', 600,  2200, 1250, 200, 5000, '%.0f', true, ...
            'Az első és hátsó tengely együttes futómű-oldali roll-merevsége (K_{\phi,F} + K_{\phi,R}), amelyhez a váz torziós merevsége sorosan csatlakozik.', ...
            'Adott vázmerevség (K_{ch,ref}) mellett csökken a K_{ch}/K_{\phi,tot} arány, ezért a (b) görbe jobbra tolódik és romlik a megmaradó ARB-hangolási hatásfok (szűkül az LLTD ablak).', ...
            'Nő a K_{ch}/K_{\phi,tot} arány, így a váz relatíve merevebbé válik a futóműhöz képest, és nagyobb százalékban megmarad a tervezett LLTD hangolási sáv.', ...
            'FS autók összes futómű roll-merevsége tipikusan 800–1800 Nm/°; referencia: 1250 Nm/°.'); ...
        make_p('wF_pct',    'Első tömegeloszlás, w_F',            '%',    'wF',   40,   60,   50.0, 25,  75,   '%.1f', true, ...
            'A jármű teljes statikus súlyának az első tengelyre eső százalékos hányada (b / L), amely a két tengelyre jutó külső roll-nyomaték megoszlását határozza meg.', ...
            'Alacsony K_{ch} esetén (lágy váz) a két görbe összezsugorodási pontja felfelé tolódik w_F irányába, mert csavarodó váz mellett mindkét tengely a saját tömegrészét hordozza.', ...
            'Alacsony K_{ch} mellett lefelé tolódik az LLTD aszimptota (hátsó túlsúlyú autó több terhelésátadást visz hátul, ha a váz elcsavarodik).', ...
            'FS autókban tipikusan 45–52% (RWD-nél 45–48%, 4WD-nél 48–51%); referencia: 50.0%.'); ...
        make_p('lltd_hi',   'Merev vázas felső ARB cél',          '%',    'hi',   55,   85,   70.0, 51,  95,   '%.0f', true, ...
            'Az elméletileg végtelenül merev váz mellett kemény első ARB-vel megcélzott felső elasztikus LLTD érték (a kemény hátsó ARB szimmetrikusan 100% - hi értéket céloz).', ...
            'Szélesedik az (a) panel kék hangolási sávja (nagyobb elméleti ARB-tartomány), miközben a (b) panel relatív hatásfok-görbéje a váz-csavarodás fizikai arányát követi.', ...
            'Keskenyebb elméleti LLTD hangolási tartományt vizsgálunk (kisebb ARB-állíthatóság).', ...
            'FS teszteléshez ideális a 35–65% vagy 30–70% közötti elasztikus LLTD hangolási ablak; referencia: 70% (30/70 – 70/30).'); ...
        make_p('K_ch_ref',  'Csapat váz merevsége, K_{ch,ref}',   'Nm/°', 'Kch',  500,  8000, 3500, 100, 25000,'%.0f', true, ...
            'A saját váz (csőváz vagy karbon monocoque) mért vagy VEM-mel számított torziós merevsége az első és hátsó bekötési síkok között.', ...
            'A zöld jelölővonal és munkapont jobbra-felfelé mozdul a (b) görbén, egyre közelebb kerülve a 90–95%-os hangolási hatásfokhoz (kiszámítható ARB-reakció).', ...
            'A munkapont balra-lefelé csúszik: 1500 Nm/° alatt a váz elnyeli az ARB-állítások jelentős részét, az autó kiszámíthatatlanul reagál a hangolásra.', ...
            'Acél csőváz: 1200–2500 Nm/°; karbon monocoque: 3000–6000+ Nm/°; cél: K_{ch} \geq 3–5 \cdot K_{\phi,tot} (referencia: 3500 Nm/°).') ...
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

function r = eval_torsion(p)
    r.Kch = logspace(2.2, 4.3, 200);
    wF = p.wF_pct / 100;
    f_hi = p.lltd_hi / 100;
    f_lo = 1 - f_hi;
    r.lltd_hi = zeros(size(r.Kch));
    r.lltd_lo = zeros(size(r.Kch));
    r.auth    = zeros(size(r.Kch));
    for i = 1:numel(r.Kch)
        kc = r.Kch(i);
        Kf1 = f_hi * p.Ktot; Kr1 = (1 - f_hi) * p.Ktot;
        ph1 = [Kf1 + kc, -kc; -kc, Kr1 + kc] \ [wF; 1 - wF];
        r.lltd_hi(i) = (Kf1 * ph1(1)) / (Kf1 * ph1(1) + Kr1 * ph1(2)) * 100;

        Kf2 = f_lo * p.Ktot; Kr2 = (1 - f_lo) * p.Ktot;
        ph2 = [Kf2 + kc, -kc; -kc, Kr2 + kc] \ [wF; 1 - wF];
        r.lltd_lo(i) = (Kf2 * ph2(1)) / (Kf2 * ph2(1) + Kr2 * ph2(2)) * 100;

        span_rig = (f_hi - f_lo) * 100;
        r.auth(i) = (r.lltd_hi(i) - r.lltd_lo(i)) / max(span_rig, 1e-6) * 100;
    end
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_torsion(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_torsion(ov.params);
        plot(ax1, r.Kch, r.lltd_hi, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
        plot(ax1, r.Kch, r.lltd_lo, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'HandleVisibility', 'off');
        plot(ax2, r.Kch, r.auth,    ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % Subplot (a): Achievable elastic LLTD window vs K_ch
    fill(ax1, [live.Kch fliplr(live.Kch)], [live.lltd_hi fliplr(live.lltd_lo)], S.blue, ...
        'FaceAlpha', 0.15, 'EdgeColor', 'none', 'DisplayName', 'Elérhető LLTD hangolási sáv');
    plot(ax1, live.Kch, live.lltd_hi, '-', 'Color', S.navy, 'LineWidth', 2.2, ...
        'DisplayName', sprintf('Kemény első ARB (%.0f/%.0f merev)', p.lltd_hi, 100-p.lltd_hi));
    plot(ax1, live.Kch, live.lltd_lo, '-', 'Color', S.red,  'LineWidth', 2.2, ...
        'DisplayName', sprintf('Kemény hátsó ARB (%.0f/%.0f merev)', 100-p.lltd_hi, p.lltd_hi));
    xline(ax1, p.K_ch_ref, '--', 'Color', S.green, 'LineWidth', 1.8, ...
        'DisplayName', sprintf('Váz K_{ch} = %.0f Nm/°', p.K_ch_ref));
    set(ax1, 'XScale', 'log');
    xlabel(ax1, 'Váz torziós merevsége, K_{ch} [Nm/°]', 'FontWeight', 'bold');
    ylabel(ax1, 'Elasztikus LLTD (első tengely) [%]', 'FontWeight', 'bold');
    title(ax1, 'a) LLTD hangolhatósági ablak vs. vázmerevség', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax1, [15 85]);
    legend(ax1, 'Location', 'southoutside', 'NumColumns', 2, 'FontSize', 8.0);

    % Subplot (b): Tuning authority retention (%) vs K_ch
    plot(ax2, live.Kch, live.auth, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', 'Aktuális ARB-hangolási hatásfok [%]');
    auth_ref = interp1(live.Kch, live.auth, p.K_ch_ref, 'linear', 'extrap');
    plot(ax2, p.K_ch_ref, auth_ref, 'o', 'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'MarkerSize', 8.5, ...
        'DisplayName', sprintf('K_{ch}=%.0f Nm/° → %.1f%% (K_{ch}/K_{tot}=%.1f×)', ...
        p.K_ch_ref, auth_ref, p.K_ch_ref/p.Ktot));
    yline(ax2, 90, ':', 'Color', S.amber, 'LineWidth', 1.4, 'DisplayName', '90% hatásfok cél');
    set(ax2, 'XScale', 'log');
    xlabel(ax2, 'Váz torziós merevsége, K_{ch} [Nm/°]', 'FontWeight', 'bold');
    ylabel(ax2, 'Megmaradó LLTD hangolási tartomány [%]', 'FontWeight', 'bold');
    title(ax2, 'b) Torziós merevség hatásfoka (2-csomópontos modell)', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [30 102]);
    legend(ax2, 'Location', 'southeast', 'FontSize', 8.2);
end
