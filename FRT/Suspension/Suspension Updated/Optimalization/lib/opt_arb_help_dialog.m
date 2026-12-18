function fig = opt_arb_help_dialog(dark_mode)
%OPT_ARB_HELP_DIALOG Kattinthato ARB optimalizalas es ANSYS tervezesi sugo ablak.

    if nargin < 1, dark_mode = false; end

    existing = findall(0, 'Type', 'figure', 'Tag', 'OPT_ARB_ANSYS_HELP');
    if ~isempty(existing)
        figure(existing(1));
        fig = existing(1);
        return;
    end

    fig = uifigure('Name', 'ARB Optimalizálás & ANSYS Tervezési Súgó — Optimalization', ...
        'Tag', 'OPT_ARB_ANSYS_HELP', ...
        'Position', [180 90 860 660]);

    gl = uigridlayout(fig, [3, 1]);
    gl.RowHeight = {42, '1x', 38};
    gl.Padding = [12 10 12 10];
    gl.RowSpacing = 8;

    lbl = uilabel(gl, 'Text', 'ARB Kinematikai Optimalizálás — Bemenetek és ANSYS kapcsolat', ...
        'FontSize', 15, 'FontWeight', 'bold');

    lines = {
        '=========================================================================='
        '1. MIT OPTIMALIZÁL ÉS MIT KELL MEGADNI EBBEN AZ APPBAN?'
        '=========================================================================='
        '• Ebben a mappában NINCS ARB merevség — kizárólag kinematikai'
        '  áttétel-optimalizálás történik:'
        '    - Optimalizált változók:'
        '        1) "ARB Droplink Rocker" pont helyzete a rocker síkjában,'
        '        2) "ARB Droplink Blade" kezdeti elforgatási szöge a torziós'
        '           tengely körül (nem kell függőlegesen állnia, r_blade fix,'
        '           az ARB beállítások fülön ki/bekapcsolható).'
        '    - Bemenetek:'
        '        1) ARB pontok Excel (ARB Droplink Rocker, ARB Droplink Blade,'
        '           ARB Blade Torsion Bar).'
        '        2) ARB Target Excel (ARB_Motion_Ratio(z) célgörbe, amely a'
        '           Suspension 2027 appból exportálható).'
        '• Az ARB Motion Ratio pontos definíciója (3D-ben egzakt):'
        '    MR_ARB = |dz_kerék| / (r_perp * |dphi_blade|)'
        '    ahol r_perp a blade-vég torziós tengelyre merőleges erőkarja,'
        '    dphi_blade pedig a teljes 3D droplink kényszerből számolt elfordulás.'
        ''
        '=========================================================================='
        '2. MIRE ÉRDEMES OPTIMALIZÁLNI AZ ARB-T?'
        '=========================================================================='
        '• Roll (U-bar) stabilizátornál a cél egy LAPOS, EGYENLETES MR_ARB(z)'
        '  görbe és jó erőátadási szög (ne feszüljön / ne akadjon be a droplink).'
        '• Miért lapos görbe? Mert tiszta dőlésben (roll) az egyik kerék +x-et,'
        '  a másik -x-et mozdul, és a két oldal sorba van kötve: egy lineárisan'
        '  emelkedő/csökkenő MR görbe meredeksége első rendben kiejti egymást!'
        '• A Suspension 2027 optimalizálója ezért roll ARB-nél eleve lapos,'
        '  konstans MR_ARB célgörbét exportál.'
        ''
        '=========================================================================='
        '3. 3D DROPLINK SZÖG ÉS ANSYS KAPCSOLAT'
        '=========================================================================='
        '• Ha a droplink a valóságban NEM a blade forgási síkjában mozog:'
        '  A MATLAB itt teljes 3D-ben oldja meg a droplinket, ezért a 3D szög'
        '  minden cos(beta) hatása MÁR BENNE VAN az MR_ARB görbében!'
        '• ANSYS-ban ezért:'
        '    1) NE modellezd a futómű mozgásviszonyát.'
        '    2) A merevség-iterációnál TISZTÁN TANGENCIÁLISAN (a blade-karra'
        '       és torziós tengelyre merőlegesen) terheld a blade végét.'
        '    3) Az ANSYS célmerevség a Suspension 2027 átadási lapjából:'
        '         - Antiszimmetrikus (+F / -F, egyoldali s): K_dl = K_ARB / 2'
        '         - Egyik oldal fix, másikon +F:             K_1fix = K_ARB / 4'
        '       Ha az itt elért végleges MR_ARB eltér a Suspension 2027'
        '       referenciájától, a célmerevség átszámolása:'
        '         K_új = K_régi * (MR_végleges / MR_régi)^2'
        '    4) A szelőmerevséget a valós üzemi blade-elmozduláson (pl. 1-1.5 deg'
        '       rollhoz tartozó s_max-on) mérd ki ANSYS-ban.'
        '    5) Végül a KinematicTools-ban ellenőrizd a teljes 3D mozgást,'
        '       és a kapott valós MR_ARB(x) görbét + ANSYS K_ARB-t vidd vissza'
        '       a Suspension 2027 Teljes Analízis (Calc) fülére.'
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
