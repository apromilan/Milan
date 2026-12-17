function fig = kt_arb_help_dialog(dark_mode)
%KT_ARB_HELP_DIALOG Kattinthato ARB kinematika es ANSYS tervezesi sugo ablak.

    if nargin < 1, dark_mode = false; end

    existing = findall(0, 'Type', 'figure', 'Tag', 'KT_ARB_ANSYS_HELP');
    if ~isempty(existing)
        figure(existing(1));
        fig = existing(1);
        return;
    end

    fig = uifigure('Name', 'ARB Kinematika & ANSYS Tervezési Súgó — KinematicTools', ...
        'Tag', 'KT_ARB_ANSYS_HELP', ...
        'Position', [180 90 860 660]);

    gl = uigridlayout(fig, [3, 1]);
    gl.RowHeight = {42, '1x', 38};
    gl.Padding = [12 10 12 10];
    gl.RowSpacing = 8;

    lbl = uilabel(gl, 'Text', 'ARB 3D Kinematika — Bemenetek, MR értelmezés és ANSYS átadás', ...
        'FontSize', 15, 'FontWeight', 'bold');

    lines = {
        '=========================================================================='
        '1. MIT KELL MEGADNI A KINEMATICTOOLS APP-BAN?'
        '=========================================================================='
        '• ARBType beállítás: none | U (roll stabilizátor) | Z (heave stab.)'
        '• ARB pontok Excel (Inputs/ARB):'
        '    - ARB Droplink Rocker  : droplink bekötési pontja a rockeren'
        '    - ARB Droplink Blade   : droplink bekötési pontja a blade végén'
        '    - ARB Blade Torsion Bar: blade csatlakozása a torziós rúdhoz'
        '    (Z-bar esetén a jobb oldali Blade és Torsion Bar pontokat is meg'
        '    kell adni; ferde torziós tengelynél opcionálisan ARB Torsion Axis.)'
        '• Ebben a mappában NINCS merevség — teljes 3D kinematikai ellenőrzést'
        '  végez heave-ben, kormányzásban és roll-ban.'
        ''
        '=========================================================================='
        '2. MIT JELENT AZ ITT SZÁMOLT ARB_MR_DROPLINK ÉS A 3D DROPLINK SZÖG?'
        '=========================================================================='
        '• A solver teljes 3D-ben tartja állandónak a droplink hosszát, majd a'
        '  blade torziós tengelyre merőleges erőkarjával (r_perp) számolja a'
        '  tangenciális ívhosszt:'
        '    arb_MR_droplink = d(kerékút) / (r_perp * dphi_blade)'
        '• Mivel a droplink 3D szöge beleszól abba, mennyit fordul a blade,'
        '  a 3D szög minden cos(beta) hatása MÁR BENNE VAN az arb_MR_droplink'
        '  értékben!'
        '• Fontos ellenőrzés az ARB riportban:'
        '    - U-bar esetén tiszta heave-ben a csavarodás (twist) legyen ~0 deg,'
        '      roll-ban pedig nagy.'
        '    - Z-bar esetén fordítva: heave-ben csavarodik, roll-ban ~0 deg.'
        ''
        '=========================================================================='
        '3. MIT VIGYÉL ÁT INNEN AZ ANSYS-BA ÉS A SUSPENSION 2027-BE?'
        '=========================================================================='
        '1) A Suspension 2027 (Teljes Analízis / Calc) felé:'
        '   Vidd át az innen kapott valós arb_MR_droplink(z) görbét!'
        ''
        '2) Az ANSYS merevség-iterációhoz:'
        '   - Olvasd ki innen, hogy a tervezési dőlésszögnél (pl. 1–1.5 deg roll)'
        '     mekkora a blade-vég tangenciális elmozdulása: s_max = r_perp * dphi.'
        '   - ANSYS-ban CSAK az ARB szerkezetet (cső + blade + csapágyak)'
        '     modellezd, Motion Ratio NÉLKÜL!'
        '   - A merevséghez TISZTÁN TANGENCIÁLIS erőt adj a blade végére:'
        '       * Antiszimmetrikus roll (+F / -F, egyoldali s): K_dl = F / s'
        '         --> Suspension 2027-be írandó: K_ARB = 2 * K_dl * 1000 [N/m]'
        '       * 1 blade fix, másikon +F (elmozdulás s):       K_1fix = F / s'
        '         --> Suspension 2027-be írandó: K_ARB = 4 * K_1fix * 1000 [N/m]'
        '   - Ha ANSYS-ban enyhén nemlineáris az F(s) görbe, az s_max pontban'
        '     vett szelőmerevséget (F(s_max) / s_max) vidd át a MATLAB-ba.'
        ''
        '3) Az ANSYS szilárdsági ellenőrzéshez:'
        '   - Itt már a valós 3D droplink irányú erőt (droplink_force) add rá'
        '     a blade végére, hogy a tengelyirányú / radiális csapágyterhelés és'
        '     a blade hajlítása is benne legyen a feszültséganalízisben!'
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
