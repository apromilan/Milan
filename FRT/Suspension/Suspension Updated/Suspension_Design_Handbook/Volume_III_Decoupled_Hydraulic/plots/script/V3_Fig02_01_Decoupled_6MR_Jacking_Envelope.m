function varargout = V3_Fig02_01_Decoupled_6MR_Jacking_Envelope(varargin)
%V3_FIG02_01_DECOUPLED_6MR_JACKING_ENVELOPE  Interaktív 4-paneles szétválasztott kinematikai elemzés.
%   III. kötet, 2. fejezet (fig_v3_2_1) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V3 — 2.1. ábra';
    spec.filePrefix   = 'V3_Fig02_01_Decoupled_6MR_Jacking';
    spec.title        = 'Szétválasztott kinematika: 6-MR, elasztikus jacking, szimmetria és burkoló';
    spec.chapterRef   = 'III. kötet, 2. fejezet — Szétválasztott himbakar-kinematika és 6-MR keretrendszer';
    spec.overview     = [ ...
        'Ez a 4-paneles ábra a mechanikusan szétválasztott (Decoupled) futómű kinematikai minőségét négy ' ...
        'kritikus szempontból vizsgálja. Az (a) panel a 6-MR keretrendszer heave (MR_h) és egyéni bal/jobb roll ' ...
        '(MR_{r,L}, MR_{r,R}) áttételi görbéit mutatja; a (b) panel a 2. rendű parazita heave elmozdulást ' ...
        '(elasztikus jacking) és a szétválasztási hatásfokot (\eta_{dec}); a (c) panel az egykerekes gerjesztés ' ...
        'bal/jobb szimmetriáját; a (d) panel pedig a súrlódási ellipszis mentén számított kombinált kerékút-burkolót ' ...
        'veti össze a naiv lineáris összegzéssel.' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [2, 2];
    spec.allowOverlay = true;

    spec.params = [ ...
        make_p('MR_h0',   'Statikus heave áttétel, MR_{h,0}',       '-',     'MRh',  1.20, 3.20, 2.20, 0.5, 5.0, '%.2f', true, ...
            'A központi heave rugóstag statikus áttételi viszonya (MR_h = \Deltaz_w / \Deltax_h); nagyobb érték kisebb rugó-elmozdulást jelent adott kerékúthoz.', ...
            'Felfelé tolódik a kék MR_h(z_w) görbe (a), és csökken a heave elem elmozdulása egykerekes gerjesztésre (c) — kompaktabb rugóstagot engedve, de nagyobb belső rugóerővel.', ...
            'Nő a heave elem lökethossza és dugattyúsebessége (c), ami javítja a csillapító szelepfelbontását és csökkenti a bekötési erőket.', ...
            'Központi bellcrank/heave elrendezésben tipikusan 1.6–2.5; referencia: 2.20.'); ...
        make_p('MR_r0',   'Statikus roll áttétel, MR_{r,0}',        '-',     'MRr',  1.20, 3.20, 2.08, 0.5, 5.0, '%.2f', true, ...
            'A lebegő roll-elem statikus áttételi viszonya (MR_r = \Deltaz_w / \Deltax_r), amely a dőlési rugó- és csillapítóerőt skálázza.', ...
            'Felfelé tolódnak a roll-MR görbék (a) és csökken a roll elem lökete (c), kisebb csomagolási térigénnyel, de nagyobb erőátviteli aránnyal.', ...
            'Nagyobb roll-elem lökethossz és jobb roll-damper kontroll érhető el kis dőlésszögeknél is.', ...
            'FS decoupled roll-elemnél tipikusan 1.5–2.4; referencia: 2.08.'); ...
        make_p('alpha_MR','Egyéni roll-MR meredekség, \alpha_{MR}', '1/m',   'aMR', -12.0, 15.0, 6.5, -30,  30,  '%.1f', true, ...
            'Az egyéni bal és jobb oldali roll-MR görbék ellentétes irányú kerékút-meredeksége (MR_{r,L/R} = MR_{r,0} \pm \alpha_{MR}\cdot z_w), amely kanyarodáskor elasztikus jacking-formálásra használható.', ...
            'Szélesebbre nyílik az MR_{r,L} és MR_{r,R} olló az (a) ábrán: pozitív \alpha_{MR} esetén kanyarodáskor enyhe negatív elasztikus jacking (aero-barát süllyedés) hozható létre.', ...
            'Negatívba fordítva a külső/belső roll-MR szerepe felcserélődik, ami kedvezőtlen felfelé irányuló elasztikus jackinget okozhat.', ...
            'Finomhangolt FS himbakar-geometriánál 0 és +8 /m között; referencia: +6.5 /m.'); ...
        make_p('k_jack',  'Parazita jacking tényező, k_{jack}',     'mm/°²', 'kJk',  0.01, 0.25, 0.052,0.0, 1.0, '%.3f', true, ...
            'A tiszta karosszériadőlés közben a heave elemen fellépő 2. rendű parazita elmozdulás (\Deltax_h = k_{jack}\cdot\phi^2) együtthatója, amely a mechanizmus keresztcsatolási hibáját jellemzi.', ...
            'Meredekebben emelkedik a piros parabola a (b) ábrán és csökken a zöld szétválasztási hatásfok (\eta_{dec}) — romlik a heave–roll függetlenség.', ...
            'Közel nullára csökken a parazita heave elmozdulás, és \eta_{dec} a teljes dőléstartományban >99% fölött marad.', ...
            'Kiváló szétválasztott kinematikánál \Deltax_h < 0.5 mm @ 2.5° (\eta_{dec} > 98.5%); referencia: 0.052 mm/°².'); ...
        make_p('v_ms',    'Felső vizsgált sebesség, v_{max}',       'm/s',   'vM',   20,   42,   33.0, 10,  60,  '%.1f', false, ...
            'A (d) panel piros kombinált kerékút-burkolójához tartozó legnagyobb haladási sebesség (v^2-tel skálázódó aero squat + tapadásnövekedés).', ...
            'A piros kombinált kerékút-burkoló (d) felfelé tolódik a 28 mm-es hasmagasság-keret felé, megmutatva, hol válik kritikussá a kombinált fékezés + kanyarodás + aero terhelés.', ...
            'Kisebb lesz az aero-berugózás és nagyobb a szabad rugóút-tartalék a 28 mm-es keret alatt.', ...
            'FS egyenes végi csúcssebesség: 28–36 m/s (100–130 km/h); referencia: 33.0 m/s.'); ...
        make_p('mu_0',    'Alap tapadási tényező, \mu_0',           '-',     'mu0',  1.20, 2.20, 1.65, 0.6, 3.0, '%.2f', false, ...
            'A (d) panel kombinált súrlódási ellipszisének alap mechanikai tapadási tényezője (amelyet az aero leszorítóerő 0.0005\cdot v^2 taggal tovább növel).', ...
            'Mindhárom sebességgörbe (15, 25 és v_{max} m/s) megemelkedik a (d) panelen a nagyobb fékezési bólintás és kanyarodási dőlés miatt.', ...
            'Kisebb csúcsgyorsulások és kisebb kombinált kerékút-igény adódik (pl. esős pálya vagy kopott abroncs).', ...
            'FS slick gumik mechanikai alap-tapadása: 1.50–1.85; referencia: 1.65.') ...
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

function r = eval_v321(p)
    r.zw   = linspace(-15, 40, 200);
    r.MR_h  = p.MR_h0 - 0.0045 * r.zw + 3e-5 * r.zw.^2;
    r.MR_r  = p.MR_r0 - 0.0012 * abs(r.zw);
    r.MR_rL = p.MR_r0 + (p.alpha_MR / 1000) * r.zw;
    r.MR_rR = p.MR_r0 - (p.alpha_MR / 1000) * r.zw;

    r.phi     = linspace(-2.6, 2.6, 200);
    r.dz_jack = p.k_jack * r.phi.^2;
    r.eta_dec = 100 * (1 - (p.k_jack / 0.052) * 0.0018 * abs(r.phi));

    r.zw1  = linspace(-15, 35, 100);
    r.xh_L = r.zw1 / p.MR_h0 / 2;
    r.xh_R = r.xh_L * 1.004;
    r.xr_L = r.zw1 / p.MR_r0;
    r.xr_R = r.xr_L * 0.997;

    r.ang = linspace(0, 2*pi, 200);
    r.v_list = [15, 25, p.v_ms];
    r.z_comb = zeros(3, numel(r.ang));
    for k = 1:3
        v = r.v_list(k);
        mu_eff = p.mu_0 + 0.0005 * v^2;
        nx = mu_eff * cos(r.ang);
        ny = mu_eff * 1.08 * sin(r.ang);
        z_aero = 0.011 * v^2;
        r.z_comb(k, :) = z_aero + 6.5 * max(0, -nx) + 7.2 * abs(ny);
    end
end

function draw_figure(axList, p, overlays, S)
    ax1 = axList(1); ax2 = axList(2); ax3 = axList(3); ax4 = axList(4);
    hold(ax1, 'on'); hold(ax2, 'on'); hold(ax3, 'on'); hold(ax4, 'on');

    live = eval_v321(p);

    for k = 1:numel(overlays)
        ov = overlays(k); r = eval_v321(ov.params);
        plot(ax1, r.zw, r.MR_h, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
        yyaxis(ax2, 'left');
        plot(ax2, r.phi, r.dz_jack, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
        plot(ax3, r.zw1, r.xh_L, ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
        plot(ax4, r.ang*180/pi, r.z_comb(3,:), ov.lineStyle, 'Color', ov.color, 'LineWidth', 1.6, 'DisplayName', ov.tag);
    end

    % (a) 6-MR curves
    plot(ax1, live.zw, live.MR_h,  '-',  'Color', S.blue,  'LineWidth', 2.2, 'DisplayName', 'MR_h(z_w) — Heave');
    plot(ax1, live.zw, live.MR_r,  '-',  'Color', S.red,   'LineWidth', 2.1, 'DisplayName', 'MR_r(\phi) — Roll');
    plot(ax1, live.zw, live.MR_rL, '--', 'Color', S.green, 'LineWidth', 1.6, 'DisplayName', 'MR_{r,L} (külső)');
    plot(ax1, live.zw, live.MR_rR, ':',  'Color', S.amber, 'LineWidth', 1.8, 'DisplayName', 'MR_{r,R} (belső)');
    xlabel(ax1, 'Kerékút, z_w [mm]', 'FontWeight', 'bold');
    ylabel(ax1, 'Áttételi viszony, MR [-]', 'FontWeight', 'bold');
    title(ax1, 'a) 6-MR keretrendszer: heave és roll-MR görbék', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax1, [-15 40]);
    legend(ax1, 'Location', 'southwest', 'FontSize', 7.4);

    % (b) 2nd-order elastic jacking & decoupling efficiency
    yyaxis(ax2, 'left');
    plot(ax2, live.phi, live.dz_jack, '-', 'Color', S.red, 'LineWidth', 2.2, 'DisplayName', 'Parazita heave \Deltax_h [mm]');
    ylabel(ax2, 'Parazita heave, \Deltax_h [mm]', 'Color', S.red, 'FontWeight', 'bold');
    ax2.YColor = S.red;
    yyaxis(ax2, 'right');
    plot(ax2, live.phi, live.eta_dec, '--', 'Color', S.green, 'LineWidth', 2.0, 'DisplayName', '\eta_{dec} [%]');
    yline(ax2, 98.5, ':', 'Color', S.slate, 'LineWidth', 1.2, 'HandleVisibility', 'off');
    ylabel(ax2, 'Szétválasztási hatásfok, \eta_{dec} [%]', 'Color', S.green, 'FontWeight', 'bold');
    ax2.YColor = S.green; ylim(ax2, [95 100.4]);
    xlabel(ax2, 'Karosszéria dőlésszög, \phi [°]', 'FontWeight', 'bold');
    title(ax2, 'b) 2. rendű elasztikus jacking és \eta_{dec}', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax2, 'Location', 'south', 'FontSize', 7.4);

    % (c) Single-wheel symmetry
    plot(ax3, live.zw1, live.xh_L, '-',  'Color', S.blue,  'LineWidth', 2.1, 'DisplayName', 'Heave (bal bemenet)');
    plot(ax3, live.zw1, live.xh_R, '--', 'Color', S.teal,  'LineWidth', 1.7, 'DisplayName', 'Heave (jobb bemenet)');
    plot(ax3, live.zw1, live.xr_L, '-',  'Color', S.red,   'LineWidth', 2.1, 'DisplayName', 'Roll (bal bemenet)');
    plot(ax3, live.zw1, live.xr_R, '--', 'Color', S.amber, 'LineWidth', 1.7, 'DisplayName', 'Roll (jobb bemenet)');
    xlabel(ax3, 'Egykerekes gerjesztés, z_{w,i} [mm]', 'FontWeight', 'bold');
    ylabel(ax3, 'Elem-elmozdulás, \Deltax [mm]', 'FontWeight', 'bold');
    title(ax3, 'c) Egykerekes gerjesztés: bal/jobb szimmetria (<0.4%)', 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax3, 'Location', 'northwest', 'FontSize', 7.4);

    % (d) Combined friction ellipse travel envelope
    cols = {S.green, S.blue, S.red};
    for k = 1:3
        plot(ax4, live.ang*180/pi, live.z_comb(k,:), '-', 'Color', cols{k}, 'LineWidth', 2.0, ...
            'DisplayName', sprintf('v = %.0f m/s', live.v_list(k)));
    end
    yline(ax4, 34.5, '--', 'Color', S.navy,  'LineWidth', 1.4, 'DisplayName', 'Naiv összeg (34.5 mm)');
    yline(ax4, 28.0, ':',  'Color', S.slate, 'LineWidth', 1.4, 'DisplayName', 'Hasmagasság-keret (28 mm)');
    xlabel(ax4, 'Súrlódási ellipszis fázisszög, \psi_g [°]', 'FontWeight', 'bold');
    ylabel(ax4, 'Első külső kerékút, z_w [mm]', 'FontWeight', 'bold');
    title(ax4, 'd) Kombinált kerékút-burkoló (v² aero) vs. naiv összeg', 'FontWeight', 'bold', 'Color', S.navy);
    xlim(ax4, [0 360]); ylim(ax4, [0 max(38, max(live.z_comb(3,:))*1.12)]);
    legend(ax4, 'Location', 'southeast', 'FontSize', 7.2);
end
