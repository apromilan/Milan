classdef Suspension2027_App < matlab.apps.AppBase
%SUSPENSION2027_APP Egyseges, 5-lepeses tervezesi workflow MATLAB App (Suspension 2027).
%   Inditas: Suspension2027_App
%   Tervezesi workflow (5 fo ful, balrol jobbra):
%     1. Bemenetek & Setup (Verziozott) — Jarmu/Setup/Optim parameterek, Damper matrix, 4 MR Excel
%     2. Koncepcio & Elomeretezes       — Roll Center & GLT, Rugo/MR Terkep, Negyedjarmu A_RMS
%     3. Teljes Jarmu Analizis          — 6 duplikaciomentes ful + Setup Osszehasonlito
%     4. Optimalizalo (fmincon)         — Automatikus rugo/MR/ARB/RC kereso + 1-kattintasos atvetel
%     5. Mentett Verziok (History)      — Korabbi futasok betoltese es kezelese

    properties (Access = public)
        UIFigure matlab.ui.Figure
    end

    properties (Access = private)
        % Felso vezerlosav (csak 1 legordulo: DAA | Multilink)
        dd_model     matlab.ui.control.DropDown
        edt_note     matlab.ui.control.EditField
        btn_run      matlab.ui.control.Button
        btn_stop     matlab.ui.control.Button
        lbl_status   matlab.ui.control.Label
        sw_dark      matlab.ui.control.Switch
        is_dark      logical = false

        % 5 workflow ful
        tg_main      matlab.ui.container.TabGroup
        tab_s1       matlab.ui.container.Tab
        tab_s2       matlab.ui.container.Tab
        tab_s3       matlab.ui.container.Tab
        tab_s4       matlab.ui.container.Tab
        tab_s5       matlab.ui.container.Tab

        % 1. lepes: Verziozott bemenetek & szerkesztok
        dd_veh       matlab.ui.control.DropDown
        dd_damp      matlab.ui.control.DropDown
        dd_mr_sf     matlab.ui.control.DropDown
        dd_mr_sr     matlab.ui.control.DropDown
        dd_mr_af     matlab.ui.control.DropDown
        dd_mr_ar     matlab.ui.control.DropDown

        grp_btns     cell = {}
        cur_grp      char = 'Setup'
        tbl_params   matlab.ui.control.Table

        mr_btns      cell = {}
        cur_mr_fld   char = 'Spring_F'
        tbl_mr       matlab.ui.control.Table
        ax_mr        matlab.ui.control.UIAxes
        tbl_damp     matlab.ui.control.Table

        % 2. lepes: Koncepcio panel API
        concept_api  = []

        % 3. lepes: Teljes jarmu analizis kontener
        gl_calc_body matlab.ui.container.GridLayout

        % 4. lepes: Optimalizalo kontener + log
        lbl_opt_prog matlab.ui.control.Label
        txt_opt_log  matlab.ui.control.TextArea
        gl_opt_body  matlab.ui.container.GridLayout

        % 5. lepes: History
        dd_hist      matlab.ui.control.DropDown
        gl_hist_body matlab.ui.container.GridLayout
        hist_map

        % Elo allapot
        cfg          struct
        C_mat        double
        mr_curves    struct
    end

    methods (Access = public)
        function app = Suspension2027_App()
            addpath(fullfile(fileparts(mfilename('fullpath')), 'lib'));
            sd_mr_io().seed_defaults();
            sd_params_io().seed_defaults();

            app.cfg       = sd_params_io().default_params();
            app.C_mat     = sd_params_io().default_damper();
            app.mr_curves = sd_mr_io().default_curves();

            app.buildUI();
            app.refreshAllInputLists(true);
            app.loadAllInputs();
            app.selectParamGroup('Setup');
            app.selectMRField('Spring_F');
            app.scanHistory();

            if nargout == 0
                clear app;
            end
        end
    end

    methods (Access = private)
        function buildUI(app)
            app.UIFigure = uifigure('Name', 'Suspension 2027 — Tervezési Workflow App', ...
                'WindowState', 'maximized');

            gl_root = uigridlayout(app.UIFigure, [2, 1]);
            gl_root.RowHeight = {50, '1x'};
            gl_root.Padding = [6 6 6 6]; gl_root.RowSpacing = 5;

            % --- KOMPAKT FELSO VEZERLOSAV ---
            pnl_top = uipanel(gl_root); pnl_top.Layout.Row = 1;
            gl_top = uigridlayout(pnl_top, [1, 9]);
            gl_top.ColumnWidth = {55, 105, 75, 155, 200, 80, '1x', 145, 125};
            gl_top.Padding = [8 6 8 6]; gl_top.ColumnSpacing = 8;

            uilabel(gl_top, 'Text', 'Típus:', 'FontWeight', 'bold', 'FontSize', 12, 'HorizontalAlignment', 'right');
            app.dd_model = uidropdown(gl_top, 'Items', {'DAA', 'Multilink'}, 'Value', 'DAA', ...
                'FontWeight', 'bold', 'FontSize', 12, 'ValueChangedFcn', @(~, ~) app.onModelChanged());

            uilabel(gl_top, 'Text', 'Megjegyzés:', 'FontSize', 11, 'HorizontalAlignment', 'right');
            app.edt_note = uieditfield(gl_top, 'text', 'Placeholder', 'pl. v1 setup...', 'FontSize', 11);

            app.btn_run = uibutton(gl_top, 'push', 'Text', '▶ Aktuális lépés futtatása', ...
                'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.runActiveStep());
            app.btn_stop = uibutton(gl_top, 'push', 'Text', '■ Stop', ...
                'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.78 0.20 0.20], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) setappdata(0, 'SD_STOP_FLAG', true));

            app.lbl_status = uilabel(gl_top, 'Text', '1. Bemenetek -> 2. Koncepció -> 3. Teljes Analízis -> 4. Optimalizáló', ...
                'FontSize', 11, 'FontWeight', 'bold', 'FontColor', [0.15 0.35 0.55]);

            uibutton(gl_top, 'push', 'Text', '? ARB & ANSYS Súgó', ...
                'FontSize', 11, 'FontWeight', 'bold', 'BackgroundColor', [0.18 0.44 0.72], 'FontColor', 'w', ...
                'Tooltip', 'ARB merevség definíciók (K_ARB, K_droplink, K_1fix) és ANSYS tervezési menet', ...
                'ButtonPushedFcn', @(~, ~) sd_arb_help_dialog(strcmp(app.sw_dark.Value, 'Be')));

            gl_dk = uigridlayout(gl_top, [1, 2]); gl_dk.ColumnWidth = {48, 72}; gl_dk.Padding = [0 0 0 0];
            uilabel(gl_dk, 'Text', 'Dark:', 'FontSize', 11, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
            app.sw_dark = uiswitch(gl_dk, 'slider', 'Items', {'Ki', 'Be'}, 'Value', 'Ki', ...
                'ValueChangedFcn', @(src, ~) app.setDarkMode(strcmp(src.Value, 'Be')));

            % --- 5 WORKFLOW FUL ---
            app.tg_main = uitabgroup(gl_root); app.tg_main.Layout.Row = 2;
            app.tab_s1 = uitab(app.tg_main, 'Title', '1. Bemenetek & Setup');
            app.tab_s2 = uitab(app.tg_main, 'Title', '2. Koncepció & Előméretezés');
            app.tab_s3 = uitab(app.tg_main, 'Title', '3. Teljes Jármű Analízis');
            app.tab_s4 = uitab(app.tg_main, 'Title', '4. Optimalizáló (fmincon)');
            app.tab_s5 = uitab(app.tg_main, 'Title', '5. Mentett Verziók');

            app.buildStep1Inputs();
            app.buildStep2Concept();
            app.buildStep3Calc();
            app.buildStep4Optim();
            app.buildStep5History();
        end

        %% ==================== 1. LEPES: BEMENETEK & SETUP ====================
        function buildStep1Inputs(app)
            gl = uigridlayout(app.tab_s1, [2, 1]);
            gl.RowHeight = {112, '1x'}; gl.Padding = [6 6 6 6]; gl.RowSpacing = 6;

            % Kompakt verziozott fajlsav (egysorban a fajlok, masodik sorban az akciogombok)
            pnl_f = uipanel(gl, 'Title', 'Verziózott Bemeneti Fájlok (MR nevek = Optimalization/Inputs/Targets)', 'FontWeight', 'bold');
            gf = uigridlayout(pnl_f, [3, 6]);
            gf.RowHeight = {18, 26, 28};
            gf.ColumnWidth = {'1x', '1x', '1x', '1x', '1x', '1x'};
            gf.Padding = [6 4 6 4]; gf.RowSpacing = 3; gf.ColumnSpacing = 5;

            uilabel(gf, 'Text', 'Jármű Paraméterek:',  'FontWeight', 'bold', 'FontSize', 10);
            uilabel(gf, 'Text', 'Damper Mátrix:',      'FontWeight', 'bold', 'FontSize', 10);
            uilabel(gf, 'Text', 'Front Rocker MR:',    'FontWeight', 'bold', 'FontSize', 10);
            uilabel(gf, 'Text', 'Rear Rocker MR:',     'FontWeight', 'bold', 'FontSize', 10);
            uilabel(gf, 'Text', 'Front ARB MR:',       'FontWeight', 'bold', 'FontSize', 10);
            uilabel(gf, 'Text', 'Rear ARB MR:',        'FontWeight', 'bold', 'FontSize', 10);

            app.dd_veh   = uidropdown(gf, 'Items', {'-'}, 'FontSize', 10, 'ValueChangedFcn', @(~, ~) app.loadVehicleFile());
            app.dd_damp  = uidropdown(gf, 'Items', {'-'}, 'FontSize', 10, 'ValueChangedFcn', @(~, ~) app.loadDamperFile());
            app.dd_mr_sf = uidropdown(gf, 'Items', {'-'}, 'FontSize', 10, 'ValueChangedFcn', @(~, ~) app.loadMRFiles());
            app.dd_mr_sr = uidropdown(gf, 'Items', {'-'}, 'FontSize', 10, 'ValueChangedFcn', @(~, ~) app.loadMRFiles());
            app.dd_mr_af = uidropdown(gf, 'Items', {'-'}, 'FontSize', 10, 'ValueChangedFcn', @(~, ~) app.loadMRFiles());
            app.dd_mr_ar = uidropdown(gf, 'Items', {'-'}, 'FontSize', 10, 'ValueChangedFcn', @(~, ~) app.loadMRFiles());

            uibutton(gf, 'push', 'Text', '💾 Jármű mentés', 'FontSize', 10, ...
                'BackgroundColor', [0.18 0.45 0.78], 'FontColor', 'w', 'ButtonPushedFcn', @(~, ~) app.saveVehicleExcel());
            uibutton(gf, 'push', 'Text', '💾 Damper mentés', 'FontSize', 10, ...
                'ButtonPushedFcn', @(~, ~) app.saveDamperExcel());
            uibutton(gf, 'push', 'Text', '💾 MR mentés (új ver.)', 'FontSize', 10, ...
                'BackgroundColor', [0.18 0.45 0.78], 'FontColor', 'w', 'ButtonPushedFcn', @(~, ~) app.saveMRExcels(false));
            uibutton(gf, 'push', 'Text', '↙ Import Opt-ból', 'FontSize', 10, ...
                'ButtonPushedFcn', @(~, ~) app.importFromOptimalization());
            uibutton(gf, 'push', 'Text', '↗ Export Opt-ba', 'FontSize', 10, 'FontWeight', 'bold', ...
                'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w', 'ButtonPushedFcn', @(~, ~) app.saveMRExcels(true));
            uibutton(gf, 'push', 'Text', '↻ Frissítés / 4-in-1', 'FontSize', 10, ...
                'ButtonPushedFcn', @(~, ~) app.refreshAllInputLists(false));

            % Fo szerkeszto terulet: Bal = Parameterek, Jobb = MR gorbek + Damper matrix
            gb = uigridlayout(gl, [1, 2]);
            gb.ColumnWidth = {'1.15x', '1x'}; gb.Padding = [0 0 0 0]; gb.ColumnSpacing = 8;

            % Bal panel: Parameterek gombos csoportvalaszto + Target Preset gombok (legordulo nelkul!)
            pnl_p = uipanel(gb, 'Title', 'Jármű, Setup, Célok & Optimalizáló Paraméterek', 'FontWeight', 'bold');
            gp = uigridlayout(pnl_p, [3, 1]); gp.RowHeight = {28, 28, '1x'}; gp.Padding = [6 6 6 6]; gp.RowSpacing = 4;

            % Target Preset sor (1 kattintas!)
            pbar = uigridlayout(gp, [1, 4]);
            pbar.ColumnWidth = {95, '1x', '1.35x', '1x'}; pbar.Padding = [0 0 0 0]; pbar.ColumnSpacing = 4;
            uilabel(pbar, 'Text', 'Target Preset:', 'FontWeight', 'bold', 'FontSize', 10);
            uibutton(pbar, 'push', 'Text', 'Aero (50/30/20)', 'FontSize', 10, 'FontWeight', 'bold', ...
                'BackgroundColor', [0.16 0.50 0.78], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.applyTargetPreset('Aero'));
            uibutton(pbar, 'push', 'Text', 'Reaktív / Szlalom (OPT RC)', 'FontSize', 10, 'FontWeight', 'bold', ...
                'BackgroundColor', [0.82 0.42 0.10], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.applyTargetPreset('Reaktiv'));
            uibutton(pbar, 'push', 'Text', 'Tapadás (Huplis)', 'FontSize', 10, 'FontWeight', 'bold', ...
                'BackgroundColor', [0.22 0.56 0.34], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.applyTargetPreset('Tapadas'));

            grps = {'Setup', 'Jármű', 'Aero', 'Célok', 'Súlyok', 'Optim', 'Összes'};
            gbar = uigridlayout(gp, [1, numel(grps) + 1]);
            gbar.ColumnWidth = [repmat({'1x'}, 1, numel(grps)), {68}]; gbar.Padding = [0 0 0 0]; gbar.ColumnSpacing = 3;
            app.grp_btns = cell(1, numel(grps));
            for k = 1:numel(grps)
                nm = grps{k};
                app.grp_btns{k} = uibutton(gbar, 'push', 'Text', nm, 'FontSize', 10, ...
                    'ButtonPushedFcn', @(~, ~) app.selectParamGroup(nm));
            end
            uibutton(gbar, 'push', 'Text', 'Alapért.', 'FontSize', 10, 'ButtonPushedFcn', @(~, ~) app.resetParams());

            app.tbl_params = uitable(gp, 'ColumnName', {'Csoport', 'Paraméter', 'Érték', 'Egység', 'Leírás'}, ...
                'ColumnWidth', {55, 130, 115, 55, '1x'}, 'ColumnEditable', [false false true false false], ...
                'RowName', {}, 'FontSize', 11, 'CellEditCallback', @(~, ~) app.onParamsEdited());

            % Jobb panel: Felul MR gorbek + szerkeszto, Alul Damper 4x6 matrix
            gr = uigridlayout(gb, [2, 1]);
            gr.RowHeight = {'1.45x', '0.75x'}; gr.Padding = [0 0 0 0]; gr.RowSpacing = 6;

            pnl_mr = uipanel(gr, 'Title', 'Motion Ratio Görbék (4 görbe előnézet + helyben szerkeszthető)', 'FontWeight', 'bold');
            gmr = uigridlayout(pnl_mr, [1, 2]); gmr.ColumnWidth = {'0.58x', '1.42x'}; gmr.Padding = [4 4 4 4]; gmr.ColumnSpacing = 6;

            gmrl = uigridlayout(gmr, [2, 1]); gmrl.RowHeight = {28, '1x'}; gmrl.Padding = [0 0 0 0]; gmrl.RowSpacing = 4;
            mb_bar = uigridlayout(gmrl, [1, 4]); mb_bar.Padding = [0 0 0 0]; mb_bar.ColumnSpacing = 2;
            mr_lbls = {'Sp F', 'Sp R', 'ARB F', 'ARB R'};
            mr_flds = {'Spring_F', 'Spring_R', 'ARB_F', 'ARB_R'};
            app.mr_btns = cell(1, 4);
            for k = 1:4
                fld = mr_flds{k};
                app.mr_btns{k} = uibutton(mb_bar, 'push', 'Text', mr_lbls{k}, 'FontSize', 10, ...
                    'ButtonPushedFcn', @(~, ~) app.selectMRField(fld));
            end
            app.tbl_mr = uitable(gmrl, 'ColumnName', {'Z [mm]', 'MR'}, ...
                'ColumnWidth', {62, '1x'}, 'ColumnEditable', [false true], 'RowName', {}, 'FontSize', 10, ...
                'CellEditCallback', @(~, evt) app.onMREdited(evt));

            app.ax_mr = uiaxes(gmr);

            pnl_dm = uipanel(gr, 'Title', 'Damper Mátrix [N·s/m] (4 rezsim × 6 click — szerkeszthető)', 'FontWeight', 'bold');
            gdm = uigridlayout(pnl_dm, [1, 1]); gdm.Padding = [4 4 4 4];
            app.tbl_damp = uitable(gdm, 'ColumnName', {'Rezsim', 'Cl 1', 'Cl 2', 'Cl 3', 'Cl 4', 'Cl 5', 'Cl 6'}, ...
                'ColumnEditable', [false true true true true true true], 'RowName', {}, 'FontSize', 11, ...
                'CellEditCallback', @(~, ~) app.onDamperEdited());
        end

        %% ==================== 2. LEPES: KONCEPCIO & ELOMERETEZES ====================
        function buildStep2Concept(app)
            gl = uigridlayout(app.tab_s2, [1, 1]); gl.Padding = [4 4 4 4];
            app.concept_api = sd_concept_panel(gl, @() app.getLiveContext(), @(m, c) app.setStatus(m, c));
        end

        %% ==================== 3. LEPES: TELJES JARMU ANALIZIS ====================
        function buildStep3Calc(app)
            app.gl_calc_body = uigridlayout(app.tab_s3, [1, 1]); app.gl_calc_body.Padding = [4 4 4 4];
            uilabel(app.gl_calc_body, 'Text', 'Kattints a "▶ Aktuális lépés futtatása" gombra a Teljes Jármű Analízis elindításához!', ...
                'HorizontalAlignment', 'center', 'FontSize', 14);
        end

        %% ==================== 4. LEPES: OPTIMALIZALO ====================
        function buildStep4Optim(app)
            gl = uigridlayout(app.tab_s4, [2, 1]);
            gl.RowHeight = {88, '1x'}; gl.Padding = [6 6 6 6]; gl.RowSpacing = 6;

            pnl_log = uipanel(gl, 'Title', 'Optimalizáló Állapot & Napló (Optim paraméterek az 1. lépés "Optim" gombja alatt)', 'FontWeight', 'bold');
            glog = uigridlayout(pnl_log, [2, 1]); glog.RowHeight = {20, '1x'}; glog.Padding = [4 2 4 4];
            app.lbl_opt_prog = uilabel(glog, 'Text', 'Kész. Kattints a "▶ Aktuális lépés futtatása" gombra ezen a fülön az fmincon optimalizáláshoz!', ...
                'FontWeight', 'bold', 'FontSize', 11);
            app.txt_opt_log = uitextarea(glog, 'Editable', 'off', 'FontName', 'Consolas', 'FontSize', 10, 'Value', {''});

            app.gl_opt_body = uigridlayout(gl, [1, 1]); app.gl_opt_body.Padding = [0 0 0 0];
            uilabel(app.gl_opt_body, 'Text', 'Még nincs lefuttatott optimalizálás.', 'HorizontalAlignment', 'center', 'FontSize', 14);
        end

        %% ==================== 5. LEPES: MENTETT VERZIOK ====================
        function buildStep5History(app)
            gl = uigridlayout(app.tab_s5, [2, 1]);
            gl.RowHeight = {44, '1x'}; gl.Padding = [6 6 6 6]; gl.RowSpacing = 6;

            bar = uigridlayout(gl, [1, 5]);
            bar.ColumnWidth = {130, '1x', 115, 95, 95}; bar.Padding = [0 2 0 2];
            uilabel(bar, 'Text', 'Mentett verziók:', 'FontWeight', 'bold', 'FontSize', 12);
            app.dd_hist = uidropdown(bar, 'Items', {'-'}, 'FontSize', 11);
            uibutton(bar, 'push', 'Text', 'Betöltés', 'FontWeight', 'bold', 'ButtonPushedFcn', @(~, ~) app.loadHistoryItem());
            uibutton(bar, 'push', 'Text', 'Frissítés', 'ButtonPushedFcn', @(~, ~) app.scanHistory());
            uibutton(bar, 'push', 'Text', 'Törlés', 'BackgroundColor', [0.75 0.2 0.2], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.deleteHistoryItem());

            app.gl_hist_body = uigridlayout(gl, [1, 1]); app.gl_hist_body.Padding = [0 0 0 0];
            uilabel(app.gl_hist_body, 'Text', 'Válassz egy mentett verziót és kattints a Betöltés gombra.', ...
                'HorizontalAlignment', 'center', 'FontSize', 13);
        end

        %% ==================== KONTEXTUS-ALAPU FUTTATAS ====================
        function runActiveStep(app)
            app.onParamsEdited();
            app.onDamperEdited();
            sel = app.tg_main.SelectedTab;

            if sel == app.tab_s2
                app.concept_api.run_active();
                if app.is_dark, sd_apply_theme(app.UIFigure, true); end
            elseif sel == app.tab_s4
                app.runOptimizer();
            else
                % 1. vagy 3. (vagy 5.) fulrol a 3. lepes (Teljes Jarmu Analizis) indul
                app.tg_main.SelectedTab = app.tab_s3;
                app.runFullCalc();
            end
        end

        function runFullCalc(app)
            mdl  = app.dd_model.Value;
            note = app.edt_note.Value;
            app.setStatus('Teljes Jármű Analízis futtatása...', [0.80 0.45 0.05]);
            drawnow;
            try
                res = sd_run_calc(app.cfg, app.C_mat, app.mr_curves, mdl, note, true);
                sd_results_calc_panel(app.gl_calc_body, res, @() app.getLiveContext());
                app.scanHistory();
                if app.is_dark, sd_apply_theme(app.UIFigure, true); end
                app.setStatus(sprintf('Analízis kész (%.3f s) | Phi=%.3f° | MN=%.3f%% | TLTD=%.3f%% | f=%.3f/%.3f Hz', ...
                    res.elapsed, res.M.phiF_deg, res.M.MN, res.M.TLTD, res.M.fF, res.M.fR), [0.15 0.55 0.25]);
            catch err
                app.setStatus(['Hiba: ' err.message], [0.75 0.15 0.15]);
            end
        end

        function runOptimizer(app)
            mdl  = app.dd_model.Value;
            note = app.edt_note.Value;
            app.txt_opt_log.Value = {sprintf('[%s] Optimalizálás indítása (%s)...', datestr(now, 'HH:MM:SS'), mdl)}; %#ok<TNOW1,DATST>
            app.setStatus('Optimalizáló fut... (■ Stop gombbal megállítható)', [0.80 0.45 0.05]);
            drawnow;
            try
                res = sd_run_optim(app.cfg, app.C_mat, mdl, note, @(msg, ~, ~) app.onOptimProg(msg));
                sd_results_optim_panel(app.gl_opt_body, res, @(rk) app.applyOptimRank(rk), @(rk) app.exportOptimRankToOpt(rk));
                app.scanHistory();
                if app.is_dark, sd_apply_theme(app.UIFigure, true); end
                app.setStatus(sprintf('Optimalizálás kész (%.3f s) | Megfelelő: %d/%d | Rang 1 J=%.3f', ...
                    res.elapsed, res.n_feasible, res.n_cases, res.ranked(1).E.J), [0.15 0.55 0.25]);
            catch err
                app.setStatus(['Optimalizáló hiba: ' err.message], [0.75 0.15 0.15]);
            end
        end

        function onOptimProg(app, msg)
            app.lbl_opt_prog.Text = msg;
            lines = app.txt_opt_log.Value;
            lines{end+1, 1} = msg;
            if numel(lines) > 150, lines = lines(end-120:end); end
            app.txt_opt_log.Value = lines;
            try, scroll(app.txt_opt_log, 'bottom'); catch, end
            drawnow limitrate;
        end

        %% ==================== BEMENETEK & VERZIOKEZELES ====================
        function refreshAllInputLists(app, select_latest)
            p = sd_paths();
            mdl = app.dd_model.Value;
            app.setDD(app.dd_veh,   sd_list_input_files(p.veh_dir,    'Vehicle_Params'), select_latest);
            app.setDD(app.dd_damp,  sd_list_input_files(p.damper_dir, 'Damper_Matrix'),  select_latest);
            app.setDD(app.dd_mr_sf, sd_list_input_files(p.mr_dir, [mdl '_Front_Rocker_Targets']), select_latest);
            app.setDD(app.dd_mr_sr, sd_list_input_files(p.mr_dir, [mdl '_Rear_Rocker_Targets']),  select_latest);
            app.setDD(app.dd_mr_af, sd_list_input_files(p.mr_dir, [mdl '_Front_ARB_Targets']),    select_latest);
            app.setDD(app.dd_mr_ar, sd_list_input_files(p.mr_dir, [mdl '_Rear_ARB_Targets']),     select_latest);
        end

        function setDD(~, dd, items, select_latest)
            if isempty(items), items = {'-'}; end
            prev = dd.Value;
            dd.Items = items;
            if ~select_latest && any(strcmp(items, prev))
                dd.Value = prev;
            else
                dd.Value = items{end};
            end
        end

        function onModelChanged(app)
            app.refreshAllInputLists(true);
            app.loadMRFiles();
            app.setStatus(sprintf('Futómű típus váltva: %s', app.dd_model.Value), [0.15 0.35 0.55]);
        end

        function loadAllInputs(app)
            app.loadVehicleFile();
            app.loadDamperFile();
            app.loadMRFiles();
        end

        function loadVehicleFile(app)
            p = sd_paths(); pio = sd_params_io();
            if strcmp(app.dd_veh.Value, '-'), app.cfg = pio.default_params();
            else, app.cfg = pio.read_params_excel(fullfile(p.veh_dir, app.dd_veh.Value)); end
            app.populateParamsTable();
        end

        function saveVehicleExcel(app)
            p = sd_paths(); pio = sd_params_io();
            app.onParamsEdited();
            outp = pio.write_params_excel(p.veh_dir, 'Vehicle_Params', app.cfg, true);
            app.refreshAllInputLists(false);
            [~, fn, ex] = fileparts(outp);
            app.dd_veh.Value = [fn ex];
            app.setStatus(['Mentve: ' fn ex], [0.15 0.55 0.25]);
        end

        function loadDamperFile(app)
            p = sd_paths(); pio = sd_params_io();
            if strcmp(app.dd_damp.Value, '-'), app.C_mat = pio.default_damper();
            else, app.C_mat = pio.read_damper_excel(fullfile(p.damper_dir, app.dd_damp.Value)); end
            app.tbl_damp.Data = [{'LSR'; 'LSC'; 'HSR'; 'HSC'}, sd_fmt3(num2cell(app.C_mat))];
        end

        function onDamperEdited(app)
            d = app.tbl_damp.Data;
            for r = 1:4
                for c = 1:6
                    v = sd_parse_num(d{r, c+1});
                    if isfinite(v)
                        app.C_mat(r, c) = v;
                        d{r, c+1} = sd_fmt3(v);
                    end
                end
            end
            app.tbl_damp.Data = d;
        end

        function saveDamperExcel(app)
            p = sd_paths(); pio = sd_params_io();
            app.onDamperEdited();
            outp = pio.write_damper_excel(p.damper_dir, 'Damper_Matrix', app.C_mat, true);
            app.refreshAllInputLists(false);
            [~, fn, ex] = fileparts(outp);
            app.dd_damp.Value = [fn ex];
            app.setStatus(['Mentve: ' fn ex], [0.15 0.55 0.25]);
        end

        function loadMRFiles(app)
            p = sd_paths(); mio = sd_mr_io();
            [x1, y1] = mio.read_curve(fullfile(p.mr_dir, app.dd_mr_sf.Value), 'Rocker', 1.0);
            [x2, y2] = mio.read_curve(fullfile(p.mr_dir, app.dd_mr_sr.Value), 'Rocker', 1.0);
            [x3, y3] = mio.read_curve(fullfile(p.mr_dir, app.dd_mr_af.Value), 'ARB',    2.0);
            [x4, y4] = mio.read_curve(fullfile(p.mr_dir, app.dd_mr_ar.Value), 'ARB',    1.5);
            app.mr_curves = struct('x', x1, 'Spring_F', y1, ...
                'Spring_R', interp1(x2, y2, x1, 'pchip', 'extrap'), ...
                'ARB_F',    interp1(x3, y3, x1, 'pchip', 'extrap'), ...
                'ARB_R',    interp1(x4, y4, x1, 'pchip', 'extrap'));
            app.populateMRTable();
            app.updateMRPlot();
        end

        function selectParamGroup(app, grp)
            app.onParamsEdited();
            app.cur_grp = grp;
            for k = 1:numel(app.grp_btns)
                b = app.grp_btns{k};
                if strcmp(b.Text, grp)
                    b.FontWeight = 'bold'; b.BackgroundColor = [0.18 0.45 0.78]; b.FontColor = 'w';
                else
                    b.FontWeight = 'normal'; b.BackgroundColor = [0.94 0.94 0.94]; b.FontColor = 'k';
                end
            end
            app.populateParamsTable();
        end

        function populateParamsTable(app)
            app.tbl_params.Data = sd_params_io().params_to_rows(app.cfg, app.cur_grp);
        end

        function onParamsEdited(app)
            if ~isempty(app.tbl_params) && isvalid(app.tbl_params) && ~isempty(app.tbl_params.Data)
                app.cfg = sd_params_io().rows_to_params(app.cfg, app.tbl_params.Data);
            end
        end

        function resetParams(app)
            app.cfg = sd_params_io().default_params();
            app.populateParamsTable();
            app.setStatus('Alapértelmezett paraméterek visszaállítva.', [0.15 0.35 0.55]);
        end

        function applyTargetPreset(app, preset_name)
            app.onParamsEdited();
            app.cfg = sd_params_io().get_preset(preset_name, app.cfg);
            app.populateParamsTable();
            if strcmpi(preset_name, 'Reaktiv')
                app.setStatus('Target Preset betöltve: Reaktív / Szlalom (OPT_RC=1, W_trans=0.50, zeta_roll~0.7)!', [0.80 0.40 0.08]);
            elseif strcmpi(preset_name, 'Aero')
                app.setStatus('Target Preset betöltve: Aero (W_aero = 0.50, RC = 25..60 / 40..85 mm)!', [0.15 0.45 0.75]);
            else
                app.setStatus('Target Preset betöltve: Mechanikai Tapadás / Huplis (W_grip = 0.60)!', [0.15 0.55 0.25]);
            end
        end

        function selectMRField(app, fld)
            app.cur_mr_fld = fld;
            flds = {'Spring_F', 'Spring_R', 'ARB_F', 'ARB_R'};
            for k = 1:4
                b = app.mr_btns{k};
                if strcmp(flds{k}, fld)
                    b.FontWeight = 'bold'; b.BackgroundColor = [0.18 0.45 0.78]; b.FontColor = 'w';
                else
                    b.FontWeight = 'normal'; b.BackgroundColor = [0.94 0.94 0.94]; b.FontColor = 'k';
                end
            end
            app.populateMRTable();
        end

        function populateMRTable(app)
            app.tbl_mr.Data = [sd_fmt3(app.mr_curves.x(:)), sd_fmt3(app.mr_curves.(app.cur_mr_fld)(:))];
        end

        function onMREdited(app, evt)
            r = evt.Indices(1);
            val = sd_parse_num(evt.NewData);
            if ~isfinite(val)
                app.populateMRTable();
                return;
            end
            app.tbl_mr.Data{r, 2} = sd_fmt3(val);
            app.mr_curves.(app.cur_mr_fld)(r) = val;
            app.updateMRPlot();
        end

        function updateMRPlot(app)
            ax = app.ax_mr; cla(ax); hold(ax, 'on'); grid(ax, 'on');
            x = app.mr_curves.x;
            plot(ax, x, app.mr_curves.Spring_F, 'b-',  'LineWidth', 1.8, 'DisplayName', 'Front Rocker');
            plot(ax, x, app.mr_curves.Spring_R, 'r-',  'LineWidth', 1.8, 'DisplayName', 'Rear Rocker');
            plot(ax, x, app.mr_curves.ARB_F,    'b--', 'LineWidth', 1.5, 'DisplayName', 'Front ARB');
            plot(ax, x, app.mr_curves.ARB_R,    'r--', 'LineWidth', 1.5, 'DisplayName', 'Rear ARB');
            xlabel(ax, 'Kerékút Z [mm]'); ylabel(ax, 'MR [-]');
            title(ax, sprintf('Motion Ratio Görbék (%s)', app.dd_model.Value));
            legend(ax, 'Location', 'best', 'FontSize', 8);
        end

        function saveMRExcels(app, to_opt)
            p = sd_paths(); mio = sd_mr_io(); mdl = app.dd_model.Value;
            if to_opt, dst = p.opt_targets_dir; else, dst = p.mr_dir; end
            files = mio.write_all_four(dst, mdl, app.mr_curves.x, ...
                app.mr_curves.Spring_F, app.mr_curves.Spring_R, app.mr_curves.ARB_F, app.mr_curves.ARB_R, true);
            if ~to_opt
                app.refreshAllInputLists(true);
                [~, f1, e1] = fileparts(files.Front_Rocker);
                app.setStatus(['4 MR Excel mentve: ' f1 e1 ' ...'], [0.15 0.55 0.25]);
            else
                app.setStatus(['4 MR Excel exportálva -> Optimalization/Inputs/Targets (' mdl ')'], [0.15 0.55 0.25]);
            end
        end

        function importFromOptimalization(app)
            p = sd_paths(); mio = sd_mr_io();
            if ~exist(p.opt_targets_dir, 'dir')
                app.setStatus('Optimalization/Inputs/Targets mappa nem található!', [0.75 0.15 0.15]);
                return;
            end
            mdl = app.dd_model.Value; axles = {'Front', 'Rear'}; kinds = {'Rocker', 'ARB'}; cnt = 0;
            for ia = 1:2
                for ik = 1:2
                    lst = sd_list_input_files(p.opt_targets_dir, mio.base_name(mdl, axles{ia}, kinds{ik}));
                    if ~isempty(lst)
                        copyfile(fullfile(p.opt_targets_dir, lst{end}), fullfile(p.mr_dir, lst{end}));
                        cnt = cnt + 1;
                    end
                end
            end
            app.refreshAllInputLists(true);
            app.loadMRFiles();
            app.setStatus(sprintf('%d db MR Excel importálva az Optimalization mappából.', cnt), [0.15 0.55 0.25]);
        end

        function ctx = getLiveContext(app)
            app.onParamsEdited();
            app.onDamperEdited();
            ctx = struct('cfg', app.cfg, 'C_mat', app.C_mat, 'mr_curves', app.mr_curves, 'model_type', app.dd_model.Value);
        end

        function applyOptimRank(app, rk)
            stab_lbl = {'none', 'roll', 'heave'};
            app.cfg.K_spring_F = rk.cs.kF;
            app.cfg.K_spring_R = rk.cs.kR;
            app.cfg.STAB_SETUP = [stab_lbl{rk.cs.modeF+1} '-' stab_lbl{rk.cs.modeR+1}];
            app.cfg.K_ARB_F    = rk.p(13); app.cfg.K_ARB_R   = rk.p(14);
            app.cfg.K_HEAVE_F  = rk.p(15); app.cfg.K_HEAVE_R = rk.p(16);
            app.cfg.h_RC_F     = rk.p(17); app.cfg.h_RC_R    = rk.p(18);
            app.cfg.CLICK_F    = sprintf('%d %d %d %d', rk.E.DF.click);
            app.cfg.CLICK_R    = sprintf('%d %d %d %d', rk.E.DR.click);
            app.mr_curves      = rk.mr_curves;
            app.populateParamsTable();
            app.populateMRTable();
            app.updateMRPlot();
            app.setStatus(sprintf('Rang %d átvéve az 1. lépésbe! (Futtasd a 3. Teljes Analízist!)', rk.rank), [0.18 0.45 0.78]);
        end

        function exportOptimRankToOpt(app, rk)
            p = sd_paths(); mio = sd_mr_io(); mr = rk.mr_curves;
            mio.write_all_four(p.opt_targets_dir, app.dd_model.Value, mr.x, mr.Spring_F, mr.Spring_R, mr.ARB_F, mr.ARB_R, true);
            app.setStatus(sprintf('Rang %d MR Exceljei exportálva -> Optimalization/Inputs/Targets', rk.rank), [0.15 0.55 0.25]);
        end

        %% ==================== HISTORY ====================
        function scanHistory(app)
            if isempty(app.dd_hist) || ~isvalid(app.dd_hist), return; end
            p = sd_paths(); d = dir(fullfile(p.output, '*.mat'));
            app.hist_map = containers.Map();
            if isempty(d)
                app.dd_hist.Items = {'Nincs mentett eredmény'}; app.dd_hist.Value = 'Nincs mentett eredmény'; return;
            end
            [~, ord] = sort([d.datenum], 'descend'); d = d(ord);
            items = cell(1, numel(d));
            for k = 1:numel(d)
                items{k} = d(k).name; app.hist_map(d(k).name) = fullfile(p.output, d(k).name);
            end
            app.dd_hist.Items = items; app.dd_hist.Value = items{1};
        end

        function loadHistoryItem(app)
            nm = app.dd_hist.Value;
            if isempty(app.hist_map) || ~isKey(app.hist_map, nm), return; end
            d = load(app.hist_map(nm));
            if ~isfield(d, 'res'), return; end
            r = d.res;
            if strcmp(r.kind, 'Calc')
                sd_results_calc_panel(app.gl_hist_body, r, @() app.getLiveContext());
            elseif strcmp(r.kind, 'Optim')
                sd_results_optim_panel(app.gl_hist_body, r, @(rk) app.applyOptimRank(rk), @(rk) app.exportOptimRankToOpt(rk));
            end
            if app.is_dark, sd_apply_theme(app.UIFigure, true); end
        end

        function deleteHistoryItem(app)
            nm = app.dd_hist.Value;
            if isempty(app.hist_map) || ~isKey(app.hist_map, nm), return; end
            fp = app.hist_map(nm);
            if exist(fp, 'file'), delete(fp); end
            xfp = strrep(fp, '.mat', '.xlsx');
            if exist(xfp, 'file'), delete(xfp); end
            app.scanHistory();
        end

        function setStatus(app, msg, col)
            app.lbl_status.Text = msg;
            if nargin >= 3 && ~isempty(col), app.lbl_status.FontColor = col; end
        end

        function setDarkMode(app, val)
            app.is_dark = val;
            sd_apply_theme(app.UIFigure, val);
        end
    end
end
