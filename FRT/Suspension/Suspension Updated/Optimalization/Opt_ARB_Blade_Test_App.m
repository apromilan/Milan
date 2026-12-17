classdef Opt_ARB_Blade_Test_App < matlab.apps.AppBase
%OPT_ARB_BLADE_TEST_APP Teszt App az ARB szabad kezdeti blade-szogu optimalizalohoz.
%   Inditas: Opt_ARB_Blade_Test_App
%   Nem modositja a foscripteket (opt_run_arb.m, Optimalization_App.m).
%   Funkciok:
%     - Mind a 4 futomutipus (DAA Front/Rear, Multilink Front/Rear)
%     - Szabad kezdeti blade-szog optimalizacio (ARB Droplink Rocker + ARB Droplink Blade)
%     - 1 kattintasos osszehasonlitas (Blade szog szabad vs fix)
%     - Helyben szerkesztheto ARB pontok, celgorbe (+/-0.1 eltolas & meredekseg) es beallitasok
%     - 3D forgathato tengely nezet (Top/Side/Front/3D + csuszkak nyilakkal)
%     - 4 osszehasonlito grafikon (ARB MR, ARB Wheel Rate, Blade Szog, Eroatadasi Szog)
%     - Verziozott Excel mentes (KinematicTools kompatibilis) + Dark mode

    properties (Access = public)
        UIFigure matlab.ui.Figure
    end

    properties (Access = private)
        dd_case        matlab.ui.control.DropDown
        cb_free_blade  matlab.ui.control.CheckBox
        btn_run        matlab.ui.control.Button
        btn_stop       matlab.ui.control.Button
        btn_save       matlab.ui.control.Button
        lbl_status     matlab.ui.control.Label
        sw_dark        matlab.ui.control.Switch
        is_dark        logical = false

        tg_main        matlab.ui.container.TabGroup
        tab_in         matlab.ui.container.Tab
        tab_res        matlab.ui.container.Tab
        tab_diag       matlab.ui.container.Tab

        % Input fül vezérlők
        dd_pts         matlab.ui.control.DropDown
        dd_rk          matlab.ui.control.DropDown
        dd_arb         matlab.ui.control.DropDown
        dd_tgt         matlab.ui.control.DropDown
        tbl_arb_pts    matlab.ui.control.Table
        tbl_set        matlab.ui.control.Table
        tbl_tgt        matlab.ui.control.Table
        edt_tstep      matlab.ui.control.NumericEditField
        edt_ty0        matlab.ui.control.NumericEditField
        edt_tslp       matlab.ui.control.NumericEditField
        lbl_tinfo      matlab.ui.control.Label
        ax_tgt         matlab.ui.control.UIAxes

        % Eredmény fül
        gl_res         matlab.ui.container.GridLayout

        % Diagnosztika & Solver napló fül
        tbl_cmp        matlab.ui.control.Table
        lbl_solver     matlab.ui.control.Label
        txt_log        matlab.ui.control.TextArea

        % Állapot
        case_name      char = 'DAA_Front'
        model_type     char = 'DAA'
        axle_pos       char = 'Front'
        pts_tbl
        rk_tbl
        arb_tbl
        tgt
        settings
        last_out       = []
        last_excel     char = ''
        sel_tgt_rows   = []
    end

    methods (Access = public)
        function app = Opt_ARB_Blade_Test_App()
            addpath(fullfile(fileparts(mfilename('fullpath')), 'lib'));
            app.buildUI();
            app.onCaseChanged();
            if nargout == 0
                clear app;
            end
        end
    end

    methods (Access = private)
        function buildUI(app)
            app.UIFigure = uifigure('Name', 'ARB Blade Optimalizáló (TESZT) — Szabad Kezdeti Blade Szög', ...
                'WindowState', 'maximized');

            gl_root = uigridlayout(app.UIFigure, [2, 1]);
            gl_root.RowHeight = {54, '1x'};
            gl_root.Padding = [6 6 6 6]; gl_root.RowSpacing = 6;

            % --- Felső sáv ---
            pnl_top = uipanel(gl_root); pnl_top.Layout.Row = 1;
            gl_top = uigridlayout(pnl_top, [1, 9]);
            gl_top.ColumnWidth = {105, 225, 215, 165, 165, 155, '1x', 68, 86};
            gl_top.Padding = [8 6 8 6]; gl_top.ColumnSpacing = 8;

            uilabel(gl_top, 'Text', 'Futómű típus:', 'FontSize', 12, 'FontWeight', 'bold');
            app.dd_case = uidropdown(gl_top, ...
                'Items', {'DAA Front (Double A-Arm Első)', ...
                          'DAA Rear (Double A-Arm Hátsó)', ...
                          'Multilink Front (Multilink Első)', ...
                          'Multilink Rear (Multilink Hátsó)'}, ...
                'Value', 'DAA Front (Double A-Arm Első)', ...
                'FontSize', 12, 'FontWeight', 'bold', ...
                'ValueChangedFcn', @(~, ~) app.onCaseChanged());

            app.cb_free_blade = uicheckbox(gl_top, ...
                'Text', 'Szabad blade szög (optimalizál)', ...
                'Value', true, 'FontSize', 12, 'FontWeight', 'bold', ...
                'ValueChangedFcn', @(src, ~) app.onFreeBladeToggle(src.Value));

            app.btn_run = uibutton(gl_top, 'push', 'Text', '▶ Optimalizálás indítása', ...
                'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.runOptimization());

            app.btn_stop = uibutton(gl_top, 'push', 'Text', '■ Stop (eddigi eredmény)', ...
                'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.78 0.20 0.20], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) setappdata(0, 'OPT_STOP_FLAG', true));

            app.btn_save = uibutton(gl_top, 'push', 'Text', 'Mentés Excelbe (teszt)', ...
                'FontSize', 11, 'FontWeight', 'bold', 'BackgroundColor', [0.18 0.44 0.72], 'FontColor', 'w', ...
                'Enable', 'off', ...
                'ButtonPushedFcn', @(~, ~) app.saveTestExcel());

            app.lbl_status = uilabel(gl_top, 'Text', 'Kész.', 'FontSize', 12, 'FontWeight', 'bold');

            uilabel(gl_top, 'Text', 'Dark mode', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
            app.sw_dark = uiswitch(gl_top, 'slider', 'Items', {'Ki', 'Be'}, 'Value', 'Ki', ...
                'ValueChangedFcn', @(src, ~) app.setDarkMode(strcmp(src.Value, 'Be')));

            % --- Fő fülek ---
            app.tg_main = uitabgroup(gl_root);
            app.tg_main.Layout.Row = 2;

            app.tab_in   = uitab(app.tg_main, 'Title', '1. Bemenetek & Beállítások');
            app.tab_res  = uitab(app.tg_main, 'Title', '2. Eredmények (3D + 4 görbe)');
            app.tab_diag = uitab(app.tg_main, 'Title', '3. Pont Összehasonlítás & Solver Napló');

            app.buildInputTab();
            app.buildResultTab();
            app.buildDiagTab();
        end

        function buildInputTab(app)
            gl = uigridlayout(app.tab_in, [1, 2]);
            gl.ColumnWidth = {'1.05x', '1x'};
            gl.Padding = [8 8 8 8]; gl.ColumnSpacing = 10;

            % --- BAL OSZLOP: Fájlok + ARB Pontok + Beállítások ---
            gl_l = uigridlayout(gl, [3, 1]);
            gl_l.RowHeight = {145, 160, '1x'};
            gl_l.Padding = [0 0 0 0]; gl_l.RowSpacing = 8;

            % Fájl kiválasztók
            pnl_f = uipanel(gl_l, 'Title', 'Bemeneti Excel fájlok (Inputs mappa)', 'FontWeight', 'bold', 'FontSize', 12);
            gl_f = uigridlayout(pnl_f, [4, 3]);
            gl_f.ColumnWidth = {125, '1x', 85};
            gl_f.RowHeight = {26, 26, 26, 26};
            gl_f.Padding = [6 4 6 4]; gl_f.RowSpacing = 4;

            uilabel(gl_f, 'Text', 'Rudazat (Points):', 'FontWeight', 'bold');
            app.dd_pts = uidropdown(gl_f, 'Items', {'-'}, 'ValueChangedFcn', @(~, ~) app.reloadFiles());
            uibutton(gl_f, 'push', 'Text', 'Frissítés', 'ButtonPushedFcn', @(~, ~) app.refreshFileLists());

            uilabel(gl_f, 'Text', 'Rocker:', 'FontWeight', 'bold');
            app.dd_rk = uidropdown(gl_f, 'Items', {'-'}, 'ValueChangedFcn', @(~, ~) app.reloadFiles());
            uilabel(gl_f, 'Text', '');

            uilabel(gl_f, 'Text', 'ARB pontok:', 'FontWeight', 'bold');
            app.dd_arb = uidropdown(gl_f, 'Items', {'-'}, 'ValueChangedFcn', @(~, ~) app.reloadFiles());
            uilabel(gl_f, 'Text', '');

            uilabel(gl_f, 'Text', 'ARB célgörbe:', 'FontWeight', 'bold');
            app.dd_tgt = uidropdown(gl_f, 'Items', {'-'}, 'ValueChangedFcn', @(~, ~) app.reloadFiles());
            uilabel(gl_f, 'Text', '');

            % ARB Pontok szerkeszthető tábla
            pnl_p = uipanel(gl_l, 'Title', 'Kezdeti ARB Pontok (szerkeszthető X, Y, Z [mm])', 'FontWeight', 'bold', 'FontSize', 12);
            gl_p = uigridlayout(pnl_p, [1, 1]); gl_p.Padding = [4 4 4 4];
            app.tbl_arb_pts = uitable(gl_p, ...
                'ColumnName', {'Név', 'X [mm]', 'Y [mm]', 'Z [mm]', 'Megjegyzés'}, ...
                'ColumnEditable', [false true true true false], ...
                'ColumnWidth', {165, 80, 80, 80, 'auto'}, ...
                'CellEditCallback', @(~, evt) app.onArbPointEdited(evt));

            % ARB Blade & Solver Beállítások
            pnl_s = uipanel(gl_l, 'Title', 'ARB Blade & Optimalizáló Beállítások', 'FontWeight', 'bold', 'FontSize', 12);
            gl_s = uigridlayout(pnl_s, [1, 1]); gl_s.Padding = [4 4 4 4];
            app.tbl_set = uitable(gl_s, ...
                'ColumnName', {'Paraméter', 'Érték', 'Egység', 'Leírás'}, ...
                'ColumnEditable', [false true false false], ...
                'ColumnWidth', {180, 85, 65, 'auto'}, ...
                'CellEditCallback', @(~, ~) app.onSettingsEdited());

            % --- JOBB OSZLOP: Célgörbe tábla + Görbe-állító + Élő plot ---
            pnl_t = uipanel(gl, 'Title', 'ARB_Motion_Ratio Célgörbe (helyben állítható)', 'FontWeight', 'bold', 'FontSize', 12);
            gl_t = uigridlayout(pnl_t, [3, 1]);
            gl_t.RowHeight = {72, '1x', '1.15x'};
            gl_t.Padding = [6 6 6 6]; gl_t.RowSpacing = 6;

            % Helyben görbe-állító sáv
            gl_sh = uigridlayout(gl_t, [2, 8]);
            gl_sh.RowHeight = {30, 30};
            gl_sh.ColumnWidth = {65, 60, 72, 72, 72, 72, 95, '1x'};
            gl_sh.Padding = [2 2 2 2]; gl_sh.ColumnSpacing = 4; gl_sh.RowSpacing = 4;

            uilabel(gl_sh, 'Text', 'Lépés:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
            app.edt_tstep = uieditfield(gl_sh, 'numeric', 'Value', 0.1, 'Limits', [0.001 100]);
            uibutton(gl_sh, 'push', 'Text', 'Eltol −', 'ButtonPushedFcn', @(~, ~) app.shiftTarget(-1));
            uibutton(gl_sh, 'push', 'Text', 'Eltol +', 'ButtonPushedFcn', @(~, ~) app.shiftTarget(+1));
            uibutton(gl_sh, 'push', 'Text', 'Mered. −', 'ButtonPushedFcn', @(~, ~) app.tiltTarget(-1));
            uibutton(gl_sh, 'push', 'Text', 'Mered. +', 'ButtonPushedFcn', @(~, ~) app.tiltTarget(+1));
            uibutton(gl_sh, 'push', 'Text', 'Kijelölt −/+', 'Tooltip', 'Kijelölt sorok +lépés', ...
                'ButtonPushedFcn', @(~, ~) app.nudgeSelected(+1));
            app.lbl_tinfo = uilabel(gl_sh, 'Text', '', 'FontSize', 11);

            uilabel(gl_sh, 'Text', 'Y(0):', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
            app.edt_ty0 = uieditfield(gl_sh, 'numeric', 'Value', 1.25);
            uilabel(gl_sh, 'Text', 'Mered.:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
            app.edt_tslp = uieditfield(gl_sh, 'numeric', 'Value', 0.005);
            b_lin = uibutton(gl_sh, 'push', 'Text', 'Lineáris Y(0)+m·z', 'ButtonPushedFcn', @(~, ~) app.applyLinearTarget());
            b_lin.Layout.Column = [5 6];
            b_flat = uibutton(gl_sh, 'push', 'Text', 'Lapos (m=0)', 'ButtonPushedFcn', @(~, ~) app.makeFlatTarget());
            b_flat.Layout.Column = 7;

            % Célgörbe táblázat
            app.tbl_tgt = uitable(gl_t, ...
                'ColumnName', {'Rugóút Z [mm]', 'ARB_Motion_Ratio [mm/mm]'}, ...
                'ColumnEditable', [false true], ...
                'CellEditCallback', @(~, evt) app.onTargetEdited(evt), ...
                'CellSelectionCallback', @(~, evt) app.onTargetSelected(evt));

            % Élő célgörbe plot
            app.ax_tgt = uiaxes(gl_t);
            grid(app.ax_tgt, 'on');
        end

        function buildResultTab(app)
            app.gl_res = uigridlayout(app.tab_res, [1, 1]);
            app.gl_res.Padding = [6 6 6 6];
            uilabel(app.gl_res, 'Text', 'Kattints az "▶ Optimalizálás indítása" gombra a szabad blade-szögű ARB optimalizálás futtatásához.', ...
                'HorizontalAlignment', 'center', 'FontSize', 14);
        end

        function buildDiagTab(app)
            gl = uigridlayout(app.tab_diag, [3, 1]);
            gl.RowHeight = {180, 32, '1x'};
            gl.Padding = [8 8 8 8]; gl.RowSpacing = 6;

            pnl_c = uipanel(gl, 'Title', 'ARB Pontok Összehasonlítása (Kezdeti vs Optimalizált)', 'FontWeight', 'bold', 'FontSize', 12);
            gl_c = uigridlayout(pnl_c, [1, 1]); gl_c.Padding = [4 4 4 4];
            app.tbl_cmp = uitable(gl_c, ...
                'ColumnName', {'Pont', 'Kezd. X', 'Kezd. Y', 'Kezd. Z', 'Opt. X', 'Opt. Y', 'Opt. Z', 'ΔX', 'ΔY', 'ΔZ'}, ...
                'ColumnEditable', false(1, 10));

            app.lbl_solver = uilabel(gl, 'Text', 'Solver monitor: várakozás...', 'FontSize', 12, 'FontWeight', 'bold');
            app.txt_log = uitextarea(gl, 'Value', {'Iter   F-count           f(x)   Feasibility   Optimality        Step'}, ...
                'Editable', 'off', 'FontName', 'Consolas', 'FontSize', 11);
        end

        function onCaseChanged(app)
            v = app.dd_case.Value;
            if startsWith(v, 'DAA Front')
                app.case_name = 'DAA_Front'; app.model_type = 'DAA'; app.axle_pos = 'Front';
            elseif startsWith(v, 'DAA Rear')
                app.case_name = 'DAA_Rear'; app.model_type = 'DAA'; app.axle_pos = 'Rear';
            elseif startsWith(v, 'Multilink Front')
                app.case_name = 'Multilink_Front'; app.model_type = 'Multilink'; app.axle_pos = 'Front';
            else
                app.case_name = 'Multilink_Rear'; app.model_type = 'Multilink'; app.axle_pos = 'Rear';
            end

            s = opt_default_settings(app.model_type, app.axle_pos);
            s.ARBOptimizeBladeAngle = app.cb_free_blade.Value;
            s.ARBBladeAngleMin      = -180;
            s.ARBBladeAngleMax      =  180;
            s.ARBMinTransAngle      =   20;
            s.ARBMinDroplinkLen     =   30;
            s.ARBStiffness          =    0;
            s.UseParallel           = false;
            s.MultiStartCount       =   16;
            app.settings = s;

            app.populateSettingsTable();
            app.refreshFileLists();
        end

        function refreshFileLists(app)
            p = opt_paths();
            f_pts = opt_list_input_files(p.points_dir,  [app.case_name '_Points']);
            f_rk  = opt_list_input_files(p.rocker_dir,  [app.case_name '_Rocker']);
            f_arb = opt_list_input_files(p.arb_dir,     [app.case_name '_ARB']);
            f_tgt = opt_list_input_files(p.targets_dir, [app.case_name '_ARB_Targets']);

            set_dd(app.dd_pts, f_pts);
            set_dd(app.dd_rk,  f_rk);
            set_dd(app.dd_arb, f_arb);
            set_dd(app.dd_tgt, f_tgt);
            app.reloadFiles();
        end

        function reloadFiles(app)
            p = opt_paths();
            try
                app.pts_tbl = opt_read_points(fullfile(p.points_dir,  app.dd_pts.Value), 'Points', app.model_type);
                app.rk_tbl  = opt_read_points(fullfile(p.rocker_dir,  app.dd_rk.Value),  'Rocker', app.model_type);
                app.arb_tbl = opt_read_points(fullfile(p.arb_dir,     app.dd_arb.Value), 'ARB',    app.model_type);
                app.tgt     = opt_read_targets(fullfile(p.targets_dir, app.dd_tgt.Value), 'ARB',   app.axle_pos);
            catch ME
                app.setStatus(['Betöltési hiba: ' ME.message], [0.78 0.18 0.18]);
                return;
            end
            app.populateArbPointsTable();
            app.populateTargetTable();
            app.updateTargetPlot();
            app.setStatus(sprintf('Betöltve: %s (készen áll az ARB blade optimalizálásra).', app.case_name), [0.15 0.45 0.25]);
        end

        function populateArbPointsTable(app)
            t = app.arb_tbl;
            n = height(t);
            data = cell(n, 5);
            for k = 1:n
                data{k, 1} = char(string(t.Name(k)));
                data{k, 2} = t.X(k);
                data{k, 3} = t.Y(k);
                data{k, 4} = t.Z(k);
                data{k, 5} = char(string(t.Note(k)));
            end
            app.tbl_arb_pts.Data = data;
        end

        function onArbPointEdited(app, evt)
            r = evt.Indices(1); c = evt.Indices(2); v = evt.NewData;
            if ~isfinite(v), return; end
            if c == 2, app.arb_tbl.X(r) = v;
            elseif c == 3, app.arb_tbl.Y(r) = v;
            elseif c == 4, app.arb_tbl.Z(r) = v;
            end
        end

        function populateSettingsTable(app)
            s = app.settings;
            rows = {
                'ARBOptimizeBladeAngle', sprintf('%d', double(s.ARBOptimizeBladeAngle)), '0/1',   '1 = blade kezdeti szöge szabadon optimalizálható, 0 = fix';
                'ARBBladeAngleMin',      sprintf('%g', s.ARBBladeAngleMin),              'deg',   'Blade elforgatás alsó határa a kezdeti helyzettől';
                'ARBBladeAngleMax',      sprintf('%g', s.ARBBladeAngleMax),              'deg',   'Blade elforgatás felső határa a kezdeti helyzettől';
                'ARBMinTransAngle',      sprintf('%g', s.ARBMinTransAngle),              'deg',   'Min. 3D erőátadási szög droplink és blade között (befeszülés ellen)';
                'ARBMinDroplinkLen',     sprintf('%g', s.ARBMinDroplinkLen),             'mm',    'Minimális droplink hossz';
                'ARBPlaneDev',           sprintf('%g', s.ARBPlaneDev),                   'mm',    'ARB Droplink Rocker ± mozgástér a rocker síkban';
                'ARBMinDist',            sprintf('%g', s.ARBMinDist),                    'mm',    'Min. távolság a rocker meglévő pontjaitól';
                'ARBMaxArea',            sprintf('%g', s.ARBMaxArea),                    'mm2',   'Rocker + ARB max. négyszög terület (0 = nincs korlát)';
                'ARBStiffness',          sprintf('%g', s.ARBStiffness),                  'N/mm',  'Opcionális ARB rúd merevség (ha >0, valós ARB Wheel Rate [N/mm])';
                'UseParallel',           sprintf('%d', double(s.UseParallel)),           '0/1',   'Többmagos párhuzamos futtatás (1 = be, 0 = ki)';
                'MultiStartCount',       sprintf('%d', round(s.MultiStartCount)),        'db',    'Kezdeti keresési irányok száma (hybrid racing)';
                'MaxFunEvals',           sprintf('%d', round(s.MaxFunEvals)),            '-',     'fmincon MaxFunctionEvaluations';
            };
            app.tbl_set.Data = rows;
        end

        function onSettingsEdited(app)
            d = app.tbl_set.Data;
            for k = 1:size(d, 1)
                key = strtrim(char(string(d{k, 1})));
                raw = str2double(strrep(char(string(d{k, 2})), ',', '.'));
                if ~isfinite(raw), continue; end
                if any(strcmp(key, {'ARBOptimizeBladeAngle', 'UseParallel'}))
                    app.settings.(key) = logical(raw ~= 0);
                else
                    app.settings.(key) = raw;
                end
            end
            app.cb_free_blade.Value = logical(app.settings.ARBOptimizeBladeAngle);
        end

        function onFreeBladeToggle(app, val)
            app.settings.ARBOptimizeBladeAngle = logical(val);
            app.populateSettingsTable();
        end

        function populateTargetTable(app)
            c = app.tgt.curves.ARB_Motion_Ratio;
            app.tbl_tgt.Data = [c.x(:), c.y(:)];
            p_lin = polyfit(c.x(:), c.y(:), 1);
            app.edt_tslp.Value = round(p_lin(1), 5);
            app.edt_ty0.Value  = round(interp1(c.x(:), c.y(:), 0, 'linear', 'extrap'), 4);
            app.lbl_tinfo.Text = sprintf('Y(0)=%.3f | m=%.4f | [%.2f..%.2f]', ...
                app.edt_ty0.Value, p_lin(1), c.y(1), c.y(end));
        end

        function onTargetEdited(app, evt)
            r = evt.Indices(1); v = evt.NewData;
            if ~isfinite(v), return; end
            app.tgt.curves.ARB_Motion_Ratio.y(r) = v;
            app.populateTargetTable();
            app.updateTargetPlot();
        end

        function onTargetSelected(app, evt)
            if isempty(evt.Indices), app.sel_tgt_rows = []; else, app.sel_tgt_rows = unique(evt.Indices(:, 1)); end
        end

        function shiftTarget(app, sgn)
            app.tgt.curves.ARB_Motion_Ratio.y = app.tgt.curves.ARB_Motion_Ratio.y + sgn * app.edt_tstep.Value;
            app.populateTargetTable(); app.updateTargetPlot();
        end

        function tiltTarget(app, sgn)
            c = app.tgt.curves.ARB_Motion_Ratio;
            xm = max(abs(c.x)); if xm < 1e-9, return; end
            app.tgt.curves.ARB_Motion_Ratio.y = c.y + sgn * app.edt_tstep.Value * (c.x / xm);
            app.populateTargetTable(); app.updateTargetPlot();
        end

        function nudgeSelected(app, sgn)
            if isempty(app.sel_tgt_rows), return; end
            y = app.tgt.curves.ARB_Motion_Ratio.y;
            rows = app.sel_tgt_rows(app.sel_tgt_rows >= 1 & app.sel_tgt_rows <= numel(y));
            y(rows) = y(rows) + sgn * app.edt_tstep.Value;
            app.tgt.curves.ARB_Motion_Ratio.y = y;
            app.populateTargetTable(); app.updateTargetPlot();
        end

        function applyLinearTarget(app)
            c = app.tgt.curves.ARB_Motion_Ratio;
            app.tgt.curves.ARB_Motion_Ratio.y = app.edt_ty0.Value + app.edt_tslp.Value * c.x;
            app.populateTargetTable(); app.updateTargetPlot();
        end

        function makeFlatTarget(app)
            c = app.tgt.curves.ARB_Motion_Ratio;
            app.edt_tslp.Value = 0;
            app.tgt.curves.ARB_Motion_Ratio.y = app.edt_ty0.Value * ones(size(c.x));
            app.populateTargetTable(); app.updateTargetPlot();
        end

        function updateTargetPlot(app)
            cla(app.ax_tgt); hold(app.ax_tgt, 'on'); grid(app.ax_tgt, 'on');
            c = app.tgt.curves.ARB_Motion_Ratio;
            xq = linspace(c.x(1), c.x(end), 101);
            yq = interp1(c.x, c.y, xq, 'pchip');
            plot(app.ax_tgt, xq, yq, 'r-', 'LineWidth', 2.0);
            plot(app.ax_tgt, c.x, c.y, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 5);
            xlabel(app.ax_tgt, 'Rugóút Z [mm]');
            ylabel(app.ax_tgt, 'ARB Motion Ratio [mm/mm]');
            title(app.ax_tgt, 'Célgörbe: ARB\_Motion\_Ratio(z)', 'FontWeight', 'bold');
        end

        function onSolverProgress(app, info)
            app.lbl_solver.Text = sprintf('Iter: %d | F-count: %d | Cost: %.5f | Feasibility: %.2e | Optimality: %.2e | Step: %.2e', ...
                info.iteration, info.funccount, info.fval, info.constrviolation, info.firstorderopt, info.stepsize);
            lines = app.txt_log.Value;
            lines{end+1, 1} = info.line;
            if numel(lines) > 200, lines = [lines(1); lines(end-150:end)]; end
            app.txt_log.Value = lines;
            try, scroll(app.txt_log, 'bottom'); catch, end
            app.setStatus(sprintf('Fut (ARB Blade): Iter %d | Cost %.5f | Feas %.2e', ...
                info.iteration, info.fval, info.constrviolation), [0.80 0.45 0.05]);
        end

        function runOptimization(app)
            app.onSettingsEdited();
            app.txt_log.Value = {'Iter   F-count           f(x)   Feasibility   Optimality        Step'};
            app.lbl_solver.Text = 'Indítás...';
            app.tg_main.SelectedTab = app.tab_res;
            delete(app.gl_res.Children);
            uilabel(app.gl_res, 'Text', 'ARB Blade optimalizálás folyamatban...', ...
                'HorizontalAlignment', 'center', 'FontSize', 14, 'FontColor', [0.80 0.45 0.05]);
            app.setStatus(sprintf('Optimalizálás fut (%s | szabad blade = %d)...', ...
                app.case_name, double(app.settings.ARBOptimizeBladeAngle)), [0.80 0.45 0.05]);
            drawnow;

            try
                out = opt_run_arb_blade_test(app.model_type, app.pts_tbl, app.rk_tbl, ...
                    app.arb_tbl, app.tgt, app.settings, @(inf) app.onSolverProgress(inf));
            catch ME
                app.setStatus(['Hiba: ' ME.message], [0.80 0.15 0.15]);
                delete(app.gl_res.Children);
                uilabel(app.gl_res, 'Text', ['Hiba futás közben: ' ME.message], ...
                    'HorizontalAlignment', 'center', 'FontSize', 13, 'FontColor', [0.80 0.15 0.15]);
                return;
            end

            app.last_out = out;
            app.btn_save.Enable = 'on';
            app.populateCompareTable(out);
            app.renderResults(out);

            bi = out.arb_blade_info;
            app.setStatus(sprintf('Kész! Cost: %.5f → %.5f | Δθ_blade = %+.1f° | L_dl = %.1f mm | MinTrans = %.1f° (%.2f s)', ...
                bi.cost_init, bi.cost_opt, bi.theta0_opt_deg, bi.L_drop_opt_mm, bi.min_trans_opt_deg, out.elapsed), ...
                [0.15 0.55 0.25]);

            if app.is_dark
                opt_apply_theme(app.UIFigure, true);
            end
        end

        function populateCompareTable(app, out)
            t0 = app.arb_tbl;
            t1 = out.pts_opt_tbl;
            n = height(t0);
            rows = cell(n, 10);
            for k = 1:n
                rows{k, 1}  = char(string(t0.Name(k)));
                rows{k, 2}  = round(t0.X(k), 3);
                rows{k, 3}  = round(t0.Y(k), 3);
                rows{k, 4}  = round(t0.Z(k), 3);
                rows{k, 5}  = round(t1.X(k), 3);
                rows{k, 6}  = round(t1.Y(k), 3);
                rows{k, 7}  = round(t1.Z(k), 3);
                rows{k, 8}  = round(t1.X(k) - t0.X(k), 3);
                rows{k, 9}  = round(t1.Y(k) - t0.Y(k), 3);
                rows{k, 10} = round(t1.Z(k) - t0.Z(k), 3);
            end
            app.tbl_cmp.Data = rows;
        end

        function renderResults(app, out)
            gl = app.gl_res;
            delete(gl.Children);
            gl.RowHeight = {38, '1x'};
            gl.ColumnWidth = {'1x'};
            gl.Padding = [4 4 4 4]; gl.RowSpacing = 6;

            bi = out.arb_blade_info;

            % Felső összefoglaló + 3D nézet gombok
            bar = uigridlayout(gl, [1, 6]);
            bar.Layout.Row = 1; bar.Layout.Column = 1;
            bar.ColumnWidth = {'1x', 135, 62, 62, 62, 62};
            bar.Padding = [4 2 4 2]; bar.ColumnSpacing = 6;

            mode_txt = 'SZABAD BLADE';
            if ~bi.optimize_blade, mode_txt = 'FIX BLADE'; end
            uilabel(bar, 'Text', sprintf('[%s] Cost: %.5f → %.5f | Δθ_blade: %+.1f° (függ. %+.1f° → %+.1f°) | L_dl: %.1f mm | MinTrans: %.1f° | %.2f s', ...
                mode_txt, bi.cost_init, bi.cost_opt, bi.theta0_opt_deg, ...
                bi.blade_angle_init_deg, bi.blade_angle_opt_deg, bi.L_drop_opt_mm, bi.min_trans_opt_deg, out.elapsed), ...
                'FontSize', 12, 'FontWeight', 'bold');

            dd_3d = uidropdown(bar, 'Items', {'Optimalizált 3D', 'Kezdeti 3D'}, 'Value', 'Optimalizált 3D', 'FontSize', 11);
            b_top = uibutton(bar, 'push', 'Text', 'Top',   'FontSize', 11, 'FontWeight', 'bold');
            b_sid = uibutton(bar, 'push', 'Text', 'Side',  'FontSize', 11, 'FontWeight', 'bold');
            b_frt = uibutton(bar, 'push', 'Text', 'Front', 'FontSize', 11, 'FontWeight', 'bold');
            b_3d  = uibutton(bar, 'push', 'Text', '3D',    'FontSize', 11, 'FontWeight', 'bold');

            % Fő test: Bal = 3D + csúszkák | Jobb = 4 plot (2x2)
            body = uigridlayout(gl, [1, 2]);
            body.Layout.Row = 2; body.Layout.Column = 1;
            body.ColumnWidth = {'1x', '1.25x'};
            body.Padding = [0 0 0 0]; body.ColumnSpacing = 8;

            % --- BAL: 3D nézet ---
            pnl_3d = uipanel(body, 'Title', '3D Tengely Nézet (Rudazat + Rocker + Elforgatott ARB Blade)', ...
                'FontWeight', 'bold', 'FontSize', 12);
            gl_3d = uigridlayout(pnl_3d, [2, 1]);
            gl_3d.RowHeight = {'1x', 135}; gl_3d.Padding = [4 4 4 4]; gl_3d.RowSpacing = 4;

            ax3d = uiaxes(gl_3d);
            hold(ax3d, 'on'); grid(ax3d, 'on'); axis(ax3d, 'equal');
            xlabel(ax3d, 'X [mm]'); ylabel(ax3d, 'Y [mm]'); zlabel(ax3d, 'Z [mm]');
            st_ref = out.res_opt.states_heave{out.res_opt.zero_wheel};
            if ~isempty(st_ref) && st_ref.ok
                wc0 = st_ref.WC;
                y_lim = max(abs(wc0(2)), 650) + app.settings.TireWidth + 80;
                xlim(ax3d, [wc0(1) - 420, wc0(1) + 420]);
                ylim(ax3d, [-y_lim, y_lim]);
                zlim(ax3d, [-40, max(720, wc0(3) + app.settings.WheelRadius + 250)]);
                [Xf, Yf] = meshgrid(linspace(wc0(1) - 420, wc0(1) + 420, 8), linspace(-y_lim, y_lim, 8));
                surf(ax3d, Xf, Yf, zeros(size(Xf)), 'FaceColor', [0.85 0.88 0.94], 'EdgeColor', 'none', ...
                    'FaceAlpha', 0.30, 'HandleVisibility', 'off', 'PickableParts', 'none');
            end
            view(ax3d, [-35, 20]);
            lighting(ax3d, 'gouraud'); material(ax3d, 'dull');
            light('Parent', ax3d, 'Position', [1 1 1], 'Style', 'infinite');
            try, rotate3d(ax3d, 'on'); catch, end
            sc_3d = kt_scene(ax3d);

            pnl_ctl = uipanel(gl_3d, 'BorderType', 'none');

            % --- JOBB: 4 összehasonlító plot ---
            pnl_p = uipanel(body, 'Title', 'ARB Görbék (Cél vs Kezdeti vs Optimalizált)', 'FontWeight', 'bold', 'FontSize', 12);
            gl_p = uigridlayout(pnl_p, [2, 2]);
            gl_p.RowHeight = {'1x', '1x'}; gl_p.ColumnWidth = {'1x', '1x'};
            gl_p.Padding = [6 6 6 6]; gl_p.RowSpacing = 6; gl_p.ColumnSpacing = 6;

            ri = out.res_init; ro = out.res_opt;
            c_mr = app.tgt.curves.ARB_Motion_Ratio;

            % Plot 1: ARB Motion Ratio
            ax1 = uiaxes(gl_p); hold(ax1, 'on'); grid(ax1, 'on');
            plot(ax1, c_mr.x, c_mr.y, 'k--', 'LineWidth', 1.8, 'DisplayName', 'Cél');
            plot(ax1, ri.dz, ri.ARB_MR, 'b-', 'LineWidth', 1.4, 'DisplayName', 'Kezdeti');
            plot(ax1, ro.dz, ro.ARB_MR, 'r-', 'LineWidth', 2.0, 'DisplayName', 'Optimalizált');
            xlabel(ax1, 'Rugóút Z [mm]'); ylabel(ax1, 'ARB MR [mm/mm]');
            title(ax1, 'ARB Motion Ratio (Heave)', 'FontWeight', 'bold');
            legend(ax1, 'Location', 'best');

            % Plot 2: ARB Wheel Rate (valós [N/mm] ha ARBStiffness > 0, különben relatív 1/MR²)
            ax2 = uiaxes(gl_p); hold(ax2, 'on'); grid(ax2, 'on');
            if bi.k_arb_bar > 0
                wr_tgt = bi.k_arb_bar ./ (c_mr.y .^ 2);
                yl_wr = 'ARB Wheel Rate [N/mm]';
                ttl_wr = sprintf('ARB Wheel Rate (K_{bar}=%.1f N/mm)', bi.k_arb_bar);
            else
                wr_tgt = 1.0 ./ (c_mr.y .^ 2);
                yl_wr = 'Relatív ARB Wheel Rate (1/MR^2)';
                ttl_wr = 'ARB Wheel Rate (relatív = 1/MR^2)';
            end
            plot(ax2, c_mr.x, wr_tgt, 'k--', 'LineWidth', 1.8, 'DisplayName', 'Cél');
            plot(ax2, ri.dz, ri.ARB_WheelRate, 'b-', 'LineWidth', 1.4, 'DisplayName', 'Kezdeti');
            plot(ax2, ro.dz, ro.ARB_WheelRate, 'r-', 'LineWidth', 2.0, 'DisplayName', 'Optimalizált');
            xlabel(ax2, 'Rugóút Z [mm]'); ylabel(ax2, yl_wr);
            title(ax2, ttl_wr, 'FontWeight', 'bold');
            legend(ax2, 'Location', 'best');

            % Plot 3: ARB Blade elfordulás (Heave)
            ax3 = uiaxes(gl_p); hold(ax3, 'on'); grid(ax3, 'on');
            plot(ax3, ri.dz, ri.ARB_Angle, 'b-', 'LineWidth', 1.4, 'DisplayName', 'Kezdeti');
            plot(ax3, ro.dz, ro.ARB_Angle, 'r-', 'LineWidth', 2.0, 'DisplayName', 'Optimalizált');
            xlabel(ax3, 'Rugóút Z [mm]'); ylabel(ax3, 'Blade elfordulás Δφ [deg]');
            title(ax3, 'ARB Blade Elfordulás (Heave)', 'FontWeight', 'bold');
            legend(ax3, 'Location', 'best');

            % Plot 4: Droplink 3D erőátadási szög
            ax4 = uiaxes(gl_p); hold(ax4, 'on'); grid(ax4, 'on');
            plot(ax4, ri.dz, ri.ARB_TransAngle, 'b-', 'LineWidth', 1.4, 'DisplayName', 'Kezdeti');
            plot(ax4, ro.dz, ro.ARB_TransAngle, 'r-', 'LineWidth', 2.0, 'DisplayName', 'Optimalizált');
            yline(ax4, app.settings.ARBMinTransAngle, 'k--', 'LineWidth', 1.4, 'DisplayName', 'Min. korlát');
            xlabel(ax4, 'Rugóút Z [mm]'); ylabel(ax4, '3D Erőátadási szög [deg]');
            title(ax4, 'Droplink–Blade Erőátadási Szög (90° = ideális)', 'FontWeight', 'bold');
            ylim(ax4, [0 95]);
            legend(ax4, 'Location', 'best');

            % 3D frissítés callback (nézet megtartásával)
            cur_fz = ro.zero_wheel; cur_fr = ro.zero_steer; cur_fl = ro.zero_roll;
            function upd3d(fz, fr, fl)
                cur_fz = fz; cur_fr = fr; cur_fl = fl;
                if strcmp(dd_3d.Value, 'Optimalizált 3D'), r = out.res_opt; else, r = out.res_init; end
                [stL, stR, rkL, rkR, arb_st, rc_pt, wv, sv, rv] = eval_pose_simple(r, fz, fr, fl);
                ttl = sprintf('%s | WT=%.1f mm | Steer=%.1f mm | Roll=%.1f°', dd_3d.Value, wv, sv, rv);
                opt_draw_3d(sc_3d, stL, stR, rkL, rkR, arb_st, rc_pt, out.model_type, app.settings, ttl);
            end

            opt_dashboard_controls(pnl_ctl, ro.dz, ro.dy, ro.droll, @(fz, fr, fl) upd3d(fz, fr, fl));
            dd_3d.ValueChangedFcn = @(~, ~) upd3d(cur_fz, cur_fr, cur_fl);
            b_top.ButtonPushedFcn = @(~, ~) view(ax3d, [0, 90]);
            b_sid.ButtonPushedFcn = @(~, ~) view(ax3d, [0, 0]);
            b_frt.ButtonPushedFcn = @(~, ~) view(ax3d, [90, 0]);
            b_3d.ButtonPushedFcn  = @(~, ~) view(ax3d, [-35, 20]);
            upd3d(cur_fz, cur_fr, cur_fl);
        end

        function saveTestExcel(app)
            if isempty(app.last_out), return; end
            p = opt_paths();
            bname = [app.case_name '_ARB_BladeTest'];
            saved = opt_write_points_excel(p.output, bname, app.last_out.pts_opt_tbl, true);
            app.last_excel = saved;
            [~, fn, ex] = fileparts(saved);
            app.setStatus(['Teszt ARB Excel mentve: ' fn ex], [0.15 0.55 0.25]);
        end

        function setStatus(app, msg, col)
            app.lbl_status.Text = msg;
            if nargin >= 3 && ~isempty(col), app.lbl_status.FontColor = col; end
        end

        function setDarkMode(app, val)
            app.is_dark = val;
            opt_apply_theme(app.UIFigure, val);
        end
    end
end

% --- Helyi segédfüggvények ---
function set_dd(dd, items)
    if isempty(items)
        dd.Items = {'-'}; dd.Value = '-';
    else
        prev = dd.Value;
        dd.Items = items;
        if any(strcmp(items, prev)), dd.Value = prev; else, dd.Value = items{1}; end
    end
end

function [stL, stR, rkL, rkR, arb_st, rc_pt, wt_v, st_v, rl_v] = eval_pose_simple(r, fz, fr, fl)
    wt_v = interp_v(r.dz, fz);
    st_v = interp_v(r.dy, fr);
    rl_v = interp_v(r.droll, fl);

    st0L = r.states_heave{r.zero_wheel};
    st0R = r.states_heave_R{r.zero_wheel};
    stL  = combine_st(st0L, interp_st(r.states_heave, fz), interp_st(r.states_steer, fr), interp_st(r.states_roll_L, fl));
    stR  = combine_st(st0R, interp_st(r.states_heave_R, fz), interp_st(r.states_steer_R, fr), interp_st(r.states_roll_R, fl));

    rk0L = r.rocker_heave{r.zero_wheel};
    rk0R = r.rocker_heave_R{r.zero_wheel};
    rkL  = combine_s(rk0L, interp_s(r.rocker_heave, fz), interp_s(r.rocker_roll_L, fl));
    rkR  = combine_s(rk0R, interp_s(r.rocker_heave_R, fz), interp_s(r.rocker_roll_R, fl));

    arb0   = r.arb_heave{r.zero_wheel};
    arb_st = combine_s(arb0, interp_s(r.arb_heave, fz), interp_s(r.arb_roll, fl));

    fi = max(1, min(size(r.RC_heave, 1), fz));
    i0 = floor(fi); i1 = min(size(r.RC_heave, 1), i0 + 1); t = fi - i0;
    rc_pt = (1 - t) * r.RC_heave(i0, :) + t * r.RC_heave(i1, :);
end

function v = interp_v(arr, fi)
    n = numel(arr); fi = max(1, min(n, fi));
    i0 = floor(fi); i1 = min(n, i0 + 1); t = fi - i0;
    v = (1 - t) * arr(i0) + t * arr(i1);
end

function st = interp_st(cells, fi)
    n = numel(cells); fi = max(1, min(n, fi));
    i0 = floor(fi); i1 = min(n, i0 + 1); t = fi - i0;
    s0 = cells{i0}; s1 = cells{i1};
    if isempty(s0) || ~s0.ok, st = s1; return; end
    if isempty(s1) || ~s1.ok || t < 1e-6, st = s0; return; end
    st = s0;
    st.C_cur = (1 - t) * s0.C_cur + t * s1.C_cur;
    st.K_cur = (1 - t) * s0.K_cur + t * s1.K_cur;
    st.WC    = (1 - t) * s0.WC    + t * s1.WC;
    st.CP    = (1 - t) * s0.CP    + t * s1.CP;
    [U, ~, V] = svd((1 - t) * s0.R + t * s1.R);
    R = U * V'; if det(R) < 0, U(:,3) = -U(:,3); R = U * V'; end
    st.R = R;
end

function st = combine_st(s0, sh, ss, sr)
    st = s0;
    if ~isempty(sh) && sh.ok
        st.C_cur = st.C_cur + (sh.C_cur - s0.C_cur);
        st.K_cur = st.K_cur + (sh.K_cur - s0.K_cur);
        st.WC    = st.WC    + (sh.WC    - s0.WC);
        st.CP    = st.CP    + (sh.CP    - s0.CP);
        st.R     = sh.R;
    end
    if ~isempty(ss) && ss.ok
        st.C_cur = st.C_cur + (ss.C_cur - s0.C_cur);
        st.K_cur = st.K_cur + (ss.K_cur - s0.K_cur);
        st.WC    = st.WC    + (ss.WC    - s0.WC);
        st.CP    = st.CP    + (ss.CP    - s0.CP);
        st.R     = ss.R * (s0.R' * st.R);
    end
    if ~isempty(sr) && sr.ok
        st.C_cur = st.C_cur + (sr.C_cur - s0.C_cur);
        st.K_cur = st.K_cur + (sr.K_cur - s0.K_cur);
        st.WC    = st.WC    + (sr.WC    - s0.WC);
        st.CP    = st.CP    + (sr.CP    - s0.CP);
        st.R     = sr.R * (s0.R' * st.R);
    end
end

function out = interp_s(cells, fi)
    n = numel(cells); fi = max(1, min(n, fi));
    i0 = floor(fi); i1 = min(n, i0 + 1); t = fi - i0;
    s0 = cells{i0}; s1 = cells{i1};
    if isempty(s0), out = s1; return; end
    if isempty(s1) || t < 1e-6, out = s0; return; end
    out = s0; fns = fieldnames(s0);
    for k = 1:numel(fns), out.(fns{k}) = (1 - t) * s0.(fns{k}) + t * s1.(fns{k}); end
end

function out = combine_s(s0, sh, sr)
    out = s0; if isempty(s0), return; end
    fns = fieldnames(s0);
    if ~isempty(sh)
        for k = 1:numel(fns), out.(fns{k}) = out.(fns{k}) + (sh.(fns{k}) - s0.(fns{k})); end
    end
    if ~isempty(sr)
        for k = 1:numel(fns), out.(fns{k}) = out.(fns{k}) + (sr.(fns{k}) - s0.(fns{k})); end
    end
end
