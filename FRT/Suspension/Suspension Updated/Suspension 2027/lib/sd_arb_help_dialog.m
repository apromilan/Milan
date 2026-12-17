function fig = sd_arb_help_dialog(dark_mode)
%SD_ARB_HELP_DIALOG Kattinthato ARB merevseg es ANSYS tervezesi sugo ablak.

    if nargin < 1, dark_mode = false; end

    % Ha mar nyitva van, hozzuk elore
    existing = findall(0, 'Type', 'figure', 'Tag', 'SD_ARB_ANSYS_HELP');
    if ~isempty(existing)
        figure(existing(1));
        fig = existing(1);
        return;
    end

    fig = uifigure('Name', 'ARB Merevség & ANSYS Tervezési Súgó — Suspension 2027', ...
        'Tag', 'SD_ARB_ANSYS_HELP', ...
        'Position', [180 90 860 680]);

    gl = uigridlayout(fig, [3, 1]);
    gl.RowHeight = {42, '1x', 38};
    gl.Padding = [12 10 12 10];
    gl.RowSpacing = 8;

    lbl = uilabel(gl, 'Text', 'ARB (Stabilizátor) bemenetek definíciója és ANSYS iterációs munkafolyamat', ...
        'FontSize', 15, 'FontWeight', 'bold');

    lines = {
        '=========================================================================='
        '1. MIT KELL MEGADNI A SUSPENSION 2027 APP-BAN?'
        '=========================================================================='
        '• K_ARB_F, K_ARB_R [N/m] (Roll / U-bar mód):'
        '    Az ARB szerkezet ÖSSZES, a blade-végre (droplink bekötés) redukált'
        '    TANGENCIÁLIS merevsége (a blade forgási síkjában, a blade-karra'
        '    és a torziós tengelyre merőlegesen mérve!).'
        '    A roll-merevség képlete (szimmetrikus bal+jobb, sorba kötve):'
        '      K_roll_ARB = K_ARB * (T^2 / 4) * [0.5*(1/MR(+x) + 1/MR(-x))]^2'
        ''
        '    Kapcsolat az ANSYS-ban mérhető merevségekkel:'
        '      - Antiszimmetrikus roll teszt (+F balra, -F jobbra, 1 oldali s):'
        '          K_droplinkenként = F / s = K_ARB / 2   -->  K_ARB = 2 * K_droplinkenként'
        '      - 1 oldal fix, másikon F erő (mért elmozdulás s):'
        '          K_1fix = F / s = K_ARB / 4             -->  K_ARB = 4 * K_1fix'
        '    (Figyelem: az appban a K_ARB mértékegysége [N/m], az ANSYS-ból'
        '    kapott [N/mm] értéket 1000-rel meg kell szorozni!)'
        ''
        '• K_HEAVE_F, K_HEAVE_R [N/m] (Heave / Z-bar mód):'
        '    Ugyanez a definíció: K_HEAVE = 2 * K_droplinkenként = 4 * K_1fix.'
        '    Tengelyszinten: K_heave_tengely = K_HEAVE / MR_ARB^2.'
        ''
        '• MR_ARB(x) görbe (Motion Ratio):'
        '    MR_ARB = d(kerékút) / d(blade-vég ívhossz tangenciálisan).'
        '    Az Optimalizálóban a K_ARB és az MR_ARB(0) redundanciája miatt a'
        '    roll ARB-nél MR_ARB konstans (az MR_M0_ARB középértéke), így az'
        '    optimalizáló egyértelmű K_roll_ARB [Nm/deg] célt ad.'
        ''
        '=========================================================================='
        '2. MIÉRT JÓ ÍGY A 3D DROPLINK SZÖG? (MATLAB vs. ANSYS)'
        '=========================================================================='
        '• A KinematicTools és az Optimalization teljes 3D-ben oldja meg a'
        '  droplinket (akkor is, ha a droplink NEM a blade forgási síkjában áll).'
        '• A virtuális munka elve miatt az MR_ARB = dz_kerék / (r_perp * dphi)'
        '  MÁR AUTOMATIKUSAN TARTALMAZZA a 3D droplink-szög összes cos(beta)'
        '  hatását!'
        '• Ezért az ANSYS-ban NEM szabad a futómű mozgásviszonyát modellezni,'
        '  és a merevség-meghatározáshoz NE a ferde droplink irányában terheld'
        '  a blade-et, hanem TISZTÁN TANGENCIÁLISAN (különben kétszer számolnád'
        '  a szöget!).'
        ''
        '=========================================================================='
        '3. ANSYS TERVEZÉSI ÉS ITERÁCIÓS MENET (LÉPÉSRŐL LÉPÉSRE)'
        '=========================================================================='
        '1. lépés — Járműdinamikai cél (Suspension 2027 -> Optimalizáló):'
        '   Futtasd az Optimalizálót, és jegyezd fel a Rang 1 átadási lapból a'
        '   szükséges "Stab roll [Nm/deg]" (K_roll_ARB) értéket.'
        ''
        '2. lépés — Kinematikai áttétel (Optimalization -> KinematicTools):'
        '   Optimalizáld az ARB Droplink Rocker pontot egyenletes, lapos MR_ARB(x)'
        '   görbére és akadásmentes geometriára. A KinematicTools-ból olvasd ki:'
        '     - a végleges valós MR_ARB értéket,'
        '     - a tervezési dőlésszöghöz (pl. 1.0–1.5 deg) tartozó valós'
        '       blade-vég elmozdulást (s_max, tipikusan 5–15 mm),'
        '     - a maximális droplink erőt (szilárdsági ellenőrzéshez).'
        ''
        '3. lépés — Átszámolás ANSYS célmerevségre:'
        '   Ha a CAD/KinematicTools MR_ARB eltér az optimalizálóban használtól,'
        '   a kerékszintű K_roll_ARB [Nm/rad] megtartásához:'
        '     K_1fix_ANSYS [N/m]       = K_roll_ARB [Nm/rad] * (MR_ARB^2 / T^2)'
        '     K_droplink_ANSYS [N/m]   = 2 * K_1fix_ANSYS'
        '     (Vagy közvetlenül: K_új = K_régi * (MR_új / MR_régi)^2)'
        '   Oszd el 1000-rel, hogy [N/mm]-t kapj az ANSYS-hoz!'
        ''
        '4. lépés — Merevség-iteráció ANSYS-ban (Static Structural):'
        '   - Modell: torziós rúd + két blade + csapágyazás/bakok (opcionálisan'
        '     helyi vázmerevséggel). Motion Ratio NINCS a modellben.'
        '   - Terhelés (válassz egyet):'
        '       A) Antiszimmetrikus roll: bal blade-végre +F, jobbra -F'
        '          tangenciálisan; mérd az egyoldali s elmozdulást -> K_dl = F/s.'
        '          Cél: K_droplink_ANSYS [N/mm].'
        '       B) Egyoldalas teszt: egyik blade-vég tangenciálisan fix,'
        '          másikra +F tangenciálisan; mérd s-t -> K_1fix = F/s.'
        '          Cél: K_1fix_ANSYS [N/mm].'
        '   - Ha a merevség ANSYS-ban enyhén változik az elmozdulással'
        '     (geometriai nemlinearitás): mindig a valós üzemi elmozduláson'
        '     (s_max) vett SZELŐMEREVSÉGET (F(s_max) / s_max) használd!'
        '     Fém cső + blade esetén < 5-8% nemlinearitásnál a konstans'
        '     K_ARB a MATLAB-ban teljesen pontos.'
        ''
        '5. lépés — Szilárdsági ellenőrzés ANSYS-ban:'
        '   Itt már a KinematicTools-ból kapott valós 3D droplink-irányú'
        '   maximális erővel (F_droplink = F_tang / cos(beta)) ellenőrizd a'
        '   blade hajlítását, a csapágyerőket és a biztonsági tényezőt.'
        ''
        '6. lépés — Visszaellenőrzés (Suspension 2027 -> Teljes Analízis):'
        '   Írd be az ANSYS-ból kapott valós K_ARB = 2*K_dl*1000 [N/m] értéket'
        '   és töltsd be a KinematicTools valós MR_ARB(x) görbéjét a Calc-ba!'
    };

    ta = uitextarea(gl, 'Value', lines, 'Editable', 'off', ...
        'FontName', 'Consolas', 'FontSize', 11.5);

    btn = uibutton(gl, 'push', 'Text', 'Bezárás', 'FontSize', 12, 'FontWeight', 'bold', ...
        'ButtonPushedFcn', @(~, ~) close(fig));

    if dark_mode
        fig.Color = [0.12 0.13 0.15];
        lbl.FontColor = [0.92 0.94 0.97];
        ta.BackgroundColor = [0.16 0.18 0.21];
        ta.FontColor = [0.90 0.92 0.95];
        btn.BackgroundColor = [0.24 0.27 0.32];
        btn.FontColor = [0.94 0.96 0.98];
    else
        lbl.FontColor = [0.10 0.25 0.45];
    end
end
