function varargout = V3_Fig03_02_Castigliano_Compliance(varargin)
%V3_FIG03_02_CASTIGLIANO_COMPLIANCE  Interaktív Castigliano Compliance Budget és K_r,eff(k_att).
%   III. kötet, 3. fejezet (fig_v3_3_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V3 — 3.2. ábra';
    spec.filePrefix   = 'V3_Fig03_02_Castigliano_Compliance';
    spec.title        = 'Castigliano Compliance Budget: K_{r,eff}(k_{att}) és veszteség-megoszlás';
    spec.chapterRef   = 'III. kötet, 3. fejezet — Castigliano szerkezeti compliance-érzékenység';
    spec.overview     = [ ...
        'Ez az ábra Castigliano-tételen alapuló zárt alakú soros rugalmassági modellel mutatja meg, hogyan ' ...
        'csökkenti a monocoque himbakar-bekötés (pivot-tartó) véges merevsége (k_{att}) a tényleges kerékszintű ' ...
        'ride merevséget (K_{r,eff}). A bal oldali (a) panel logaritmikus skálán mutatja a ride-rate megtartást ' ...
        'és a százalékos veszteséget az erőáttétel (t_j) függvényében; a jobb oldali (b) panel pedig a rugalmassági ' ...
        'veszteség komponensek közötti megoszlását (91.2% pivot-tartó dominancia) ábrázolja.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('Kr_nom',      'Névleges ride-rate, K_{r,nom}',       'N/mm', 'Kr',   15.0, 50.0,  25.1, 5,   150,  '%.1f', true, ...
            'A végtelenül merev vázbekötés mellett számított elméleti ride merevség (soros főrugó + gumiabroncs).', ...
            'Felfelé tolódik a sötétkék K_{r,eff} görbe, de a piros százalékos veszteség-görbe is megemelkedik (merevebb futóműhöz még merevebb bekötés kell ugyanannak a 2%-os tűrésnek a tartásához).', ...
            'Kisebb lesz a relatív szerkezeti veszteség adott k_{att} bekötési merevség mellett.', ...
            'Peixoto (2026) FS első tengely referencia: 25.1 N/mm.'); ...
        make_p('t_j',         'Castigliano erőáttétel, t_j',         '-',    'tj',   1.50, 6.50,  3.96, 0.5, 12.0, '%.2f', true, ...
            'A kerékerő és a himbakar pivot-csapján ébredő reakcióerő közötti erőáttétel (k_{eff,wheel} = k_{att} / t_j^2); a négyzetes megjelenés miatt rendkívül érzékeny paraméter!', ...
            'Négyzetesen csökken a kerékre redukált bekötési merevség, így a piros veszteség-görbe erősen jobbra-felfelé tolódik (sokkal merevebb monocoque-betét kell a <2% veszteséghez).', ...
            'Kedvezőbb pushrod/himbakar-szöggel csökkentve t_j-t drasztikusan javul a compliance budget anélkül, hogy több karbont kellene a vázba laminálni.', ...
            'Tipikus decoupled himbakar-geometriánál t_j = 2.5–4.5; Peixoto (2026) referencia: 3.96.'); ...
        make_p('k_att_req',   'Vázbekötés merevsége, k_{att,cél}',   'N/mm', 'kAtt', 2000, 45000, 19400,200, 1e5,  '%.0f', true, ...
            'A monocoque himbakar-pivot tartó VEM-mel számított vagy mért lokális szerkezeti merevsége (zöld függőleges referencia-vonal az (a) ábrán).', ...
            'A zöld jelölővonal jobbra mozdul a <1–2% veszteségű tartományba, garantálva, hogy a valós autó merevsége egyezzen a szimulációval.', ...
            '10 000 N/mm alatt a veszteség gyorsan 4–10% fölé ugrik, ami szétválasztott rendszereknél rontja a heave/roll pontosságot.', ...
            'Peixoto (2026) követelmény (<2% veszteséghez): k_{att} \geq 19 400 N/mm.'); ...
        make_p('pivot_share', 'Pivot-tartó részesedése a budgetből', '%',    'piv',  50.0, 96.0,  91.2, 20,  98,   '%.1f', false, ...
            'A monocoque pivot-tartó aránya a teljes kerékút-rugalmassági veszteségből a (b) oszlopdiagramon (a maradék a bellcrank, pushrod, betét és lengőkar-bekötés között oszlik meg).', ...
            'Tovább erősödik a piros pivot-tartó oszlop dominanciája, jelezve, hogy a merevítést kizárólag a váz-csomópontnál érdemes elvégezni.', ...
            'Kiegyenlítettebb lesz a compliance-eloszlás (pl. jól megerősített monocoque pivot-tartó után a bellcrank és pushrod válik láthatóbbá).', ...
            'Peixoto (2026) VEM-elemzés: 91.2% pivot-tartó, 4.1% bellcrank, 2.3% pushrod, 1.4% betét, 1.0% lengőkar.') ...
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

function r = eval_v332(p)
    r.k_att    = logspace(2, 5, 250);
    Ke_wheel   = r.k_att / (p.t_j^2);
    r.Kr_eff   = 1 ./ (1 / p.Kr_nom + 1 ./ Ke_wheel);
    r.loss_pct = 100 * (1 - r.Kr_eff / p.Kr_nom);

    Ke_op      = p.k_att_req / (p.t_j^2);
    r.Kr_op    = 1 / (1 / p.Kr_nom + 1 / Ke_op);
    r.loss_op  = 100 * (1 - r.Kr_op / p.Kr_nom);

    rem = 100 - p.pivot_share;
    baseRem = [4.1, 2.3, 1.4, 1.0];
    baseRem = baseRem / sum(baseRem) * rem;
    r.shares = [p.pivot_share, baseRem];
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_v332(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_v332(ov.params);
        yyaxis(ax1, 'left');
        semilogx(ax1, r.k_att, r.Kr_eff, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % (a) Castigliano sensitivity
    yyaxis(ax1, 'left');
    semilogx(ax1, live.k_att, live.Kr_eff, '-', 'Color', S.navy, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('Aktuális K_{r,eff} (t_j=%.2f)', p.t_j));
    ylabel(ax1, 'Effektív első ride-rate, K_{r,eff} [N/mm]', 'Color', S.navy, 'FontWeight', 'bold');
    ax1.YColor = S.navy; ylim(ax1, [0, p.Kr_nom * 1.15]);

    yyaxis(ax1, 'right');
    semilogx(ax1, live.k_att, live.loss_pct, '--', 'Color', S.red, 'LineWidth', 2.0, ...
        'DisplayName', 'Relatív merevségveszteség [%]');
    ylabel(ax1, 'Ride-rate veszteség [%]', 'Color', S.red, 'FontWeight', 'bold');
    ax1.YColor = S.red; ylim(ax1, [0 35]);

    xline(ax1, p.k_att_req, ':', 'Color', S.green, 'LineWidth', 1.7, ...
        'DisplayName', sprintf('k_{att}=%.0f N/mm (%.2f%% veszt.)', p.k_att_req, live.loss_op));
    set(ax1, 'XScale', 'log');
    xlabel(ax1, 'Monocoque bekötési merevség, k_{att} [N/mm]', 'FontWeight', 'bold');
    title(ax1, 'a) Castigliano ride-rate érzékenység (Peixoto, 2026)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'west', 'FontSize', 7.6);

    % (b) Compliance budget breakdown
    names = {'Pivot-tartó', 'Bellcrank', 'Pushrod', 'Betét', 'Lengőkar'};
    cats = categorical(names); cats = reordercats(cats, names);
    b = bar(ax2, cats, live.shares, 0.56, 'FaceColor', 'flat');
    b.CData = [S.red; S.navy; S.blue; S.amber; S.green];
    for i = 1:numel(live.shares)
        text(ax2, i, live.shares(i) + 2.5, sprintf('%.1f%%', live.shares(i)), ...
            'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'FontSize', 8.8, 'Color', S.slate);
    end
    ylabel(ax2, 'Rugalmassági részarány [%]', 'FontWeight', 'bold');
    title(ax2, sprintf('b) Compliance Budget (%.1f%% pivot-tartó)', p.pivot_share), 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [0 108]);
end
