function varargout = V3_Fig07_01_ModalSweetSpot_Pareto(varargin)
%V3_FIG07_01_MODALSWEETSPOT_PARETO  Interaktív 3-paneles modális sweet-spot és ISO B Pareto-frontok.
%   III. kötet, 7. fejezet (fig_v3_7_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V3 — 7.1. ábra';
    spec.filePrefix   = 'V3_Fig07_01_ModalSweetSpot_Pareto';
    spec.title        = '3-paneles modális sweet-spot és ISO B út Pareto-frontok';
    spec.chapterRef   = 'III. kötet, 7. fejezet — Architektúra-összevetés: modális tér és ISO B Pareto';
    spec.overview     = [ ...
        'Ez a 3-paneles összefoglaló ábra a 7. fejezet architektúra-döntési alapját adja. Az (a) panel a ' ...
        '(K_h, K_\phi) merevségi térben, a (b) panel a (\zeta_h, \zeta_\phi) csillapítási térben mutatja a ' ...
        'szétválasztás többlet-szabadságfokait (Aero vs. Grip optimum); a (c) panel pedig ISO B útfelületen veti ' ...
        'össze a 4-sarkos + ARB, a 2-módusú Decoupled és a 4-módusú HIS (\sigma_{h,ride}, \sigma_{\Delta Fz}) Pareto-frontját.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 3];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('T',      'Nyomtáv, T',                          'm', 'T',    1.05, 1.35, 1.20, 0.8, 1.8, '%.2f', true, ...
            'A tengely nyomtávja, amely négyzetesen skálázza a 4-sarkos K_{ARB} = 0 határvonal meredekségét az (a) panelen.', ...
            'Meredekebbé válik a 4-sarkos határvonal, növelve a zöld Decoupled/HIS zónát és az első/hátsó munkapontok „negatív ARB” távolságát.', ...
            'Laposabb lesz a határvonal, csökkentve a 4-sarkos és Decoupled merevségi tér közötti rést.', ...
            'FS nyomtáv tipikusan 1.15–1.25 m; referencia: 1.20 m.'); ...
        make_p('zh_max', '7-DOF heave plafon, \zeta_{h,max}',   '-', 'zhm',  0.35, 0.70, 0.524,0.2, 1.0, '%.3f', true, ...
            'A 7-DOF modellben fizikailag elérhető maximális heave csillapítási tényező (a (b) panel zöld 2D régiójának jobb oldali határa).', ...
            'Kiszélesedik a zöld Decoupled/HIS 2D régió, nagyobb mozgásteret adva az aero-orientált heave csillapításnak.', ...
            'Szűkül a 2D régió (nehéz agymotoros sarok vagy lágy gumiabroncs hatása).', ...
            'Peixoto (2026) FS referencia: 0.524.'); ...
        make_p('road_k', 'Útérdesség skála (1.0 = ISO B)',      '-', 'rdK',  0.50, 2.20, 1.00, 0.2, 5.0, '%.2f', true, ...
            'Az útfelületi gerjesztés intenzitási szorzója a (c) Pareto-diagramon (1.0 = ISO B; 0.5 = ISO A sima aszfalt; 2.0 = ISO C rázós beton).', ...
            'Mindhárom architektúra Pareto-görbéje arányosan felfelé tolódik (nagyobb \sigma_{\Delta Fz} kerékterhelés-ingadozás), felnagyítva a Decoupled és a HIS abszolút tapadás-előnyét.', ...
            'Sima aszfalton (ISO A) lefelé süllyednek a görbék, és csökken az architektúrák közötti abszolút különbség.', ...
            'FS pályák többsége 0.8–1.6 skálán (ISO B–C) található; referencia: 1.00.'); ...
        make_p('warp_k', '4-módusú HIS warp-előny tényező',     '-', 'wrp',  0.00, 1.50, 1.00, 0.0, 2.5, '%.2f', false, ...
            'A 4-módusú HIS (K_{warp} = 0) többlet-nyereségének skálázási tényezője a 2-módusú Decoupled rendszerhez képest a (c) Pareto-fronton.', ...
            'A zöld HIS Pareto-front még lejjebb (kisebb \sigma_{\Delta Fz} felé) tolódik — pl. egyenetlen, kerékvetős, csavarodó pályán.', ...
            '0-nál a zöld HIS görbe egybeesik a kék 2-módusú Decoupled görbével (pl. tökéletesen sík pályán, ahol nincs warp-gerjesztés).', ...
            'Tipikus egyenetlen FS pályán a HIS ~15–20% további \sigma_{\Delta Fz} csökkenést ad a 2-módusú Decoupled fölött; referencia: 1.00.') ...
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

function r = eval_v371(p)
    r.Kh      = linspace(10, 120, 150);
    r.Kphi_4c = 0.25 * (r.Kh * 1e3) * (p.T^2) * (pi / 180);
    r.zh      = linspace(0.05, p.zh_max, 80);
    r.zphi_4c = 0.37 * r.zh;

    r.sh      = linspace(1.2, 5.5, 120);
    r.sfz_4c  = p.road_k * (115 + 280 ./ (r.sh - 0.60));
    r.sfz_dec = p.road_k * (92  + 215 ./ (r.sh - 0.65));
    his_base  = p.road_k * (78  + 170 ./ (r.sh - 0.70));
    r.sfz_his = r.sfz_dec - p.warp_k * (r.sfz_dec - his_base);
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2); ax3 = axList(3);
    hold(ax1, 'on'); hold(ax2, 'on'); hold(ax3, 'on');

    live = eval_v371(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_v371(ov.params);
        plot(ax1, r.Kh, r.Kphi_4c, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
        plot(ax3, r.sh, r.sfz_his, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
    end

    % (a) Stiffness space
    fill(ax1, [live.Kh fliplr(live.Kh)], [live.Kphi_4c 800*ones(size(live.Kh))], S.blue, ...
        'FaceAlpha', 0.14, 'EdgeColor', 'none', 'DisplayName', '4-sarkos + ARB');
    fill(ax1, [live.Kh fliplr(live.Kh)], [zeros(size(live.Kh)) fliplr(live.Kphi_4c)], S.green, ...
        'FaceAlpha', 0.14, 'EdgeColor', 'none', 'DisplayName', 'Decoupled / HIS');
    plot(ax1, live.Kh, live.Kphi_4c, '-', 'Color', S.navy, 'LineWidth', 2.0, 'HandleVisibility', 'off');
    plot(ax1, 68.3, 290, 'o', 'MarkerSize', 8, 'MarkerFaceColor', S.red,   'MarkerEdgeColor', 'w', 'DisplayName', 'FS Első (68.3; 290)');
    plot(ax1, 82.8, 290, 's', 'MarkerSize', 8, 'MarkerFaceColor', S.amber, 'MarkerEdgeColor', 'w', 'DisplayName', 'FS Hátsó (82.8; 290)');
    xlabel(ax1, 'K_h [N/mm]', 'FontWeight', 'bold');
    ylabel(ax1, 'K_{\phi,susp} [Nm/°]', 'FontWeight', 'bold');
    title(ax1, 'a) Elérhető (K_h, K_\phi) tér', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [10 120]); ylim(ax1, [0 780]);
    legend(ax1, 'Location', 'northwest', 'FontSize', 7.2);

    % (b) Damping space
    fill(ax2, [0 p.zh_max p.zh_max 0], [0 0 1.0 1.0], S.green, 'FaceAlpha', 0.13, ...
        'EdgeColor', S.green, 'LineStyle', '--', 'LineWidth', 1.3, 'DisplayName', 'Decoupled / HIS 2D');
    plot(ax2, live.zh, live.zphi_4c, '-', 'Color', S.navy, 'LineWidth', 2.2, 'DisplayName', '4-sarkos 1D görbe');
    plot(ax2, min(0.41, p.zh_max), 0.92, '^', 'MarkerSize', 9, 'MarkerFaceColor', S.red,  'MarkerEdgeColor', 'w', 'DisplayName', 'Aero optimum');
    plot(ax2, min(0.24, p.zh_max), 0.37, 'p', 'MarkerSize', 10,'MarkerFaceColor', S.blue, 'MarkerEdgeColor', 'w', 'DisplayName', 'Grip optimum');
    xline(ax2, p.zh_max, ':', 'Color', S.red, 'LineWidth', 1.4, 'HandleVisibility', 'off');
    xlabel(ax2, '\zeta_h [-]', 'FontWeight', 'bold');
    ylabel(ax2, '\zeta_\phi [-]', 'FontWeight', 'bold');
    title(ax2, 'b) Elérhető (\zeta_h, \zeta_\phi) tér', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax2, [0 0.72]); ylim(ax2, [0 1.05]);
    legend(ax2, 'Location', 'northwest', 'FontSize', 7.2);

    % (c) Pareto fronts
    plot(ax3, live.sh, live.sfz_4c,  '--', 'Color', S.red,   'LineWidth', 2.0, 'DisplayName', '4-sarkos + ARB');
    plot(ax3, live.sh, live.sfz_dec, '-',  'Color', S.blue,  'LineWidth', 2.2, 'DisplayName', '2-módusú Decoupled');
    plot(ax3, live.sh, live.sfz_his, '-',  'Color', S.green, 'LineWidth', 2.4, 'DisplayName', '4-módusú HIS (K_{warp}=0)');
    xlabel(ax3, 'Hasmagasság-szórás, \sigma_{h,ride} [mm]', 'FontWeight', 'bold');
    ylabel(ax3, 'Terhelés-ingadozás, \sigma_{\Delta Fz} [N]', 'FontWeight', 'bold');
    title(ax3, 'c) Útfelületi Pareto-frontok', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax3, [1.2 5.5]); ylim(ax3, [50, max(500, max(live.sfz_4c)*1.05)]);
    legend(ax3, 'Location', 'northeast', 'FontSize', 7.2);
end
