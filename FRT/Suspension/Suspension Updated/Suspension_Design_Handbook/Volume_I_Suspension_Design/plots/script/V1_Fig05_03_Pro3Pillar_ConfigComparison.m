function varargout = V1_Fig05_03_Pro3Pillar_ConfigComparison(varargin)
%V1_FIG05_03_PRO3PILLAR_CONFIGCOMPARISON  Interaktív Pro3Pillar architektúra-összevetés.
%   I. kötet, 5. fejezet (fig_5_3) — Futtatás: F5 bármely munkakönyvtárból.

    scriptDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(scriptDir, '..', '..', '..', '_interactive_engine'));

    spec = struct();
    spec.figId        = 'V1 — 5.3. ábra';
    spec.filePrefix   = 'V1_Fig05_03_Pro3Pillar_Configs';
    spec.title        = 'Pro3Pillar összevetés: roll-roll vs. heave-roll vs. heave-heave';
    spec.chapterRef   = 'I. kötet, 5. fejezet — Pro3Pillar futómű-architektúrák összehasonlítása';
    spec.overview     = [ ...
        'Ez az összehasonlító ábra a három fő Formula Student 3. elemes / stabilizátoros elrendezést — ' ...
        'roll-roll (elöl-hátul ARB), heave-roll (elöl Z-bar/heave, hátul ARB) és heave-heave (elöl-hátul ' ...
        'heave elem) — veti össze három kulcsmutató mentén: 120 km/h-s aero squat (\Deltah_{aero,F}), ' ...
        'kanyarodási dőlésszög (\phi) és mechanikai tapadási mutató (A_{RMS}). A bal oldali (a) panel ' ...
        'abszolút értékeket, a jobb oldali (b) panel normalizált kompromisszum-indexet mutat (kisebb = jobb).' ];
    spec.exportDir    = fullfile(scriptDir, '..', 'plots');
    spec.layout       = [1, 2];
    spec.allowOverlay = false;

    spec.params = [ ...
        make_p('Ks_lbs', 'Főrugó merevség, K_s',             'lbs/in','Ks',  120, 350, 200,  50,  600, '%.0f', true, ...
            'A négy sarok fő csavarrugójának merevsége (lbs/in egységben, MR = 1 alapmodellben K_w = 175.13\cdot K_s N/m), amely mindhárom architektúra alapját adja.', ...
            'Mindhárom elrendezésben csökken az aero squat és a dőlésszög (\phi), csökkentve a konfigurációk közötti különbséget, ugyanakkor romlik (nő) az A_{RMS} mechanikai tapadási mutató.', ...
            'Nő a különbség az architektúrák között: a roll-roll aero squat-ja és a heave-heave dőlésszöge erősen megugrik, miközben a lágy főrugó javítja a mechanikai tapadást.', ...
            'FS autókban tipikusan 150–300 lbs/in (26–53 N/mm); csapat-referencia: 200 lbs/in.'); ...
        make_p('Karb',   'ARB merevség (roll tengely), K_{ARB}','N/mm','Karb',40, 250, 131,  0,   500, '%.0f', true, ...
            'A stabilizátor (U-bar) tengelyszintű merevsége azokon a tengelyeken, ahol roll-elem működik (roll-roll: elöl+hátul, heave-roll: hátul).', ...
            'Erősen csökkenti a roll-roll és részben a heave-roll dőlésszögét (\phi), miközben a heave-heave változatlan marad (nincs ARB-je); enyhén növeli az egyoldali ütés A_{RMS}-ét.', ...
            'Nő a roll-roll és heave-roll karosszériadőlése, közelebb hozva őket a heave-heave dőlésszögéhez.', ...
            'Tipikus FS ARB merevség: 60–200 N/mm; referencia: 131 N/mm.'); ...
        make_p('Khv',    'Z-bar / Heave merevség, K_{heave}','N/mm',  'Khv', 20,  140, 65,   0,   300, '%.0f', true, ...
            'A szimmetrikus heave-süllyedés ellen dolgozó 3. rugó vagy Z-bar merevsége az első tengelyen (heave-roll és heave-heave konfigurációkban).', ...
            'Látványosan csökkenti a heave-roll és heave-heave oszlopok aero squat-ját (\Deltah_{aero,F}), miközben a roll-roll konfiguráció süllyedése változatlanul magas marad.', ...
            'Csökken a heave-roll és heave-heave platformkontroll-előnye a roll-roll rendszerrel szemben.', ...
            'FS Z-bar / 3. rugó merevség: 40–100 N/mm; referencia: 65 N/mm.'); ...
        make_p('CLA',    'Leszorítófelület, C_LA',           'm²',    'CLA', 2.0, 7.0, 5.0,  0.5, 12.0,'%.2f', true, ...
            'A jármű teljes aerodinamikai leszorítófelülete, amely 120 km/h-nál arányosan skálázza mindhárom architektúra aero squat-ját.', ...
            'Minden kék aero squat oszlop arányosan magasabb lesz az (a) ábrán — nagy aero-csomagnál kritikus előnyt ad a heave-roll és heave-heave elrendezés.', ...
            'Kisebb lesz a süllyedés-igény, így alacsony aero-nál a hagyományos roll-roll rendszer is elegendő lehet.', ...
            'FS aero-csomagoknál 3.5–6.0 m²; referencia: 5.00 m².'); ...
        make_p('a_lat',  'Oldalgyorsulás, a_y',              'g',     'ay',  1.2, 2.6, 2.0,  0.5, 3.5, '%.2f', false, ...
            'A kanyarodási dőlésszög (\phi) számításához használt mértékadó oldalgyorsulás.', ...
            'Arányosan nő minden piros 20×\phi oszlop az (a) ábrán — nagy oldalgyorsulásnál különösen kiütközik a heave-heave (ARB nélküli) rendszer nagyobb dőlése.', ...
            'Csökken a karosszériadőlés minden elrendezésben, mérsékelve a szárnyvég-leérés veszélyét.', ...
            'FS kanyarodási méretezéshez 1.7–2.3 g; referencia: 2.00 g.'); ...
        make_p('Kt',     'Gumiabroncs-merevség, K_{tire}',   'N/mm',  'Kt',  70,  150, 103,  30,  300, '%.0f', false, ...
            'A gumiabroncs függőleges merevsége, amely sorosan befolyásolja a roll-merevséget, az aero squat gumi-részét és az A_{RMS} tapadási mutatót.', ...
            'Kissé csökken a dőlésszög és a gumi-squat mindhárom konfigurációban, ugyanakkor nő az abszolút A_{RMS}.', ...
            'Nő a gumi soros engedékenysége (nagyobb dőlés és gumi-squat), csökkentve az architektúrák közötti relatív különbséget.', ...
            'FS slick gumiknál 80–130 N/mm; referencia: 103 N/mm.') ...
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
    ax1 = axList(1); ax2 = axList(2);
    hold(ax1, 'on'); hold(ax2, 'on');

    % Physical constants from Volume I baseline vehicle
    Kw = p.Ks_lbs * 175.128; % N/m
    Kt = p.Kt * 1000;        % N/m
    T  = 1.20;               % m
    m_SM = 212.67; m1 = m_SM * 0.25; m2 = 10.45;
    h_arm = 0.290 - 0.050;   % m average roll moment arm
    M_roll = m_SM * (p.a_lat * 9.81) * h_arm; % Nm total
    Fa_F = 0.5 * 1.2 * p.CLA * (120/3.6)^2 * 0.50;

    K_tire_phi = 0.5 * Kt * T^2 * (pi/180); % Nm/deg per axle
    K_sp_phi   = 0.5 * Kw * T^2 * (pi/180); % Nm/deg per axle
    K_arb_phi  = 0.25 * (p.Karb * 1000) * T^2 * (pi/180); % T^2/4 convention

    % 3 configs: [roll-roll, heave-roll, heave-heave]
    Karb_F = [K_arb_phi, 0,         0];
    Karb_R = [K_arb_phi, K_arb_phi, 0];
    Khv_F  = [0,         p.Khv*1e3, p.Khv*1e3];

    phi_v  = zeros(1, 3);
    drop_v = zeros(1, 3);
    arms_v = zeros(1, 3);
    w_f = 2 * pi * linspace(0.1, 50, 300);

    for k = 1:3
        KsF = K_sp_phi + Karb_F(k);
        KsR = K_sp_phi + Karb_R(k);
        KeF = (KsF * K_tire_phi) / (KsF + K_tire_phi);
        KeR = (KsR * K_tire_phi) / (KsR + K_tire_phi);
        phi_v(k)  = M_roll / max(KeF + KeR, 1);
        drop_v(k) = (Fa_F / (2*Kw + Khv_F(k)) + Fa_F / (2*Kt)) * 1000;

        % Single-wheel effective stiffness for A_RMS (heave/ARB coupling adds half-bar stiffness)
        Kw_eff = Kw + 0.15 * (Khv_F(k) > 0) * Khv_F(k) + 0.10 * (Karb_F(k) > 0) * p.Karb * 1000;
        cw = 0.60 * 2 * sqrt(Kw_eff * m1);
        A11 = Kw_eff - m1 * w_f.^2 + 1j * w_f * cw;
        A22 = Kw_eff + Kt - m2 * w_f.^2 + 1j * w_f * cw;
        A12 = -(Kw_eff + 1j * w_f * cw);
        G = abs(Kt * ((A11 * Kt) ./ (A11 .* A22 - A12.^2) - 1)) / 1000;
        arms_v(k) = sqrt(mean(G.^2));
    end

    configs = {'roll-roll', 'heave-roll', 'heave-heave'};
    c = categorical(configs); c = reordercats(c, configs);

    b1 = bar(ax1, c, [drop_v(:), phi_v(:)*20], 0.65);
    b1(1).FaceColor = S.navy; b1(2).FaceColor = S.red;
    ylabel(ax1, '\Deltah_{aero,F} [mm]  ill.  20×\phi [°]', 'FontWeight', 'bold');
    title(ax1, sprintf('a) Aero squat vs. dőlésszög (%.1fg, 120 km/h)', p.a_lat), 'FontWeight', 'bold', 'Color', S.navy);
    legend(ax1, {'Aero squat \Deltah_{aero,F} [mm]', '20 × Dőlésszög \phi [°]'}, 'Location', 'northwest', 'FontSize', 8.2);

    M_norm = [drop_v / max(drop_v); phi_v / max(phi_v); arms_v / max(arms_v)]';
    b2 = bar(ax2, c, M_norm, 0.70);
    b2(1).FaceColor = S.blue; b2(2).FaceColor = S.amber; b2(3).FaceColor = S.green;
    ylabel(ax2, 'Relatív mutató (kisebb = jobb) [-]', 'FontWeight', 'bold');
    title(ax2, 'b) Pro3Pillar normalizált kompromisszum-összevetés', 'FontWeight', 'bold', 'Color', S.navy);
    ylim(ax2, [0 1.28]);
    legend(ax2, {'Aero Squat', 'Dőlés \phi', 'A_{RMS} (Grip)'}, 'Location', 'north', 'NumColumns', 3, 'FontSize', 8.2);
end
