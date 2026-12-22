function varargout = V3_Fig09_01_EUSAMA_Modal_Pareto(varargin)
%V3_FIG09_01_EUSAMA_MODAL_PARETO  Interaktív EUSAMA Roll és Heave/Pitch Pareto-burkolók.
%   III. kötet, 9. fejezet (fig_v3_9_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V3 — 9.1. ábra';
    spec.filePrefix   = 'V3_Fig09_01_EUSAMA_Pareto';
    spec.title        = 'EUSAMA Roll és Heave/Pitch szelepcsalád Pareto-burkolók';
    spec.chapterRef   = 'III. kötet, 9. fejezet — EUSAMA modális csillapítás-optimalizálás (VC01–VC03)';
    spec.overview     = [ ...
        'Ez az ábra a 9. fejezet kétlépcsős EUSAMA lengéscsillapító-szelep optimalizálását mutatja be a Roll ' ...
        '(a) és Heave/Pitch (b) módusokban. A bal oldali (a) panel a VC01–VC03 szelepcsaládok Pareto-burkolóit ' ...
        'és a piros \zeta_{hop} > 1.0 tiltott zónát ábrázolja, megmutatva az 1. lépcső (C3R8) és a szimmetrikus ' ...
        '2. lépcső (F: C3R3 / R: C8R8) átmenetét; a jobb oldali (b) panel pedig a bólintási RMS és a pitch ' ...
        'terhelés-ingadozás közötti optimális szelepelést szemlélteti.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('k_vc',       'Szelepcsalád-szeparáció, k_{VC}',   '-', 'kVC',  0.50, 2.00, 1.00, 0.1, 3.5, '%.2f', true, ...
            'A domináns degresszív VC01 és a kevésbé optimális VC02/VC03 szelepcsaládok közötti teljesítménykülönbség szorzója mindkét Pareto-diagramon.', ...
            'Jobban szétnyílnak a VC01, VC02 és VC03 burkolók: élesebben látszik, mennyivel jobb tapadás–karosszériakontroll kompromisszumot ad a jól választott degresszív shim stack (VC01).', ...
            'A szelepcsaládok közelebb kerülnek egymáshoz, csökkentve a szeleptípus-választás súlyát.', ...
            'Öhlins/DSSV/KW szelepcsaládok közötti különbség jellemzően 10–25% RMS(\DeltaF_z); referencia: 1.00.'); ...
        make_p('zhop_lim',   '\zeta_{hop}>1 tiltott zóna határ',  '°', 'zLm',  0.24, 0.52, 0.36, 0.15,0.75,'%.2f', true, ...
            'Az a minimális Roll RMS szög az (a) panelen, amely alatt a túl nagy csillapítás miatt a kerék-ugrálás átlépi a \zeta_{hop} = 1.0 határt (piros tiltott sáv).', ...
            'Szélesedik a piros tiltott sáv bal oldalon, elvágva a legkisebb dőlésű munkapontokat (pl. lágy gumiabroncs vagy nehéz NSM esetén).', ...
            'Keskenyedik a tiltott zóna, feszesebb roll-kontrollt engedve meg a kerék-ugrálás túlcsillapítása nélkül.', ...
            'FS 7-DOF EUSAMA elemzésben jellemzően 0.32–0.40°; referencia: 0.36°.'); ...
        make_p('road_scale', 'Útgerjesztés-intenzitás skála',     '-', 'rdS',  0.60, 1.80, 1.00, 0.2, 3.0, '%.2f', true, ...
            'A pályagerjesztés RMS-szintjének szorzója, amely mindkét ábrán skálázza a dinamikus kerékterhelés-ingadozást (RMS(\DeltaF_z)).', ...
            'Minden Pareto-burkoló és munkapont függőlegesen felfelé tolódik (nagyobb kerékterhelés-ingadozás rázós pályán), felértékelve a VC01 szelepcsaládot.', ...
            'Simább aszfalton csökken a dinamikus kerékterhelés-ingadozás mind a Roll, mind a Heave/Pitch módusban.', ...
            'ISO B referencia = 1.00; sima ISO A ~0.70, rázós ISO C ~1.40.') ...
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

function r = eval_v391(p)
    r.rms_phi = linspace(0.28, 0.95, 100);
    base1     = 105 + 32 ./ (r.rms_phi - 0.14);
    r.fz_vc01 = p.road_scale * base1;
    r.fz_vc02 = p.road_scale * (base1 + p.k_vc * (13 + 6 ./ (r.rms_phi - 0.16)));
    r.fz_vc03 = p.road_scale * (base1 + p.k_vc * (27 + 13 ./ (r.rms_phi - 0.18)));

    r.rms_th  = linspace(0.18, 0.72, 100);
    pbase     = 120 + 24 ./ (r.rms_th - 0.08);
    r.fz_p1   = p.road_scale * pbase;
    r.fz_p2   = p.road_scale * (pbase + p.k_vc * (16 + 6 ./ (r.rms_th - 0.09)));
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    live = eval_v391(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_v391(ov.params);
        plot(ax1, r.rms_phi, r.fz_vc01, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
        plot(ax2, r.rms_th,  r.fz_p1,   ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.7, 'DisplayName', ov.tag);
    end

    % (a) Roll EUSAMA Pareto
    yTop1 = max(380, max(live.fz_vc03) * 1.05);
    fill(ax1, [0.20 p.zhop_lim p.zhop_lim 0.20], [80 80 yTop1 yTop1], S.red, ...
        'FaceAlpha', 0.11, 'EdgeColor', 'none', 'DisplayName', '\zeta_{hop} > 1.0 tiltott zóna');
    plot(ax1, live.rms_phi, live.fz_vc01, '-',  'Color', S.green, 'LineWidth', 2.4, 'DisplayName', 'VC01 szelepcsalád (domináns)');
    plot(ax1, live.rms_phi, live.fz_vc02, '--', 'Color', S.blue,  'LineWidth', 1.8, 'DisplayName', 'VC02 szelepcsalád');
    plot(ax1, live.rms_phi, live.fz_vc03, ':',  'Color', S.amber, 'LineWidth', 1.9, 'DisplayName', 'VC03 szelepcsalád');
    plot(ax1, 0.44, 212*p.road_scale, 'o', 'MarkerSize', 8.5, 'MarkerFaceColor', S.red,   'MarkerEdgeColor', 'w', 'DisplayName', '1. lépcső: C3 R8');
    plot(ax1, 0.47, 202*p.road_scale, 'p', 'MarkerSize', 11,  'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'DisplayName', '2. lépcső: F: C3R3 / R: C8R8');
    xlabel(ax1, 'Roll RMS szög, RMS(\phi) [°]', 'FontWeight', 'bold');
    ylabel(ax1, 'Roll terhelés-ingadozás, RMS(\DeltaF_{z,roll}) [N]', 'FontWeight', 'bold');
    title(ax1, 'a) Roll EUSAMA Pareto-burkoló (VC01–VC03)', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [0.22 0.95]); ylim(ax1, [80, yTop1]);
    legend(ax1, 'Location', 'northeast', 'FontSize', 7.4);

    % (b) Heave/Pitch EUSAMA Pareto
    yTop2 = max(380, max(live.fz_p2) * 1.05);
    plot(ax2, live.rms_th, live.fz_p1, '-',  'Color', S.green, 'LineWidth', 2.4, 'DisplayName', 'VC01 (heave/pitch domináns)');
    plot(ax2, live.rms_th, live.fz_p2, '--', 'Color', S.blue,  'LineWidth', 1.9, 'DisplayName', 'VC02 / VC03');
    plot(ax2, 0.42, 192*p.road_scale, 'o', 'MarkerSize', 8.5, 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'w', 'DisplayName', 'Induló: C5 R10');
    plot(ax2, 0.30, 229*p.road_scale, 'p', 'MarkerSize', 11,  'MarkerFaceColor', S.green, 'MarkerEdgeColor', 'w', 'DisplayName', 'Optimált: F: C7R9 / R: C7R10');
    xlabel(ax2, 'Bólintás RMS szög, RMS(\theta) [°]', 'FontWeight', 'bold');
    ylabel(ax2, 'Pitch terhelés-ingadozás, RMS(\DeltaF_{z,pitch}) [N]', 'FontWeight', 'bold');
    title(ax2, 'b) Heave/Pitch EUSAMA Pareto-burkoló', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0.18 0.72]); ylim(ax2, [90, yTop2]);
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.5);
end
