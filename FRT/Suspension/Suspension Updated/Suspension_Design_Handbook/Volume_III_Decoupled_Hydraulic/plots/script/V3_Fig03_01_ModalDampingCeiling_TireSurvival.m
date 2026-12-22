function varargout = V3_Fig03_01_ModalDampingCeiling_TireSurvival(varargin)
%V3_FIG03_01_MODALDAMPINGCEILING_TIRESURVIVAL  Interaktív 7-DOF modális csillapítási plafon és gumi-túlélés.
%   III. kötet, 3. fejezet (fig_v3_3_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V3 — 3.1. ábra';
    spec.filePrefix   = 'V3_Fig03_01_ModalCeiling_TireSurv';
    spec.title        = '7-DOF modális csillapítási plafon és soros gumiabroncs-túlélés';
    spec.chapterRef   = 'III. kötet, 3. fejezet — Modális sajátérték-elemzés és soros gumiabroncs-korlát';
    spec.overview     = [ ...
        'Ez az ábra a 2-DOF/7-DOF állapotteres sajátérték-probléma (eig(A)) megoldásával igazolja, hogy a soros ' ...
        'gumiabroncs és a rugózatlan tömeg miatt a rugózott heave/pitch csillapítási tényező (\zeta_{heave}, ' ...
        '\zeta_{pitch}) egy véges maximumon (plafonon) tetőzik, miközben a kerék-ugrálás (\zeta_{hop}) gyorsan ' ...
        'átlépi az 1.0 kritikus határt. A jobb oldali (b) panel a soros gumiabroncs roll-merevségi túlélési ' ...
        'hányadát (\eta_{\phi,tire}) mutatja a megcélzott roll-gradiens (d\phi/da_y) függvényében.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('m_s',      'Rugózott saroktömeg, m_s',          'kg',   'ms',  35,   80,   56.0, 15,  150, '%.1f', true, ...
            'Egy sarokra redukált rugózott tömeg a modális állapotteres modell tömegmátrixában (M = diag(m_s, m_u)).', ...
            'Kissé nő a \zeta_{heave} csillapítási plafon és jobbra tolódik a maximumhoz tartozó c_{h,F} csillapítási érték (nagyobb m_s/m_u arány kedvezőbb a modális szeparációnak).', ...
            'Csökken a \zeta_{heave} plafon, és kisebb c_{h,F}-nél eléri a kerék-ugrálás a \zeta_{hop} = 1.0 kritikus határt.', ...
            'Peixoto (2026) FS referencia saroktömeg: 56.0 kg.'); ...
        make_p('m_u',      'Rugózatlan saroktömeg, m_u',        'kg',   'mu',  5.0,  18.0, 9.5,  2.0, 35.0,'%.1f', true, ...
            'Egy sarok rugózatlan tömege (m_{NSM}), amely közvetlenül meghatározza a kerék-ugrálási sajátérték (\zeta_{hop}) meredekségét.', ...
            'Csökken a \zeta_{heave} plafon, és a piros \zeta_{hop} görbe laposodik (a nehéz kerék lassabban csillapodik, de rosszabb az m_s/m_u arány).', ...
            'Emelkedik a rugózott \zeta_{heave} plafon, viszont a könnyebb kerék gyorsabban eléri a \zeta_{hop} = 1.0 túlcsillapított küszöböt.', ...
            'FS sarok NSM: 6.5–12.5 kg; Peixoto (2026) referencia: 9.5 kg.'); ...
        make_p('K_w',      'Kerékmerevség, K_w',                'N/mm', 'Kw',  15,   75,   34.15, 5,  200, '%.2f', true, ...
            'Egy sarok rugójának kerékmerevsége (a heave tengelymerevség fele), amely a K_w/K_{tire} arányon keresztül szabja meg a csillapítási plafon magasságát.', ...
            'Csökken a K_{tire}/K_w arány, ezért látványosan SÜLLYED az elérhető \zeta_{heave} csillapítási plafon — a túl kemény főrugó lehetetlenné teszi a kasztni hatékony csillapítását!', ...
            'Nő a K_{tire}/K_w arány, így a kék \zeta_{heave} plafon felfelé emelkedik (közelítve a tankönyvi 0.70 felé).', ...
            'FS első sarok referencia (Peixoto, 2026): 34.15 N/mm (K_h = 68.3 N/mm).'); ...
        make_p('K_t',      'Gumiabroncs-merevség, K_{tire}',    'N/mm', 'Kt',  60,   160,  95.0, 20,  350, '%.1f', true, ...
            'A gumiabroncs függőleges rugómerevsége, amely mind az (a) modális plafonban, mind a (b) soros roll-túlélésben (K_{\phi,tire}) kritikus szerepet játszik.', ...
            'Emelkedik a \zeta_{heave} csillapítási plafon (a) és nő a zöld \eta_{\phi,tire} gumi-túlélési hányad (b), csökkentve a szükséges K_{\phi,susp} mechanikai merevséget.', ...
            'Süllyed a modális csillapítási plafon és meredekebben esik le a gumiabroncs roll-túlélése kis roll-gradienseknél.', ...
            'FS slick gumi: 80–120 N/mm; Peixoto (2026) referencia: 95.0 N/mm.'); ...
        make_p('T',        'Nyomtáv, T',                        'm',    'T',   1.05, 1.35, 1.20, 0.8, 1.8, '%.2f', false, ...
            'A tengely nyomtávja, amely négyzetesen növeli a gumiabroncs roll-merevségét (K_{\phi,tire} = 0.5\cdot K_{tire}\cdot T^2\cdot\pi/180) a (b) ábrán.', ...
            'Felfelé tolódik a zöld \eta_{\phi,tire} túlélési görbe és lefelé süllyed a szükséges mechanikai K_{\phi,susp} (b).', ...
            'Csökken K_{\phi,tire}, így kis roll-gradiensnél (0.4–0.6 °/g) a szükséges K_{\phi,susp} meredeken elszáll a végtelenbe.', ...
            'FS nyomtáv tipikusan 1.15–1.25 m; referencia: 1.20 m.'); ...
        make_p('M_roll_g', 'Tengely roll-nyomaték / g, M_r/g',  'Nm/g', 'Mrg', 150,  360,  235,  80,  600, '%.0f', false, ...
            'Egy tengelyre jutó fajlagos roll-nyomaték 1 g oldalgyorsulásnál (m_{SM}\cdot g\cdot(h_{SM} - h_{RC})/2), amely a (b) panelen a cél roll-gradienshez szükséges K_{\phi,eff}-et adja.', ...
            'Nagyobb eredő roll-merevség kell ugyanakkora d\phi/da_y tartásához, ezért nő a szükséges K_{\phi,susp} és csökken a gumi-túlélés (\eta_{\phi,tire}).', ...
            'Kisebb roll-nyomaték (alacsonyabb CG vagy könnyebb autó) kisebb K_{\phi,susp}-t igényel és magasabb gumi-túlélési hatásfokot eredményez.', ...
            'FS egy tengelyre tipikusan 200–270 Nm/g; referencia: 235 Nm/g.') ...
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

function r = eval_v331(p)
    r.ch = linspace(100, 6000, 200);
    Kw = p.K_w * 1000;
    Kt = p.K_t * 1000;
    M  = diag([p.m_s, p.m_u]);
    K  = [Kw, -Kw; -Kw, Kw + Kt];
    r.zh   = zeros(size(r.ch));
    r.zp   = zeros(size(r.ch));
    r.zhop = zeros(size(r.ch));
    for i = 1:numel(r.ch)
        c = r.ch(i);
        C = [c, -c; -c, c];
        A = [zeros(2), eye(2); -M\K, -M\C];
        ev = eig(A);
        ev = ev(imag(ev) >= 0);
        wn = abs(ev);
        z  = -real(ev) ./ max(wn, 1e-9);
        [~, idx] = sort(wn);
        z_s = z(idx);
        r.zh(i)   = z_s(1);
        r.zp(i)   = 0.96 * z_s(1);
        r.zhop(i) = z_s(end);
    end
    r.zh_ceil = max(r.zh);

    r.rg = linspace(0.40, 1.20, 200);
    Kphi_t = 0.5 * Kt * (p.T^2) * (pi / 180);
    Kphi_eff = p.M_roll_g ./ r.rg;
    r.Kphi_susp = (Kphi_eff .* Kphi_t) ./ max(Kphi_t - Kphi_eff, 10);
    r.eta_tire  = 100 * (Kphi_t ./ (Kphi_t + r.Kphi_susp));
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_v331(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_v331(ov.params);
        plot(ax1, r.ch/1000, r.zh, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        yyaxis(ax2, 'left');
        plot(ax2, r.rg, r.eta_tire, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % (a) Modal damping ceiling
    plot(ax1, live.ch/1000, live.zh,   '-',  'Color', S.blue, 'LineWidth', 2.4, ...
        'DisplayName', sprintf('\\zeta_{heave} (plafon: %.3f)', live.zh_ceil));
    plot(ax1, live.ch/1000, live.zp,   '--', 'Color', S.teal, 'LineWidth', 1.9, 'DisplayName', '\zeta_{pitch}');
    plot(ax1, live.ch/1000, live.zhop, '-',  'Color', S.red,  'LineWidth', 2.2, 'DisplayName', '\zeta_{hop} (kerék-ugrálás)');
    yline(ax1, live.zh_ceil, ':', 'Color', S.navy,  'LineWidth', 1.4, 'HandleVisibility', 'off');
    yline(ax1, 0.70, '-.', 'Color', S.amber, 'LineWidth', 1.3, 'DisplayName', 'Tankönyvi \zeta = 0.70');
    yline(ax1, 1.0,  '--', 'Color', S.red,   'LineWidth', 1.3, 'DisplayName', 'Kritikus \zeta_{hop} = 1.0');
    xlabel(ax1, 'Kerékre redukált heave csillapítás, c_{h,F} [kNs/m]', 'FontWeight', 'bold');
    ylabel(ax1, 'Relatív csillapítási tényező, \zeta [-]', 'FontWeight', 'bold');
    title(ax1, 'a) 7-DOF modális csillapítási plafon és kerék-hop határ', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0 6]); ylim(ax1, [0 1.45]);
    legend(ax1, 'Location', 'southeast', 'FontSize', 7.6);

    % (b) Series tire survival vs roll gradient
    yyaxis(ax2, 'left');
    plot(ax2, live.rg, live.eta_tire, '-', 'Color', S.green, 'LineWidth', 2.4, ...
        'DisplayName', 'Gumiabroncs-túlélés \eta_{\phi,tire} [%]');
    ylabel(ax2, 'Soros gumiabroncs-túlélés, \eta_{\phi,tire} [%]', 'Color', S.green, 'FontWeight', 'bold');
    ax2.YColor = S.green; ylim(ax2, [40 96]);
    yyaxis(ax2, 'right');
    plot(ax2, live.rg, live.Kphi_susp, '--', 'Color', S.navy, 'LineWidth', 2.1, ...
        'DisplayName', 'Szükséges K_{\phi,susp} [Nm/°]');
    ylabel(ax2, 'Szükséges mechanikai K_{\phi,susp} [Nm/°]', 'Color', S.navy, 'FontWeight', 'bold');
    ax2.YColor = S.navy; ylim(ax2, [100 1400]);
    xline(ax2, 0.94, ':', 'Color', S.amber, 'LineWidth', 1.5, 'DisplayName', 'FS cél: 0.94 °/g');
    xlabel(ax2, 'Roll-gradiens célérték, d\phi/da_y [°/g]', 'FontWeight', 'bold');
    title(ax2, 'b) Soros gumiabroncs-korlát a roll-gradiens függvényében', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'north', 'FontSize', 7.6);
end
