function varargout = V2_Fig01_02_SweetSpot_Pareto_Map(varargin)
%V2_FIG01_02_SWEETSPOT_PARETO_MAP  Interaktív Stiffness-Compliance Sweet Spot (3-paneles).
%   II. kötet, 1. fejezet (fig_v2_1_2) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V2 — 1.2. ábra';
    spec.filePrefix   = 'V2_Fig01_02_SweetSpot_Map';
    spec.title        = 'Stiffness–Compliance Sweet Spot, Pareto-front és J(K_w, \zeta) térkép';
    spec.chapterRef   = 'II. kötet, 1. fejezet — A merevség–rugalmasság Sweet Spot paradigmája';
    spec.overview     = [ ...
        'Ez a 3-paneles ábra a II. kötet központi optimalizálási elvét, a Stiffness–Compliance Sweet Spot-ot ' ...
        'mutatja be. Az (a) panel az összetett pályaköltség J(K_w) U-görbéjét ábrázolja a mechanikai ' ...
        'tapadásveszteség és az aero-platformveszteség egyensúlyaként; a (b) panel a (\sigma_{Fz}, \Deltah_{aero}) ' ...
        'Pareto-fronton helyezi el a fő FS versenyszámokat; a (c) kontúrtérkép pedig a (K_w, \zeta) síkon jelöli ' ...
        'a globális optimumot és a piros kerék-elemelkedési (3\sigma_{Fz} \geq F_z) tiltott zónát.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 3];
    spec.allowOverlay = false;

    spec.params = [ ...
        make_p('w_mech',   'Mechanikai tapadás súlya, w_{mech}', '-',   'wM',   0.10, 0.80, 0.50, 0.05, 0.90, '%.2f', true, ...
            'A mechanikai tapadásveszteség (dinamikus kerékterhelés-szórás, \sigma_{Fz}) súlytényezője a többkritériumú J_{track} célfüggvényben.', ...
            'A piros U-görbe minimuma (K_w^*) balra, a lágyabb rugók felé tolódik, a (b) Pareto-fronton a Skidpad/Endurance irányba mozdul a lila csillag, és a (c) térkép optimuma is kisebb K_w-re kerül.', ...
            'A célfüggvény az aero-platform és tranziens válasz felé tolja K_w^*-ot (merevebb rugók, kisebb aero squat, nagyobb \sigma_{Fz}).', ...
            'Endurance / rázós pálya súlyozáshoz 0.45–0.65; sima aero-pályán 0.25–0.40; referencia: 0.50.'); ...
        make_p('w_aero',   'Aero-platform súlya, w_{aero}',      '-',   'wA',   0.10, 0.80, 0.35, 0.05, 0.90, '%.2f', true, ...
            'Az aerodinamikai hasmagasság- és rake-veszteség súlytényezője a J_{track} célfüggvényben (a fennmaradó hányad a tranziens fázisveszteség súlya).', ...
            'Jobbra, a merevebb K_w tartomány felé tolja a Sweet Spot optimumot mind az (a), (b), mind a (c) panelen, priorizálva a kis \Deltah_{aero}-t.', ...
            'Balra, lágyabb futómű felé tolja az optimumot (aero nélküli vagy kis leszorítóerejű FS autó esete).', ...
            'Nagy aero-csomagú FS autónál tipikusan 0.30–0.50; aero nélkül 0.05–0.15; referencia: 0.35.'); ...
        make_p('rough_k',  'Útérdesség skála (1.0 = ISO C)',     '-',   'rgh',  0.30, 2.50, 1.00, 0.10, 5.00, '%.2f', true, ...
            'Az útfelület érdességi szorzója (1.0 = ISO C pálya; ~0.35 = sima ISO B versenypálya; >1.5 = erősen rázós repülőtéri beton).', ...
            'Meredekebben emelkedik a narancs \sigma_{Fz} tag (a), jobbra tolódik a Pareto-front (b), és erősen balra (lágyabb K_w^* felé) kényszeríti a globális optimumot.', ...
            'A piros J_{track} görbe közeledik a kék ISO B referenciához, megengedve a merevebb rugók és agresszívebb aero-platform használatát.', ...
            'FS versenypályák érdességi skálája 0.35 (sima aszfalt) és 1.8 (repedezett beton) között mozog; referencia: 1.00.'); ...
        make_p('aero_k',   'Aero-érzékenység skála',             '-',   'aer',  0.40, 2.00, 1.00, 0.10, 4.00, '%.2f', true, ...
            'Az aerodinamikai csomag leszorítóerejének és hasmagasság-érzékenységének szorzója (1.0 = névleges FS aero-csomag).', ...
            'Felfelé tolódik a zöld aero-veszteség görbe (a) és a (b) Pareto-front függőlegesen megemelkedik, merevebb K_w^* felé tolva az optimumot.', ...
            'Csökken az aero squat büntetése, így a Sweet Spot a puhább, nagyobb mechanikai tapadású tartományba kerül.', ...
            'Kis/közepes aero-csomagnál 0.5–0.8, nagy talajhatású diffúzornál 1.2–1.6; referencia: 1.00.'); ...
        make_p('zeta_opt', 'Ideális csillapítási közép, \zeta^*','-',   'zOpt', 0.35, 0.85, 0.58, 0.20, 1.20, '%.2f', false, ...
            'A 2D J(K_w, \zeta) térképen a mechanikai tapadási optimumhoz tartozó relatív csillapítási középérték.', ...
            'A (c) kontúrtérkép minimum-völgye és piros csillaga felfelé (nagyobb \zeta felé) tolódik, eltávolodva a jobb alsó kerék-elemelkedési (3\sigma_{Fz} \geq F_z) tiltott zónától.', ...
            'A minimum-völgy lefelé tolódik, közelebb kerülve az alulcsillapított kerék-ugrálási zónához.', ...
            'Tipikus FS tapadási optimum \zeta^* = 0.50–0.65; referencia: 0.58.') ...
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

function draw_figure(axList, p, ~, S)
    ax1 = axList(1); ax2 = axList(2); ax3 = axList(3);
    hold(ax1, 'on'); hold(ax2, 'on'); hold(ax3, 'on');

    w_tr = max(0.05, 1 - p.w_mech - p.w_aero);
    wSum = p.w_mech + p.w_aero + w_tr;
    wm = p.w_mech / wSum; wa = p.w_aero / wSum; wt = w_tr / wSum;

    Kw = linspace(18, 75, 120);
    L_mech_B = 0.25 + 0.00055 * (Kw - 15).^2;
    L_mech_C = p.rough_k * (0.45 + 0.00140 * (Kw - 15).^2);
    L_aero   = p.aero_k  * (18.0 ./ (Kw + 8) + 0.12);
    L_trans  = 9.0 ./ (Kw + 10);

    J_B = 0.35 * L_mech_B + 0.45 * L_aero + 0.20 * L_trans;
    J_C = wm   * L_mech_C + wa   * L_aero + wt   * L_trans;

    % Panel 1: U-curve
    plot(ax1, Kw, J_B, '-', 'Color', S.blue, 'LineWidth', 2.0, 'DisplayName', 'Ref. J_{track} (ISO B)');
    plot(ax1, Kw, J_C, '-', 'Color', S.red,  'LineWidth', 2.4, 'DisplayName', 'Aktuális J_{track}');
    plot(ax1, Kw, wm*L_mech_C, '--', 'Color', S.amber, 'LineWidth', 1.4, 'DisplayName', 'Tapadásveszteség (\sigma_{Fz})');
    plot(ax1, Kw, wa*L_aero,   ':',  'Color', S.green, 'LineWidth', 1.6, 'DisplayName', 'Aero-platform veszteség');
    [~, iB] = min(J_B); [~, iC] = min(J_C);
    plot(ax1, Kw(iB), J_B(iB), 'o', 'MarkerFaceColor', S.blue, 'MarkerEdgeColor', 'w', 'MarkerSize', 7.5, 'HandleVisibility', 'off');
    plot(ax1, Kw(iC), J_C(iC), 's', 'MarkerFaceColor', S.red,  'MarkerEdgeColor', 'w', 'MarkerSize', 8.0, ...
        'DisplayName', sprintf('Optimum K_w^* = %.1f N/mm', Kw(iC)));
    xlabel(ax1, 'Kerékmerevség, K_w [N/mm]', 'FontWeight', 'bold');
    ylabel(ax1, 'Összetett költségfüggvény, J [-]', 'FontWeight', 'bold');
    title(ax1, 'a) Sweet Spot U-görbe', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, 'Location', 'north', 'FontSize', 7.6);

    % Panel 2: Pareto Front
    sigFz   = sqrt(p.rough_k) * (85 + 1.65*Kw + 0.018*Kw.^2);
    dh_aero = p.aero_k * (280 ./ (Kw + 12) + 5.4);
    plot(ax2, sigFz, dh_aero, '-', 'Color', S.navy, 'LineWidth', 2.3, 'DisplayName', 'Pareto-front (K_w)');
    idx_pts = [18, 45, 72, 95];
    ev_labs = {'Skidpad', 'Endurance', 'Autocross', 'Aero-Sweeper'};
    ev_cols = {S.green, S.amber, S.blue, S.red};
    for i = 1:4
        plot(ax2, sigFz(idx_pts(i)), dh_aero(idx_pts(i)), 'o', 'MarkerFaceColor', ev_cols{i}, ...
            'MarkerEdgeColor', 'w', 'MarkerSize', 8, 'DisplayName', ev_labs{i});
    end
    plot(ax2, sigFz(iC), dh_aero(iC), 'p', 'MarkerFaceColor', S.purple, 'MarkerEdgeColor', 'w', ...
        'MarkerSize', 11, 'DisplayName', 'Aktuális optimum');
    xlabel(ax2, 'Dinamikus terhelésszórás, \sigma_{Fz} [N]', 'FontWeight', 'bold');
    ylabel(ax2, 'Aero squat, \Deltah_{aero} [mm]', 'FontWeight', 'bold');
    title(ax2, 'b) Pareto-front versenyszámonként', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'northeast', 'FontSize', 7.5);

    % Panel 3: 2D Contour J(Kw, zeta)
    [KW, ZT] = meshgrid(linspace(20, 70, 60), linspace(0.20, 1.15, 60));
    J2D = wm * p.rough_k * (0.45 + 0.0012*(KW-18).^2 + 1.4*(ZT - p.zeta_opt).^2 + 0.08./ZT) + ...
          wa * p.aero_k  * (16./(KW+10)) + wt * (0.2./(ZT+0.2));
    contourf(ax3, KW, ZT, J2D, 14, 'LineColor', [0.85 0.85 0.85]);
    colormap(ax3, flipud(parula));
    patch(ax3, [48 70 70 48], [0.20 0.20 0.36 0.30], S.red, 'FaceAlpha', 0.35, 'EdgeColor', S.red, 'LineWidth', 1.2);
    text(ax3, 59, 0.26, '3\sigma_{Fz} \geq F_z', 'Color', 'w', 'FontWeight', 'bold', 'FontSize', 8.0, 'HorizontalAlignment', 'center');
    [~, imin] = min(J2D(:)); [rMin, cMin] = ind2sub(size(J2D), imin);
    plot(ax3, KW(rMin, cMin), ZT(rMin, cMin), 'p', 'MarkerFaceColor', S.red, 'MarkerEdgeColor', 'w', 'MarkerSize', 12);
    xlabel(ax3, 'Kerékmerevség, K_w [N/mm]', 'FontWeight', 'bold');
    ylabel(ax3, 'Csillapítási tényező, \zeta [-]', 'FontWeight', 'bold');
    title(ax3, sprintf('c) J(K_w, \\zeta) térkép (opt: %.0f N/mm, %.2f)', KW(rMin,cMin), ZT(rMin,cMin)), ...
        'FontWeight', 'bold', 'Color', S.navy);
end
