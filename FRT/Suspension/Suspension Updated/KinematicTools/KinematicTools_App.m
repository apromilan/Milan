%% 
classdef KinematicTools_App < matlab.apps.AppBase
%KINEMATICTOOLS_APP Mindent egyesito MATLAB App a KinematicTools szimulaciokhoz.
%   Inditas: KinematicTools_App
%   Funkciok:
%     - Osszes Quarter, Axle es Full Vehicle szimulacio inditasa egyetlen ablakbol
%     - Inputs/Points, Inputs/ARB es Inputs/Rocker Excel fajlok valasztasa es automatikus frissitese
%     - Pontkoordinatak (X, Y, Z) kozvetlen szerkesztese, 3D elonezet es mentes uj Excel fajlokba
%     - Szimulacios beallitasok (Settings) szerkesztese es visszaallitasa
%     - Elo eredmeny-dashboardok (3D nezetek, gorbek, 3x3 tablazatok, sarokertekek, utkozesvizsgalat)
%     - Output/*.mat verziozott eredmenyek bongeszese, osszehasonlitasa, visszatoltese es 3x3 Excel exportja

    properties (Access = public)
        UIFigure matlab.ui.Figure
    end

    properties (Access = private)
        % Felso vezerlosav
        dd_sim          matlab.ui.control.DropDown
        edt_note        matlab.ui.control.EditField
        btn_run         matlab.ui.control.Button
        lbl_status      matlab.ui.control.Label
        chk_live        matlab.ui.control.CheckBox
        sw_dark         matlab.ui.control.Switch
        is_dark         logical = false
        status_msg      char = ''
        status_col      double = [0.15 0.25 0.45]

        % Fo tabgroup
        tg_main         matlab.ui.container.TabGroup
        tab_in          matlab.ui.container.Tab
        tab_set         matlab.ui.container.Tab
        tab_res         matlab.ui.container.Tab
        tab_hist        matlab.ui.container.Tab

        % Tab 1 & 2 dinamikus kontener
        gl_in_host      matlab.ui.container.GridLayout
        gl_set_host     matlab.ui.container.GridLayout

        % Single / Axle mod komponensei
        dd_pts          matlab.ui.control.DropDown
        dd_arb          matlab.ui.control.DropDown
        dd_rk           matlab.ui.control.DropDown
        tbl_pts         matlab.ui.control.Table
        ax_pts          matlab.ui.control.UIAxes
        tbl_set         matlab.ui.control.Table
        points_dirty    logical = false

        % Full Vehicle mod komponensei
        fv_F_ui         struct
        fv_R_ui         struct
        fv_edt_trolls   matlab.ui.control.EditField
        fv_tbl_fset     matlab.ui.control.Table
        fv_tbl_rset     matlab.ui.control.Table
        fv_ax_prev      matlab.ui.control.UIAxes
        fv_F_dirty      logical = false
        fv_R_dirty      logical = false

        % Tab 3: Aktualis eredmeny
        btn_res_export  matlab.ui.control.Button
        lbl_res_info    matlab.ui.control.Label
        gl_res_body     matlab.ui.container.GridLayout
        current_res     = []
        current_ctx     = []        % a futtatott szimulacio bemenetei (elo frissiteshez)
        current_api     = []        % az aktualis dashboard API-ja (allapot lekerdezes)
        live_busy       logical = false
        live_pending    logical = false

        % Tab 4: Mentett eredmenyek & verziozo
        dd_hist         matlab.ui.control.DropDown
        btn_hist_load   matlab.ui.control.Button
        btn_hist_exp    matlab.ui.control.Button
        btn_hist_del    matlab.ui.control.Button
        lbl_hist_meta   matlab.ui.control.Label
        gl_hist_body    matlab.ui.container.GridLayout
        hist_file_map
        hist_loaded_res = []
    end

    methods (Access = public)
        function app = KinematicTools_App()
            root_dir = fileparts(mfilename('fullpath'));
            addpath(fullfile(root_dir, 'lib'));
            kt_migrate_legacy();

            app.buildUI();
            app.onSimulationChanged();
            app.scanHistoryFiles(false);

            if nargout == 0
                clear app;
            end
        end
    end

    methods (Access = private)
        function buildUI(app)
            app.UIFigure = uifigure('Name', 'KinematicTools — Egységes Szimulációs és Kiértékelő App', ...
                'WindowState', 'maximized');

            gl_root = uigridlayout(app.UIFigure, [2, 1]);
            gl_root.RowHeight = {54, '1x'};
            gl_root.Padding = [6 6 6 6];
            gl_root.RowSpacing = 6;

            % --- FELSO VEZERLOSAV ---
            pnl_top = uipanel(gl_root);
            pnl_top.Layout.Row = 1;
            pnl_top.Layout.Column = 1;

            gl_top = uigridlayout(pnl_top, [1, 10]);
            gl_top.ColumnWidth = {130, 285, 85, 160, 190, '1x', 145, 110, 70, 90};
            gl_top.Padding = [8 7 8 7];
            gl_top.ColumnSpacing = 8;

            uilabel(gl_top, 'Text', 'Szimuláció típusa:', 'FontSize', 13, 'FontWeight', 'bold');
            app.dd_sim = uidropdown(gl_top, ...
                'Items', app.getSimulationLabels(), ...
                'Value', 'Quarter — DAA Front (Bal első negyedautó)', ...
                'FontSize', 12, 'FontWeight', 'bold', ...
                'ValueChangedFcn', @(~, ~) app.onSimulationChanged());

            uilabel(gl_top, 'Text', 'Megjegyzés:', 'FontSize', 12, 'HorizontalAlignment', 'right');
            app.edt_note = uieditfield(gl_top, 'text', 'Placeholder', 'pl. Alap geometria v1...', 'FontSize', 12);

            app.btn_run = uibutton(gl_top, 'push', 'Text', '▶ Szimuláció futtatása', ...
                'FontSize', 13, 'FontWeight', 'bold', ...
                'BackgroundColor', [0.15 0.56 0.27], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.runSimulation());

            app.lbl_status = uilabel(gl_top, 'Text', 'Kész.', ...
                'FontSize', 12, 'FontWeight', 'bold', 'FontColor', [0.15 0.25 0.45]);

            uibutton(gl_top, 'push', 'Text', '? ARB & ANSYS Súgó', ...
                'FontSize', 11, 'FontWeight', 'bold', 'BackgroundColor', [0.18 0.44 0.72], 'FontColor', 'w', ...
                'Tooltip', 'ARB 3D kinematika, MR_ARB értelmezés és ANSYS tervezési menet', ...
                'ButtonPushedFcn', @(~, ~) kt_arb_help_dialog(strcmp(app.sw_dark.Value, 'Be')));

            app.chk_live = uicheckbox(gl_top, 'Text', 'Élő frissítés', 'Value', true, ...
                'FontSize', 12, 'FontWeight', 'bold', ...
                'Tooltip', ['A Settings / pont módosítások azonnal megjelennek a már lefuttatott ' ...
                            'eredményen (kinematikai változásnál automatikus újraszámolás, mentés nélkül).']);
            uilabel(gl_top, 'Text', 'Dark mode', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
            app.sw_dark = uiswitch(gl_top, 'slider', 'Items', {'Ki', 'Be'}, ...
                'Value', 'Ki', 'ValueChangedFcn', @(src, ~) app.setDarkMode(strcmp(src.Value, 'Be')));

            % --- FO TABGROUP ---
            app.tg_main = uitabgroup(gl_root);
            app.tg_main.Layout.Row = 2;
            app.tg_main.Layout.Column = 1;

            app.tab_in   = uitab(app.tg_main, 'Title', '1. Input fájlok & Pontok');
            app.tab_set  = uitab(app.tg_main, 'Title', '2. Beállítások (Settings)');
            app.tab_res  = uitab(app.tg_main, 'Title', '3. Aktuális Szimuláció Eredményei');
            app.tab_hist = uitab(app.tg_main, 'Title', '4. Mentett Eredmények & Verziókezelő');

            app.gl_in_host = uigridlayout(app.tab_in, [1, 1]);
            app.gl_in_host.Padding = [6 6 6 6];

            app.gl_set_host = uigridlayout(app.tab_set, [1, 1]);
            app.gl_set_host.Padding = [6 6 6 6];

            app.buildResultsTab();
            app.buildHistoryTab();
        end

        function labels = getSimulationLabels(~)
            labels = {
                'Quarter — DAA Front (Bal első negyedautó)';
                'Quarter — DAA Rear (Bal hátsó negyedautó)';
                'Quarter — Multilink Front (Bal első negyedautó)';
                'Quarter — Multilink Rear (Bal hátsó negyedautó)';
                'Axle — DAA Front (Első tengely, Bal + Jobb)';
                'Axle — DAA Rear (Hátsó tengely, Bal + Jobb)';
                'Axle — Multilink Front (Első tengely, Bal + Jobb)';
                'Axle — Multilink Rear (Hátsó tengely, Bal + Jobb)';
                'Full Vehicle — Teljes autó (Front + Rear)'};
        end

        function spec = getPresetSpec(~, sim_label)
            base_q_coll = struct( ...
                'RodDiameters',   '16 16 16 16 12 14', ...
                'MinClearance',   5, ...
                'MotorRadius',    60, ...
                'MotorLength',    120, ...
                'MotorOffset',    -40, ...
                'RimInnerRadius', 118, ...
                'RimOuterRadius', 127, ...
                'RimWidth',       180, ...
                'RimOffset',      0);

            if startsWith(sim_label, 'Full Vehicle')
                spec.is_vehicle = true;
                spec.target_rolls = [-3 -2 -1 -0.5 0 0.5 1 2 3];
                spec.front_def = struct('type', 'DAA', 'points', 'DAA_Front_Points.xlsx', 'arb', 'DAA_Front_ARB.xlsx', 'rocker', 'DAA_Front_Rocker.xlsx');
                spec.rear_def  = struct('type', 'DAA', 'points', 'DAA_Rear_Points.xlsx',  'arb', 'DAA_Rear_ARB.xlsx',  'rocker', 'DAA_Rear_Rocker.xlsx');
                spec.front_set = struct( ...
                    'SuspensionType', 'DAA', 'AxlePosition', 'Front', ...
                    'WheelTravel', '-30:5:30', 'Steering', '-20:5:20', 'Roll', '-3:1:3', ...
                    'WheelRadius', 203.2, 'RimDiameter', 254, 'TireWidth', 190, 'TireAlpha', 0.35, 'RimAlpha', 0.85, ...
                    'Wheelbase', 1530, 'CGHeight', 280, 'StaticRideHeight', 40, ...
                    'AntiPitchMode', 'dive', 'AntiPitchPercent', 50, 'PushrodForce', 1000, ...
                    'ARBType', 'U', 'PushrodMount', 'upright');
                spec.rear_set = struct( ...
                    'SuspensionType', 'DAA', 'AxlePosition', 'Rear', ...
                    'WheelTravel', '-30:5:30', 'Steering', '0', 'Roll', '-3:1:3', ...
                    'WheelRadius', 203.2, 'RimDiameter', 254, 'TireWidth', 190, 'TireAlpha', 0.35, 'RimAlpha', 0.85, ...
                    'Wheelbase', 1530, 'CGHeight', 280, 'StaticRideHeight', 40, ...
                    'AntiPitchMode', 'squat', 'AntiPitchPercent', 50, 'PushrodForce', 1000, ...
                    'ARBType', 'U', 'PushrodMount', 'upright');
                return;
            end

            spec.is_vehicle = false;
            if contains(sim_label, 'Quarter')
                spec.mode = 'Quarter';
                wt_def = '-30:2:30';
                roll_def = '0';
            else
                spec.mode = 'Axle';
                wt_def = '-30:5:30';
                roll_def = '-3:1:3';
            end

            if contains(sim_label, 'DAA')
                spec.model_type = 'DAA';
                mdl_pre = 'DAA';
            else
                spec.model_type = 'MULTILINK';
                mdl_pre = 'Multilink';
            end

            if contains(sim_label, 'Front')
                spec.axle_pos = 'Front';
                steer_def = '-20:2:20';
                if strcmp(spec.mode, 'Axle'), steer_def = '-20:5:20'; end
                anti_m = 'dive';
            else
                spec.axle_pos = 'Rear';
                steer_def = '0';
                anti_m = 'squat';
            end

            spec.case_name = sprintf('%s_%s', mdl_pre, spec.axle_pos);
            spec.default_files = struct( ...
                'points', sprintf('%s_%s_Points.xlsx', mdl_pre, spec.axle_pos), ...
                'arb',    sprintf('%s_%s_ARB.xlsx',    mdl_pre, spec.axle_pos), ...
                'rocker', sprintf('%s_%s_Rocker.xlsx', mdl_pre, spec.axle_pos));

            if strcmp(spec.mode, 'Quarter') && strcmp(spec.model_type, 'MULTILINK')
                arb_def = 'none';
            else
                arb_def = 'U';
            end

            s = struct( ...
                'SuspensionType',   spec.model_type, ...
                'AxlePosition',     spec.axle_pos, ...
                'WheelTravel',      wt_def, ...
                'Steering',         steer_def, ...
                'Roll',             roll_def, ...
                'WheelRadius',      203.2, ...
                'RimDiameter',      254, ...
                'TireWidth',        190, ...
                'TireAlpha',        0.35, ...
                'RimAlpha',         0.85, ...
                'Wheelbase',        1530, ...
                'CGHeight',         280, ...
                'StaticRideHeight', 40, ...
                'AntiPitchMode',    anti_m, ...
                'AntiPitchPercent', 50, ...
                'PushrodForce',     1000, ...
                'ARBType',          arb_def);

            if strcmp(spec.model_type, 'MULTILINK')
                s.PushrodMount = 'upright';
            end

            if strcmp(spec.mode, 'Quarter')
                cfn = fieldnames(base_q_coll);
                for k = 1:numel(cfn)
                    s.(cfn{k}) = base_q_coll.(cfn{k});
                end
            end
            spec.default_settings = s;
        end

        function onSimulationChanged(app)
            spec = app.getPresetSpec(app.dd_sim.Value);
            delete(app.gl_in_host.Children);
            delete(app.gl_set_host.Children);

            if spec.is_vehicle
                app.buildFullVehicleSetupUI(spec);
            else
                app.buildSingleSetupUI(spec);
            end
        end

        %% ==================== SINGLE / AXLE SETUP UI ====================
        function buildSingleSetupUI(app, spec)
            gl_in = uigridlayout(app.gl_in_host, [2, 1]);
            gl_in.RowHeight = {96, '1x'};
            gl_in.Padding = [2 2 2 2];
            gl_in.RowSpacing = 8;

            pnl_sel = uipanel(gl_in, 'Title', 'Bemeneti Excel fájlok kiválasztása (Inputs/Points, Inputs/ARB, Inputs/Rocker)', ...
                'FontWeight', 'bold', 'FontSize', 12);
            pnl_sel.Layout.Row = 1;
            pnl_sel.Layout.Column = 1;

            gl_sel = uigridlayout(pnl_sel, [2, 5]);
            gl_sel.RowHeight = {22, 32};
            gl_sel.ColumnWidth = {'1x', '1x', '1x', 200, 210};
            gl_sel.Padding = [8 4 8 6];
            gl_sel.RowSpacing = 2;
            gl_sel.ColumnSpacing = 8;

            uilabel(gl_sel, 'Text', 'Rúdpontok Excel (Inputs/Points):', 'FontWeight', 'bold');
            uilabel(gl_sel, 'Text', 'ARB pontok Excel (Inputs/ARB):', 'FontWeight', 'bold');
            uilabel(gl_sel, 'Text', 'Rocker pontok Excel (Inputs/Rocker):', 'FontWeight', 'bold');
            uilabel(gl_sel, 'Text', '');
            uilabel(gl_sel, 'Text', '');

            app.dd_pts = uidropdown(gl_sel, 'Items', {'-'}, 'FontSize', 12);
            app.dd_arb = uidropdown(gl_sel, 'Items', {'Nincs (ARB kikapcsolva)'}, 'FontSize', 12);
            app.dd_rk  = uidropdown(gl_sel, 'Items', {'-'}, 'FontSize', 12);

            uibutton(gl_sel, 'push', 'Text', '↻ Fájlok & Pontok frissítése', ...
                'FontSize', 12, 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(~, ~) app.populateSingleDropdowns(false));

            uibutton(gl_sel, 'push', 'Text', '💾 Pontok mentése Excelbe...', ...
                'FontSize', 12, ...
                'ButtonPushedFcn', @(~, ~) app.saveSinglePointsToExcel());

            gl_pts_view = uigridlayout(gl_in, [1, 2]);
            gl_pts_view.Layout.Row = 2;
            gl_pts_view.Layout.Column = 1;
            gl_pts_view.ColumnWidth = {'1.35x', '1x'};
            gl_pts_view.Padding = [0 0 0 0];
            gl_pts_view.ColumnSpacing = 8;

            pnl_tbl = uipanel(gl_pts_view, 'Title', 'Összes behívott pont (Points + Rocker + ARB) — X/Y/Z közvetlenül szerkeszthető', ...
                'FontWeight', 'bold', 'FontSize', 12);
            pnl_tbl.Layout.Row = 1;
            pnl_tbl.Layout.Column = 1;
            gt = uigridlayout(pnl_tbl, [1, 1]);
            gt.Padding = [6 6 6 6];

            app.tbl_pts = uitable(gt, ...
                'ColumnName', {'Forrás', 'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, ...
                'ColumnWidth', {80, '1x', 95, 95, 95}, ...
                'ColumnEditable', [false false true true true], ...
                'RowName', {}, 'FontSize', 12, ...
                'CellEditCallback', @(~, ~) app.onSinglePointsEdited());

            pnl_3d = uipanel(gl_pts_view, 'Title', 'Behívott pontok 3D előnézete', ...
                'FontWeight', 'bold', 'FontSize', 12);
            pnl_3d.Layout.Row = 1;
            pnl_3d.Layout.Column = 2;
            ga = uigridlayout(pnl_3d, [1, 1]);
            ga.Padding = [6 6 6 6];
            app.ax_pts = uiaxes(ga);

            % Settings tab
            gl_set = uigridlayout(app.gl_set_host, [2, 1]);
            gl_set.RowHeight = {38, '1x'};
            gl_set.Padding = [2 2 2 2];
            gl_set.RowSpacing = 6;

            gl_sbar = uigridlayout(gl_set, [1, 2]);
            gl_sbar.Layout.Row = 1;
            gl_sbar.Layout.Column = 1;
            gl_sbar.ColumnWidth = {'1x', 240};
            gl_sbar.Padding = [0 0 0 0];

            uilabel(gl_sbar, 'Text', 'Az "Érték" oszlop cellái szerkeszthetők (tartományok: pl. -30:2:30, vektorok: pl. 16 16 16 16 12 14).', ...
                'FontSize', 12);
            uibutton(gl_sbar, 'push', 'Text', 'Alapértelmezett Settings visszaállítása', ...
                'FontSize', 12, 'ButtonPushedFcn', @(~, ~) app.resetSingleSettings());

            [~, init_rows] = kt_settings_metadata(spec.default_settings, spec.model_type, spec.mode);
            app.tbl_set = uitable(gl_set, 'Data', init_rows, ...
                'ColumnName', {'Paraméter', 'Érték', 'Mértékegység', 'Leírás'}, ...
                'ColumnWidth', {170, 180, 95, '1x'}, ...
                'ColumnEditable', [false true false false], ...
                'RowName', {}, 'FontSize', 12, ...
                'CellEditCallback', @(~, ~) app.onSettingsEdited());
            app.tbl_set.Layout.Row = 2;
            app.tbl_set.Layout.Column = 1;

            app.dd_pts.DropDownOpeningFcn = @(~, ~) app.syncSingleDropdownItemsOnly();
            app.dd_arb.DropDownOpeningFcn = @(~, ~) app.syncSingleDropdownItemsOnly();
            app.dd_rk.DropDownOpeningFcn  = @(~, ~) app.syncSingleDropdownItemsOnly();

            app.dd_pts.ValueChangedFcn = @(~, ~) app.onSingleFileChanged(false);
            app.dd_arb.ValueChangedFcn = @(~, ~) app.onSingleFileChanged(true);
            app.dd_rk.ValueChangedFcn  = @(~, ~) app.onSingleFileChanged(false);

            app.populateSingleDropdowns(true);
        end

        function [pts_list, arb_list, rk_list] = scanInputFolders(~)
            p = kt_paths();
            kt_migrate_legacy();
            pts_list = kt_list_input_files(p.points_dir);
            arb_list = [{'Nincs (ARB kikapcsolva)'}, kt_list_input_files(p.arb_dir)];
            rk_list  = kt_list_input_files(p.rocker_dir);
            if isempty(pts_list), pts_list = {'(Nincs fájl az Inputs/Points mappában)'}; end
            if isempty(rk_list),  rk_list  = {'(Nincs fájl az Inputs/Rocker mappában)'}; end
        end

        function syncSingleDropdownItemsOnly(app)
            [pts_list, arb_list, rk_list] = app.scanInputFolders();
            cp = app.dd_pts.Value; ca = app.dd_arb.Value; cr = app.dd_rk.Value;
            app.dd_pts.Items = pts_list;
            app.dd_arb.Items = arb_list;
            app.dd_rk.Items  = rk_list;
            if any(strcmp(pts_list, cp)), app.dd_pts.Value = cp; end
            if any(strcmp(arb_list, ca)), app.dd_arb.Value = ca; end
            if any(strcmp(rk_list,  cr)), app.dd_rk.Value  = cr; end
        end

        function populateSingleDropdowns(app, use_defaults)
            spec = app.getPresetSpec(app.dd_sim.Value);
            [pts_list, arb_list, rk_list] = app.scanInputFolders();
            cp = app.dd_pts.Value; ca = app.dd_arb.Value; cr = app.dd_rk.Value;

            app.dd_pts.Items = pts_list;
            app.dd_arb.Items = arb_list;
            app.dd_rk.Items  = rk_list;

            if use_defaults
                app.dd_pts.Value = app.pickMatch(pts_list, spec.default_files.points);
                if strcmpi(strtrim(char(spec.default_settings.ARBType)), 'none')
                    app.dd_arb.Value = 'Nincs (ARB kikapcsolva)';
                else
                    app.dd_arb.Value = app.pickMatch(arb_list, spec.default_files.arb);
                end
                app.dd_rk.Value = app.pickMatch(rk_list, spec.default_files.rocker);
            else
                if any(strcmp(pts_list, cp)), app.dd_pts.Value = cp; end
                if any(strcmp(arb_list, ca)), app.dd_arb.Value = ca; end
                if any(strcmp(rk_list,  cr)), app.dd_rk.Value  = cr; end
            end
            app.points_dirty = false;
            app.reloadSinglePointsPreview(false);
        end

        function reloadSinglePointsPreview(app, arb_changed)
            if nargin < 2, arb_changed = false; end
            spec = app.getPresetSpec(app.dd_sim.Value);
            try
                files_sel = struct('points', app.dd_pts.Value, 'arb', app.dd_arb.Value, 'rocker', app.dd_rk.Value);
                cur_set = app.getSingleSettingsStruct(spec.default_settings);
                if arb_changed
                    if startsWith(lower(app.dd_arb.Value), 'nincs')
                        cur_set.ARBType = 'none';
                    elseif strcmpi(strtrim(char(cur_set.ARBType)), 'none')
                        cur_set.ARBType = 'U';
                    end
                    [~, rows_upd] = kt_settings_metadata(cur_set, spec.model_type, spec.mode);
                    app.tbl_set.Data = rows_upd;
                end
                cfg_prev = kt_load_split_config(spec.case_name, spec.mode, spec.model_type, spec.axle_pos, files_sel, cur_set);
                T = cfg_prev.all_points_table;
                app.tbl_pts.Data = [cellstr(T.Forras), cellstr(T.Name), kt_fmt3(T.X), kt_fmt3(T.Y), kt_fmt3(T.Z)];
                app.points_dirty = false;
                app.plotPointsPreview(app.ax_pts, T, 'Statikus pontok (bal oldal)');
                app.setStatus(sprintf('Betöltve: %d pont (%s | %s | %s)', height(T), ...
                    cfg_prev.input_files.points, cfg_prev.input_files.rocker, cfg_prev.input_files.arb), [0.15 0.25 0.45]);
            catch err
                app.tbl_pts.Data = {};
                cla(app.ax_pts);
                app.setStatus(['Hiba a pontok betöltésekor: ' err.message], [0.75 0.1 0.1]);
            end
        end

        function onSingleFileChanged(app, arb_changed)
            app.reloadSinglePointsPreview(arb_changed);
            app.liveUpdate(true);
        end

        function onSinglePointsEdited(app)
            app.points_dirty = true;
            T_ed = app.tableDataToPointsTable(app.tbl_pts.Data);
            if ~isempty(T_ed)
                app.plotPointsPreview(app.ax_pts, T_ed, 'Módosított statikus pontok (nem mentett)');
                app.setStatus(sprintf('Pontok módosítva (%d pont). Futtatáskor ezek az értékek lesznek használva.', height(T_ed)), [0.65 0.35 0.0]);
                app.liveUpdate(true);
            end
        end

        function saveSinglePointsToExcel(app)
            T = app.tableDataToPointsTable(app.tbl_pts.Data);
            if isempty(T)
                uialert(app.UIFigure, 'Nincs menthető pont a táblázatban.', 'Mentés');
                return;
            end
            spec = app.getPresetSpec(app.dd_sim.Value);
            ans_name = inputdlg({'Add meg az új geometria alapnevét (pl. DAA_Front_Mod):'}, ...
                'Pontok mentése Excelbe (Points / Rocker / ARB)', [1 55], {[spec.case_name '_Mod']});
            if isempty(ans_name) || isempty(strtrim(ans_name{1})), return; end

            base = regexprep(strtrim(ans_name{1}), '[^a-zA-Z0-9_\-]', '_');
            p = kt_paths();
            try
                m_pts = (T.Forras == "Points");
                m_rk  = (T.Forras == "Rocker");
                m_arb = (T.Forras == "ARB");

                f_pts = [base '_Points.xlsx'];
                f_rk  = [base '_Rocker.xlsx'];
                writetable(T(m_pts, {'Name','X','Y','Z'}), fullfile(p.points_dir, f_pts), 'Sheet', 'Points');
                writetable(T(m_rk,  {'Name','X','Y','Z'}), fullfile(p.rocker_dir, f_rk),  'Sheet', 'Rocker');

                f_arb = '';
                if any(m_arb)
                    f_arb = [base '_ARB.xlsx'];
                    writetable(T(m_arb, {'Name','X','Y','Z'}), fullfile(p.arb_dir, f_arb), 'Sheet', 'ARB');
                end

                app.syncSingleDropdownItemsOnly();
                app.dd_pts.Value = f_pts;
                app.dd_rk.Value  = f_rk;
                if ~isempty(f_arb), app.dd_arb.Value = f_arb; end
                app.points_dirty = false;
                app.reloadSinglePointsPreview(false);
                app.setStatus(sprintf('Pontok elmentve új Excel fájlokba: %s / %s', f_pts, f_rk), [0.1 0.5 0.2]);
            catch err
                uialert(app.UIFigure, err.message, 'Excel mentési hiba');
            end
        end

        function resetSingleSettings(app)
            spec = app.getPresetSpec(app.dd_sim.Value);
            [~, rows] = kt_settings_metadata(spec.default_settings, spec.model_type, spec.mode);
            app.tbl_set.Data = rows;
            app.setStatus('Beállítások visszaállítva az alapértelmezett értékekre.', [0.15 0.25 0.45]);
            app.liveUpdate(false);
        end

        function s = getSingleSettingsStruct(app, base)
            s = base;
            d = app.tbl_set.Data;
            for r = 1:size(d, 1)
                s.(char(d{r, 1})) = d{r, 2};
            end
        end

        %% ==================== FULL VEHICLE SETUP UI ====================
        function buildFullVehicleSetupUI(app, spec)
            gl_in = uigridlayout(app.gl_in_host, [2, 1]);
            gl_in.RowHeight = {38, '1x'};
            gl_in.Padding = [2 2 2 2];
            gl_in.RowSpacing = 6;

            gl_bar = uigridlayout(gl_in, [1, 3]);
            gl_bar.Layout.Row = 1;
            gl_bar.Layout.Column = 1;
            gl_bar.ColumnWidth = {'1x', 220, 230};
            gl_bar.Padding = [0 0 0 0];

            uilabel(gl_bar, 'Text', 'Válaszd ki az első és hátsó tengely Excel fájljait (Points / ARB / Rocker). Az X/Y/Z cellák helyben is szerkeszthetők.', ...
                'FontSize', 12);
            uibutton(gl_bar, 'push', 'Text', '↻ Fájlok & Pontok frissítése', ...
                'FontSize', 12, 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(~, ~) app.refreshVehicleAll());
            uibutton(gl_bar, 'push', 'Text', '👁 Teljes jármű 3D előnézet', ...
                'FontSize', 12, 'ButtonPushedFcn', @(~, ~) app.updateVehiclePreview3D());

            gl_cols = uigridlayout(gl_in, [1, 3]);
            gl_cols.Layout.Row = 2;
            gl_cols.Layout.Column = 1;
            gl_cols.ColumnWidth = {'1x', '1x', '0.95x'};
            gl_cols.Padding = [0 0 0 0];
            gl_cols.ColumnSpacing = 8;

            app.fv_F_ui = app.buildVehicleAxlePanel(gl_cols, 1, 'Első tengely (Front)', spec.front_def, true);
            app.fv_R_ui = app.buildVehicleAxlePanel(gl_cols, 2, 'Hátsó tengely (Rear)', spec.rear_def, false);

            pnl_3d = uipanel(gl_cols, 'Title', 'Teljes autó statikus 3D előnézet', 'FontWeight', 'bold', 'FontSize', 12);
            pnl_3d.Layout.Row = 1;
            pnl_3d.Layout.Column = 3;
            g3 = uigridlayout(pnl_3d, [1, 1]);
            g3.Padding = [6 6 6 6];
            app.fv_ax_prev = uiaxes(g3);

            % Settings tab
            gl_set = uigridlayout(app.gl_set_host, [2, 2]);
            gl_set.RowHeight = {42, '1x'};
            gl_set.ColumnWidth = {'1x', '1x'};
            gl_set.Padding = [2 2 2 2];
            gl_set.RowSpacing = 6;
            gl_set.ColumnSpacing = 10;

            pnl_tr = uipanel(gl_set, 'BorderType', 'line');
            pnl_tr.Layout.Row = 1;
            pnl_tr.Layout.Column = [1 2];
            gtr = uigridlayout(pnl_tr, [1, 3]);
            gtr.ColumnWidth = {260, 320, '1x'};
            gtr.Padding = [8 4 8 4];
            uilabel(gtr, 'Text', 'Görbecsalád TargetRolls szögek [deg]:', 'FontWeight', 'bold', 'FontSize', 12);
            app.fv_edt_trolls = uieditfield(gtr, 'text', 'Value', strtrim(sprintf('%.4g ', spec.target_rolls)), 'FontSize', 12, ...
                'ValueChangedFcn', @(~, ~) app.onSettingsEdited());
            uibutton(gtr, 'push', 'Text', 'Alapértelmezett Settings visszaállítása', 'FontSize', 12, ...
                'ButtonPushedFcn', @(~, ~) app.resetVehicleSettings());

            p_fs = uipanel(gl_set, 'Title', 'Első tengely (Front) Settings', 'FontWeight', 'bold', 'FontSize', 12);
            p_fs.Layout.Row = 2; p_fs.Layout.Column = 1;
            g_fs = uigridlayout(p_fs, [1, 1]); g_fs.Padding = [6 6 6 6];
            [~, f_rows] = kt_settings_metadata(spec.front_set, spec.front_def.type, 'Axle');
            app.fv_tbl_fset = uitable(g_fs, 'Data', f_rows, ...
                'ColumnName', {'Paraméter', 'Érték', 'Mértékegység', 'Leírás'}, ...
                'ColumnWidth', {150, 140, 80, '1x'}, 'ColumnEditable', [false true false false], 'RowName', {}, ...
                'CellEditCallback', @(~, ~) app.onSettingsEdited());

            p_rs = uipanel(gl_set, 'Title', 'Hátsó tengely (Rear) Settings', 'FontWeight', 'bold', 'FontSize', 12);
            p_rs.Layout.Row = 2; p_rs.Layout.Column = 2;
            g_rs = uigridlayout(p_rs, [1, 1]); g_rs.Padding = [6 6 6 6];
            [~, r_rows] = kt_settings_metadata(spec.rear_set, spec.rear_def.type, 'Axle');
            app.fv_tbl_rset = uitable(g_rs, 'Data', r_rows, ...
                'ColumnName', {'Paraméter', 'Érték', 'Mértékegység', 'Leírás'}, ...
                'ColumnWidth', {150, 140, 80, '1x'}, 'ColumnEditable', [false true false false], 'RowName', {}, ...
                'CellEditCallback', @(~, ~) app.onSettingsEdited());

            app.fv_F_dirty = false;
            app.fv_R_dirty = false;
            app.refreshVehicleSide(true);
            app.refreshVehicleSide(false);
        end

        function ui = buildVehicleAxlePanel(app, parent_gl, col_i, title_str, def, is_front)
            pnl = uipanel(parent_gl, 'Title', title_str, 'FontWeight', 'bold', 'FontSize', 12);
            pnl.Layout.Row = 1;
            pnl.Layout.Column = col_i;

            g = uigridlayout(pnl, [2, 1]);
            g.RowHeight = {138, '1x'};
            g.Padding = [6 6 6 6];
            g.RowSpacing = 6;

            gs = uigridlayout(g, [4, 2]);
            gs.Layout.Row = 1;
            gs.Layout.Column = 1;
            gs.ColumnWidth = {145, '1x'};
            gs.RowHeight = {27, 27, 27, 27};
            gs.Padding = [2 2 2 2];
            gs.RowSpacing = 3;

            [pts_list, arb_list, rk_list] = app.scanInputFolders();

            uilabel(gs, 'Text', 'Típus:', 'FontWeight', 'bold');
            ui.dd_type = uidropdown(gs, 'Items', {'DAA', 'MULTILINK'}, 'Value', upper(def.type));

            uilabel(gs, 'Text', 'Rúdpontok Excel:', 'FontWeight', 'bold');
            ui.dd_pts = uidropdown(gs, 'Items', pts_list, 'Value', app.pickMatch(pts_list, def.points));

            uilabel(gs, 'Text', 'ARB pontok Excel:', 'FontWeight', 'bold');
            ui.dd_arb = uidropdown(gs, 'Items', arb_list, 'Value', app.pickMatch(arb_list, def.arb));

            uilabel(gs, 'Text', 'Rocker pontok Excel:', 'FontWeight', 'bold');
            ui.dd_rk = uidropdown(gs, 'Items', rk_list, 'Value', app.pickMatch(rk_list, def.rocker));

            ui.tbl = uitable(g, ...
                'ColumnName', {'Forrás', 'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, ...
                'ColumnWidth', {68, '1x', 78, 78, 78}, ...
                'ColumnEditable', [false false true true true], ...
                'RowName', {});
            ui.tbl.Layout.Row = 2;
            ui.tbl.Layout.Column = 1;

            ui.dd_pts.DropDownOpeningFcn = @(~, ~) app.syncVehicleDropdowns(is_front);
            ui.dd_arb.DropDownOpeningFcn = @(~, ~) app.syncVehicleDropdowns(is_front);
            ui.dd_rk.DropDownOpeningFcn  = @(~, ~) app.syncVehicleDropdowns(is_front);

            ui.dd_type.ValueChangedFcn = @(~, ~) app.onVehicleFileChanged(is_front);
            ui.dd_pts.ValueChangedFcn  = @(~, ~) app.onVehicleFileChanged(is_front);
            ui.dd_arb.ValueChangedFcn  = @(~, ~) app.onVehicleFileChanged(is_front);
            ui.dd_rk.ValueChangedFcn   = @(~, ~) app.onVehicleFileChanged(is_front);
            ui.tbl.CellEditCallback    = @(~, ~) app.onVehiclePointsEdited(is_front);
        end

        function syncVehicleDropdowns(app, is_front)
            if is_front, ui = app.fv_F_ui; else, ui = app.fv_R_ui; end
            [pts_list, arb_list, rk_list] = app.scanInputFolders();
            cp = ui.dd_pts.Value; ca = ui.dd_arb.Value; cr = ui.dd_rk.Value;
            ui.dd_pts.Items = pts_list;
            ui.dd_arb.Items = arb_list;
            ui.dd_rk.Items  = rk_list;
            if any(strcmp(pts_list, cp)), ui.dd_pts.Value = cp; end
            if any(strcmp(arb_list, ca)), ui.dd_arb.Value = ca; end
            if any(strcmp(rk_list,  cr)), ui.dd_rk.Value  = cr; end
            if is_front, app.fv_F_ui = ui; else, app.fv_R_ui = ui; end
        end

        function refreshVehicleAll(app)
            app.syncVehicleDropdowns(true);
            app.syncVehicleDropdowns(false);
            app.refreshVehicleSide(true);
            app.refreshVehicleSide(false);
        end

        function refreshVehicleSide(app, is_front)
            spec = app.getPresetSpec(app.dd_sim.Value);
            if is_front
                ui = app.fv_F_ui; tbl_s = app.fv_tbl_fset; base_s = spec.front_set; axle_pos = 'Front';
            else
                ui = app.fv_R_ui; tbl_s = app.fv_tbl_rset; base_s = spec.rear_set;  axle_pos = 'Rear';
            end
            try
                fsel = struct('points', ui.dd_pts.Value, 'arb', ui.dd_arb.Value, 'rocker', ui.dd_rk.Value);
                cur_s = app.tableToStruct(tbl_s.Data, base_s);
                cur_s.SuspensionType = ui.dd_type.Value;
                cfg_p = kt_load_split_config(['Vehicle_' axle_pos], 'Axle', ui.dd_type.Value, axle_pos, fsel, cur_s);
                T = cfg_p.all_points_table;
                ui.tbl.Data = [cellstr(T.Forras), cellstr(T.Name), kt_fmt3(T.X), kt_fmt3(T.Y), kt_fmt3(T.Z)];
                if is_front
                    app.fv_F_ui = ui; app.fv_F_dirty = false;
                else
                    app.fv_R_ui = ui; app.fv_R_dirty = false;
                end
                app.updateVehiclePreview3D();
                app.setStatus(sprintf('Pontok betöltve (%s: %d pont).', axle_pos, height(T)), [0.15 0.25 0.45]);
            catch err
                ui.tbl.Data = {};
                app.setStatus(sprintf('Hiba (%s pontok): %s', axle_pos, err.message), [0.75 0.1 0.1]);
            end
        end

        function onVehicleFileChanged(app, is_front)
            app.refreshVehicleSide(is_front);
            app.liveUpdate(true);
        end

        function onVehiclePointsEdited(app, is_front)
            if is_front, app.fv_F_dirty = true; else, app.fv_R_dirty = true; end
            app.updateVehiclePreview3D();
            app.setStatus('Jármű pontok módosítva a táblázatban.', [0.65 0.35 0.0]);
            app.liveUpdate(true);
        end

        function updateVehiclePreview3D(app)
            if isempty(app.fv_ax_prev) || ~isvalid(app.fv_ax_prev), return; end
            Tf = app.tableDataToPointsTable(app.fv_F_ui.tbl.Data);
            Tr = app.tableDataToPointsTable(app.fv_R_ui.tbl.Data);
            T = [Tf; Tr];
            app.plotPointsPreview(app.fv_ax_prev, T, 'Front + Rear statikus pontok');
        end

        function resetVehicleSettings(app)
            spec = app.getPresetSpec(app.dd_sim.Value);
            app.fv_edt_trolls.Value = strtrim(sprintf('%.4g ', spec.target_rolls));
            [~, fr] = kt_settings_metadata(spec.front_set, app.fv_F_ui.dd_type.Value, 'Axle');
            [~, rr] = kt_settings_metadata(spec.rear_set,  app.fv_R_ui.dd_type.Value, 'Axle');
            app.fv_tbl_fset.Data = fr;
            app.fv_tbl_rset.Data = rr;
            app.setStatus('Full Vehicle beállítások visszaállítva.', [0.15 0.25 0.45]);
            app.liveUpdate(false);
        end

        %% ==================== RESULTS & HISTORY TABS ====================
        function buildResultsTab(app)
            gl = uigridlayout(app.tab_res, [2, 1]);
            gl.RowHeight = {42, '1x'};
            gl.Padding = [4 4 4 4];
            gl.RowSpacing = 4;

            pnl_bar = uipanel(gl);
            pnl_bar.Layout.Row = 1;
            pnl_bar.Layout.Column = 1;

            gb = uigridlayout(pnl_bar, [1, 2]);
            gb.ColumnWidth = {'1x', 240};
            gb.Padding = [8 4 8 4];

            app.lbl_res_info = uilabel(gb, 'Text', 'Még nincs lefuttatott szimuláció ebben a munkamenetben.', ...
                'FontSize', 12, 'FontWeight', 'bold');

            app.btn_res_export = uibutton(gb, 'push', 'Text', '📊 3x3 Mátrix export Excelbe...', ...
                'FontSize', 12, 'Enable', 'off', ...
                'ButtonPushedFcn', @(~, ~) app.export3x3Dialog(app.current_res));

            app.gl_res_body = uigridlayout(gl, [1, 1]);
            app.gl_res_body.Layout.Row = 2;
            app.gl_res_body.Layout.Column = 1;
            app.gl_res_body.Padding = [2 2 2 2];

            uilabel(app.gl_res_body, 'Text', 'Kattints a "▶ Szimuláció futtatása" gombra a számítás indításához!', ...
                'HorizontalAlignment', 'center', 'FontSize', 14, 'FontColor', [0.4 0.4 0.45]);
        end

        function buildHistoryTab(app)
            gl = uigridlayout(app.tab_hist, [2, 1]);
            gl.RowHeight = {48, '1x'};
            gl.Padding = [4 4 4 4];
            gl.RowSpacing = 4;

            pnl_top = uipanel(gl);
            pnl_top.Layout.Row = 1;
            pnl_top.Layout.Column = 1;

            gt = uigridlayout(pnl_top, [1, 7]);
            gt.ColumnWidth = {165, 360, 88, 200, 145, 115, '1x'};
            gt.Padding = [8 6 8 6];
            gt.ColumnSpacing = 6;

            uilabel(gt, 'Text', 'Mentett eredmény (.mat):', 'FontSize', 12, 'FontWeight', 'bold');
            app.dd_hist = uidropdown(gt, 'Items', {'-'}, 'FontSize', 12);
            uibutton(gt, 'push', 'Text', '↻ Frissít', 'FontSize', 12, ...
                'ButtonPushedFcn', @(~, ~) app.scanHistoryFiles(true));

            app.btn_hist_load = uibutton(gt, 'push', 'Text', '📥 Betöltés szerkesztésre', ...
                'FontSize', 12, 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(~, ~) app.loadHistoryToEditor());

            app.btn_hist_exp = uibutton(gt, 'push', 'Text', '📊 3x3 Export (.xlsx)', ...
                'FontSize', 12, ...
                'ButtonPushedFcn', @(~, ~) app.export3x3Dialog(app.hist_loaded_res));

            app.btn_hist_del = uibutton(gt, 'push', 'Text', '🗑 Törlés', ...
                'FontSize', 12, 'BackgroundColor', [0.85 0.25 0.25], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.deleteHistorySelected());

            app.lbl_hist_meta = uilabel(gt, 'Text', '', 'FontSize', 12, 'FontWeight', 'bold');

            app.gl_hist_body = uigridlayout(gl, [1, 1]);
            app.gl_hist_body.Layout.Row = 2;
            app.gl_hist_body.Layout.Column = 1;
            app.gl_hist_body.Padding = [0 0 0 0];

            app.hist_file_map = containers.Map();
            app.dd_hist.DropDownOpeningFcn = @(~, ~) app.refreshHistoryDropdownOnly();
            app.dd_hist.ValueChangedFcn    = @(~, ~) app.loadHistorySelected();
        end

        function [labels, fmap] = buildHistoryEntries(~)
            p = kt_paths();
            kt_migrate_legacy();
            files = dir(fullfile(p.output, '*.mat'));
            fmap = containers.Map();
            if isempty(files)
                labels = {};
                return;
            end
            [~, idx] = sort([files.datenum], 'descend');
            files = files(idx);
            labels = cell(numel(files), 1);
            for k = 1:numel(files)
                fn = files(k).name;
                fp = fullfile(p.output, fn);
                note_txt = '';
                try
                    m = matfile(fp);
                    if isprop(m, 'res')
                        r_hdr = m.res;
                        if isfield(r_hdr, 'meta') && isfield(r_hdr.meta, 'note') && ~isempty(r_hdr.meta.note)
                            note_txt = ['  |  ' r_hdr.meta.note];
                        end
                    end
                catch
                end
                lbl = [fn note_txt];
                labels{k} = lbl;
                fmap(lbl) = fp;
            end
        end

        function refreshHistoryDropdownOnly(app)
            prev_val = app.dd_hist.Value;
            [labels, fmap] = app.buildHistoryEntries();
            if isempty(labels), return; end
            app.hist_file_map = fmap;
            app.dd_hist.Items = labels;
            if any(strcmp(labels, prev_val))
                app.dd_hist.Value = prev_val;
            end
        end

        function scanHistoryFiles(app, keep_current)
            prev_val = app.dd_hist.Value;
            [labels, fmap] = app.buildHistoryEntries();
            if isempty(labels)
                app.hist_file_map = containers.Map();
                app.dd_hist.Items = {'(Nincs .mat eredményfájl az Output mappában)'};
                app.dd_hist.Enable = 'off';
                app.btn_hist_load.Enable = 'off';
                app.btn_hist_exp.Enable  = 'off';
                app.btn_hist_del.Enable  = 'off';
                app.hist_loaded_res = [];
                delete(app.gl_hist_body.Children);
                uilabel(app.gl_hist_body, 'Text', 'Az Output mappa jelenleg üres. Futtass le egy szimulációt!', ...
                    'HorizontalAlignment', 'center', 'FontSize', 14);
                app.lbl_hist_meta.Text = '';
                return;
            end

            app.hist_file_map = fmap;
            app.dd_hist.Enable = 'on';
            app.btn_hist_load.Enable = 'on';
            app.btn_hist_exp.Enable  = 'on';
            app.btn_hist_del.Enable  = 'on';
            app.dd_hist.Items = labels;
            if keep_current && any(strcmp(labels, prev_val))
                app.dd_hist.Value = prev_val;
            else
                app.dd_hist.Value = labels{1};
            end
            app.loadHistorySelected();
        end

        function loadHistorySelected(app)
            if ~isKey(app.hist_file_map, app.dd_hist.Value), return; end
            fp = app.hist_file_map(app.dd_hist.Value);
            delete(app.gl_hist_body.Children);

            try
                D = load(fp);
                if ~isfield(D, 'res')
                    uilabel(app.gl_hist_body, 'Text', 'A kiválasztott .mat fájl nem tartalmaz res struktúrát.', 'HorizontalAlignment', 'center');
                    return;
                end
                res = D.res;
                app.hist_loaded_res = res;

                if isfield(res, 'meta')
                    m = res.meta;
                    meta_s = sprintf('%s | %s', m.version_str, m.timestamp);
                    if isfield(m, 'note') && ~isempty(m.note)
                        meta_s = [meta_s ' | ' m.note];
                    end
                    app.lbl_hist_meta.Text = meta_s;
                else
                    app.lbl_hist_meta.Text = 'Korábbi formátumú .mat';
                end

                tg_outer = uitabgroup(app.gl_hist_body);
                tab_dash = uitab(tg_outer, 'Title', 'Szimulációs eredmények (3D & Diagramok & Táblázatok)');
                gd = uigridlayout(tab_dash, [1, 1]);
                gd.Padding = [2 2 2 2];

                if isfield(res, 'resF') || (isfield(res, 'mode') && strcmpi(res.mode, 'FullVehicle'))
                    kt_vehicle_dashboard(res.resF, res.resR, res.target_rolls, gd);
                    app.addVehicleInputsTab(tg_outer, res);
                elseif isfield(res, 'mode') && strcmpi(res.mode, 'Axle')
                    kt_axle_dashboard(res, gd);
                    app.addSingleInputsTab(tg_outer, res);
                else
                    kt_quarter_dashboard(res, gd);
                    app.addSingleInputsTab(tg_outer, res);
                end
            catch err
                uilabel(app.gl_hist_body, 'Text', ['Hiba a betöltéskor: ' err.message], 'HorizontalAlignment', 'center');
            end
        end

        function loadHistoryToEditor(app)
            res = app.hist_loaded_res;
            if isempty(res)
                uialert(app.UIFigure, 'Nincs betöltött eredményfájl.', 'Betöltés');
                return;
            end

            if isfield(res, 'resF') || (isfield(res, 'mode') && strcmpi(res.mode, 'FullVehicle'))
                app.dd_sim.Value = 'Full Vehicle — Teljes autó (Front + Rear)';
                app.onSimulationChanged();
                app.fv_F_ui.dd_type.Value = upper(res.resF.model);
                app.fv_R_ui.dd_type.Value = upper(res.resR.model);
                if isfield(res.resF, 'input_files')
                    app.fv_F_ui.dd_pts.Value = app.pickMatch(app.fv_F_ui.dd_pts.Items, res.resF.input_files.points);
                    app.fv_F_ui.dd_rk.Value  = app.pickMatch(app.fv_F_ui.dd_rk.Items,  res.resF.input_files.rocker);
                    app.fv_F_ui.dd_arb.Value = app.pickMatch(app.fv_F_ui.dd_arb.Items, res.resF.input_files.arb);
                end
                if isfield(res.resR, 'input_files')
                    app.fv_R_ui.dd_pts.Value = app.pickMatch(app.fv_R_ui.dd_pts.Items, res.resR.input_files.points);
                    app.fv_R_ui.dd_rk.Value  = app.pickMatch(app.fv_R_ui.dd_rk.Items,  res.resR.input_files.rocker);
                    app.fv_R_ui.dd_arb.Value = app.pickMatch(app.fv_R_ui.dd_arb.Items, res.resR.input_files.arb);
                end
                if isfield(res.resF, 'tables') && isfield(res.resF.tables, 'input_points')
                    Tf = res.resF.tables.input_points;
                    app.fv_F_ui.tbl.Data = [cellstr(Tf.Forras), cellstr(Tf.Name), num2cell(Tf.X), num2cell(Tf.Y), num2cell(Tf.Z)];
                    app.fv_F_dirty = true;
                end
                if isfield(res.resR, 'tables') && isfield(res.resR.tables, 'input_points')
                    Tr = res.resR.tables.input_points;
                    app.fv_R_ui.tbl.Data = [cellstr(Tr.Forras), cellstr(Tr.Name), num2cell(Tr.X), num2cell(Tr.Y), num2cell(Tr.Z)];
                    app.fv_R_dirty = true;
                end
                app.fv_edt_trolls.Value = strtrim(sprintf('%.4g ', res.target_rolls));
                app.updateVehiclePreview3D();
            else
                if strcmpi(res.mode, 'Quarter'), m_str = 'Quarter'; else, m_str = 'Axle'; end
                if strcmpi(res.model, 'DAA'), t_str = 'DAA'; else, t_str = 'Multilink'; end
                if strcmpi(res.axle, 'Front'), a_str = 'Front'; else, a_str = 'Rear'; end
                target_prefix = sprintf('%s — %s %s', m_str, t_str, a_str);
                items = app.dd_sim.Items;
                idx = find(startsWith(items, target_prefix), 1);
                if ~isempty(idx)
                    app.dd_sim.Value = items{idx};
                    app.onSimulationChanged();
                end
                if isfield(res, 'input_files')
                    app.dd_pts.Value = app.pickMatch(app.dd_pts.Items, res.input_files.points);
                    app.dd_rk.Value  = app.pickMatch(app.dd_rk.Items,  res.input_files.rocker);
                    app.dd_arb.Value = app.pickMatch(app.dd_arb.Items, res.input_files.arb);
                end
                if isfield(res, 'tables') && isfield(res.tables, 'input_points') && ~isempty(res.tables.input_points)
                    T = res.tables.input_points;
                    app.tbl_pts.Data = [cellstr(T.Forras), cellstr(T.Name), kt_fmt3(T.X), kt_fmt3(T.Y), kt_fmt3(T.Z)];
                    app.points_dirty = true;
                    app.plotPointsPreview(app.ax_pts, T, 'Visszatöltött pontok');
                end
                if isfield(res, 'tables') && isfield(res.tables, 'settings_table') && ~isempty(res.tables.settings_table)
                    app.tbl_set.Data = table2cell(res.tables.settings_table);
                end
            end

            app.tg_main.SelectedTab = app.tab_in;
            app.setStatus('Korábbi verzió pontjai és beállításai betöltve szerkesztésre!', [0.1 0.45 0.75]);
        end

        function deleteHistorySelected(app)
            if ~isKey(app.hist_file_map, app.dd_hist.Value), return; end
            fp = app.hist_file_map(app.dd_hist.Value);
            [~, fn, ext] = fileparts(fp);
            ans_btn = uiconfirm(app.UIFigure, sprintf('Biztosan törlöd ezt az eredményfájlt?\n%s%s', fn, ext), ...
                'Verzió törlése', 'Options', {'Törlés', 'Mégse'}, 'DefaultOption', 2, 'CancelOption', 2);
            if strcmp(ans_btn, 'Törlés')
                delete(fp);
                app.scanHistoryFiles(false);
            end
        end

        function export3x3Dialog(app, res)
            if isempty(res)
                uialert(app.UIFigure, 'Nincs exportálható eredmény.', 'Export');
                return;
            end
            p = kt_paths();
            default_fn = fullfile(p.output, sprintf('%s_%s_3x3.xlsx', res.name, res.mode));
            [fn, fpath] = uiputfile('*.xlsx', '3x3 mátrix exportálása Excelbe', default_fn);
            if isequal(fn, 0), return; end
            out_file = fullfile(fpath, fn);
            try
                if isfield(res, 'resF') || (isfield(res, 'mode') && strcmpi(res.mode, 'FullVehicle'))
                    writecell(res.resF.tables.matrix_3x3_L, out_file, 'Sheet', 'Front_Left');
                    writecell(res.resF.tables.matrix_3x3_R, out_file, 'Sheet', 'Front_Right');
                    writecell(res.resR.tables.matrix_3x3_L, out_file, 'Sheet', 'Rear_Left');
                    writecell(res.resR.tables.matrix_3x3_R, out_file, 'Sheet', 'Rear_Right');
                else
                    writecell(res.tables.matrix_3x3_L, out_file, 'Sheet', 'Left');
                    if isfield(res.tables, 'matrix_3x3_R') && ~isempty(res.tables.matrix_3x3_R)
                        writecell(res.tables.matrix_3x3_R, out_file, 'Sheet', 'Right');
                    end
                end
                app.setStatus(['3x3 mátrix exportálva: ' out_file], [0.1 0.5 0.2]);
            catch err
                uialert(app.UIFigure, err.message, 'Excel export hiba');
            end
        end

        %% ==================== SIMULATION EXECUTION ====================
        function runSimulation(app)
            app.btn_run.Enable = 'off';
            app.setStatus('Szimuláció futása folyamatban...', [0.75 0.45 0.0]);
            drawnow;

            warn_prev = warning('off', 'all');
            cleanup = onCleanup(@() warning(warn_prev));

            try
                [res, ctx] = app.computeFromUI();
                [saved_file, res] = kt_save_results(res, app.edt_note.Value);

                app.current_res = res;
                app.current_ctx = ctx;
                app.current_api = [];
                app.renderCurrent(false);

                app.btn_res_export.Enable = 'on';
                [~, sf_n, sf_e] = fileparts(saved_file);
                app.lbl_res_info.Text = sprintf('Aktuális eredmény: %s%s (%s | %s)', sf_n, sf_e, res.meta.version_str, res.meta.timestamp);
                app.tg_main.SelectedTab = app.tab_res;
                app.scanHistoryFiles(false);
                app.setStatus(sprintf('Kész! Mentve (%s): %s%s', res.meta.version_str, sf_n, sf_e), [0.1 0.5 0.2]);
            catch err
                app.setStatus(['Szimulációs hiba: ' err.message], [0.8 0.1 0.1]);
                uialert(app.UIFigure, err.message, 'Szimulációs hiba');
            end

            app.btn_run.Enable = 'on';
        end

        function [res, ctx] = computeFromUI(app)
            %COMPUTEFROMUI A jelenlegi GUI-allapotbol szamol (mentes nelkul).
            spec = app.getPresetSpec(app.dd_sim.Value);
            ctx = struct('label', app.dd_sim.Value, 'is_vehicle', spec.is_vehicle);

            if spec.is_vehicle
                f_sel = struct('type', app.fv_F_ui.dd_type.Value, 'points', app.fv_F_ui.dd_pts.Value, ...
                    'arb', app.fv_F_ui.dd_arb.Value, 'rocker', app.fv_F_ui.dd_rk.Value);
                r_sel = struct('type', app.fv_R_ui.dd_type.Value, 'points', app.fv_R_ui.dd_pts.Value, ...
                    'arb', app.fv_R_ui.dd_arb.Value, 'rocker', app.fv_R_ui.dd_rk.Value);

                f_s = app.tableToStruct(app.fv_tbl_fset.Data, spec.front_set);
                f_s.SuspensionType = f_sel.type;
                r_s = app.tableToStruct(app.fv_tbl_rset.Data, spec.rear_set);
                r_s.SuspensionType = r_sel.type;
                tr_vals = app.getTargetRolls(spec);

                if app.fv_F_dirty, ovF = app.tableDataToPointsTable(app.fv_F_ui.tbl.Data); else, ovF = []; end
                if app.fv_R_dirty, ovR = app.tableDataToPointsTable(app.fv_R_ui.tbl.Data); else, ovR = []; end

                resF = app.computeAxle(f_sel, f_s, 'Front', ovF);
                resR = app.computeAxle(r_sel, r_s, 'Rear',  ovR);

                res = struct('model', 'FULL_VEHICLE', 'mode', 'FullVehicle', 'name', 'Full_Vehicle', ...
                    'axle', 'Both', 'resF', resF, 'resR', resR, 'target_rolls', tr_vals(:)');
                ctx.f_s = f_s; ctx.r_s = r_s; ctx.target_rolls = tr_vals(:)';
            else
                files_sel = struct('points', app.dd_pts.Value, 'arb', app.dd_arb.Value, 'rocker', app.dd_rk.Value);
                cur_set = app.getSingleSettingsStruct(spec.default_settings);
                if app.points_dirty, ov_pts = app.tableDataToPointsTable(app.tbl_pts.Data); else, ov_pts = []; end

                cfg = kt_load_split_config(spec.case_name, spec.mode, spec.model_type, spec.axle_pos, files_sel, cur_set, ov_pts);
                if strcmpi(spec.mode, 'Quarter')
                    switch cfg.type
                        case 'DAA',       res = kt_daa_quarter(cfg);
                        case 'MULTILINK', res = kt_ml_quarter(cfg);
                    end
                else
                    switch cfg.type
                        case 'DAA',       res = kt_daa_axle(cfg);
                        case 'MULTILINK', res = kt_ml_axle(cfg);
                    end
                end

                res.input_files = cfg.input_files;
                res.tables = kt_build_result_tables(res);
                res.tables.input_points = cfg.all_points_table;
                res.tables.settings_table = app.settingsTable(cur_set, spec.model_type, spec.mode);
                ctx.settings = cur_set;
                ctx.model_type = spec.model_type;
                ctx.mode = spec.mode;
            end
        end

        function resA = computeAxle(~, sel, s, axle_pos, ov)
            cfgA = kt_load_split_config([sel.type '_' axle_pos], 'Axle', sel.type, axle_pos, sel, s, ov);
            if strcmpi(cfgA.type, 'DAA'), resA = kt_daa_axle(cfgA); else, resA = kt_ml_axle(cfgA); end
            resA.input_files = cfgA.input_files;
            resA.tables = kt_build_result_tables(resA);
            resA.tables.input_points = cfgA.all_points_table;
        end

        function T = settingsTable(~, s, model_type, mode)
            [~, set_rows] = kt_settings_metadata(s, model_type, mode);
            T = cell2table(set_rows, 'VariableNames', {'Parameter', 'Value', 'Unit', 'Description'});
        end

        function tr = getTargetRolls(app, spec)
            tr = kt_parse_value(app.fv_edt_trolls.Value);
            if isempty(tr) || ~isnumeric(tr) || any(~isfinite(tr)), tr = spec.target_rolls; end
            tr = tr(:)';
        end

        function renderCurrent(app, keep_state)
            %RENDERCURRENT Az aktualis eredmeny dashboardjanak (ujra)epitese.
            res = app.current_res;
            if isempty(res), return; end
            opts = struct();
            if keep_state && ~isempty(app.current_api)
                try, opts = app.current_api.get_state(); catch, end
            end
            delete(app.gl_res_body.Children);
            if isfield(res, 'resF') || (isfield(res, 'mode') && strcmpi(res.mode, 'FullVehicle'))
                [~, api] = kt_vehicle_dashboard(res.resF, res.resR, res.target_rolls, app.gl_res_body, opts);
            elseif strcmpi(res.mode, 'Quarter')
                [~, api] = kt_quarter_dashboard(res, app.gl_res_body, opts);
            else
                [~, api] = kt_axle_dashboard(res, app.gl_res_body, opts);
            end
            app.current_api = api;
        end

        function onSettingsEdited(app)
            app.liveUpdate(false);
        end

        function liveUpdate(app, points_changed)
            %LIVEUPDATE Settings / pont valtozas alkalmazasa a mar lefuttatott eredmenyre.
            %   Megjelenitesi es utoszamitasi beallitasok: azonnal, ujraszamolas nelkul.
            %   Kinematikai beallitasok / pontok: automatikus ujraszamolas (mentes nelkul).
            if isempty(app.chk_live) || ~app.chk_live.Value || isempty(app.current_res) || isempty(app.current_ctx)
                return;
            end
            if ~strcmp(app.current_ctx.label, app.dd_sim.Value)
                return;
            end
            if app.live_busy
                app.live_pending = true;
                return;
            end
            app.live_busy = true;
            busy_cleanup = onCleanup(@() app.clearLiveBusy()); %#ok<NASGU>
            warn_prev = warning('off', 'all');
            warn_cleanup = onCleanup(@() warning(warn_prev)); %#ok<NASGU>

            first = true;
            while first || app.live_pending
                if ~first, points_changed = true; end
                first = false;
                app.live_pending = false;
                try
                    app.liveUpdateOnce(points_changed);
                catch err
                    app.setStatus(['Élő frissítés hiba: ' err.message], [0.8 0.1 0.1]);
                end
            end
        end

        function clearLiveBusy(app)
            if isvalid(app), app.live_busy = false; end
        end

        function liveUpdateOnce(app, points_changed)
            spec = app.getPresetSpec(app.dd_sim.Value);
            ctx = app.current_ctx;
            res = app.current_res;
            level = 'full';

            if ~points_changed
                if ctx.is_vehicle
                    f_s = app.tableToStruct(app.fv_tbl_fset.Data, spec.front_set); f_s.SuspensionType = app.fv_F_ui.dd_type.Value;
                    r_s = app.tableToStruct(app.fv_tbl_rset.Data, spec.rear_set);  r_s.SuspensionType = app.fv_R_ui.dd_type.Value;
                    tr  = app.getTargetRolls(spec);
                    [resF, lvF] = kt_apply_live_settings(res.resF, f_s, ctx.f_s);
                    [resR, lvR] = kt_apply_live_settings(res.resR, r_s, ctx.r_s);
                    lv = {lvF, lvR};
                    if ~isequal(tr, ctx.target_rolls), lv{end+1} = 'visual'; end
                    level = app.maxLevel(lv);
                    if ~strcmp(level, 'full')
                        res.resF = resF; res.resR = resR; res.target_rolls = tr;
                        ctx.f_s = f_s; ctx.r_s = r_s; ctx.target_rolls = tr;
                    end
                else
                    new_set = app.getSingleSettingsStruct(spec.default_settings);
                    [res2, level] = kt_apply_live_settings(res, new_set, ctx.settings);
                    if ~strcmp(level, 'full')
                        res = res2;
                        res.tables.settings_table = app.settingsTable(new_set, ctx.model_type, ctx.mode);
                        ctx.settings = new_set;
                    end
                end
            end

            switch level
                case 'none'
                    return;
                case {'visual', 'post'}
                    app.current_res = res;
                    app.current_ctx = ctx;
                    app.renderCurrent(true);
                    app.markUnsaved();
                    app.setStatus('Beállítás alkalmazva az aktuális eredményen (újraszámolás nélkül).', [0.1 0.45 0.75]);
                case 'full'
                    app.setStatus('Kinematikai változás — automatikus újraszámolás folyamatban...', [0.75 0.45 0.0]);
                    drawnow;
                    [res, ctx] = app.computeFromUI();
                    app.current_res = res;
                    app.current_ctx = ctx;
                    app.renderCurrent(true);
                    app.markUnsaved();
                    app.setStatus('Eredmény újraszámolva (nem mentett — a ▶ Futtatás új verzióként menti).', [0.1 0.45 0.75]);
            end
        end

        function lvl = maxLevel(~, lv)
            order = {'none', 'visual', 'post', 'full'};
            r = cellfun(@(x) find(strcmp(order, x)), lv);
            lvl = order{max(r)};
        end

        function markUnsaved(app)
            t = app.lbl_res_info.Text;
            if ~contains(t, '(módosítva, nem mentett)')
                app.lbl_res_info.Text = [t '  (módosítva, nem mentett)'];
            end
        end

        function setDarkMode(app, is_dark)
            app.is_dark = logical(is_dark);
            kt_apply_theme(app.UIFigure, app.is_dark);
            app.setStatus(app.status_msg, app.status_col);
        end

        %% ==================== SHARED HELPERS ====================
        function setStatus(app, msg, col)
            app.status_msg = char(msg);
            app.status_col = col;
            if app.is_dark
                col = 0.45 * col + 0.55;     % sotet hatteren olvashato, vilagosabb arnyalat
            end
            app.lbl_status.Text = msg;
            app.lbl_status.FontColor = col;
        end

        function val = pickMatch(~, items, target)
            idx = find(strcmpi(items, target), 1);
            if ~isempty(idx), val = items{idx}; else, val = items{1}; end
        end

        function s = tableToStruct(~, d, base)
            s = base;
            for r = 1:size(d, 1)
                s.(char(d{r, 1})) = d{r, 2};
            end
        end

        function T_out = tableDataToPointsTable(~, d)
            if isempty(d)
                T_out = [];
                return;
            end
            n = size(d, 1);
            xv = nan(n, 1); yv = nan(n, 1); zv = nan(n, 1);
            for r = 1:n
                xv(r) = kt_parse_num(d{r, 3});
                yv(r) = kt_parse_num(d{r, 4});
                zv(r) = kt_parse_num(d{r, 5});
            end
            T_out = table(string(d(:,1)), string(d(:,2)), xv, yv, zv, ...
                'VariableNames', {'Forras', 'Name', 'X', 'Y', 'Z'});
        end

        function plotPointsPreview(~, ax, T, ttl)
            % Pontok + az oket osszekoto rudak (lengokarok, linkek, kerektarto, rocker, ARB)
            kt_plot_points_preview(ax, T, ttl);
        end

        function addSingleInputsTab(~, tg, res)
            tab = uitab(tg, 'Title', 'Használt input pontok & Settings');
            g = uigridlayout(tab, [1, 2]);
            g.ColumnWidth = {'1.2x', '1x'}; g.Padding = [8 8 8 8]; g.ColumnSpacing = 10;

            p1 = uipanel(g, 'Title', 'Bemeneti pontok koordinátái', 'FontWeight', 'bold');
            p1.Layout.Row = 1; p1.Layout.Column = 1;
            g1 = uigridlayout(p1, [1, 1]); g1.Padding = [6 6 6 6];
            if isfield(res, 'tables') && isfield(res.tables, 'input_points') && ~isempty(res.tables.input_points)
                T = res.tables.input_points;
                uitable(g1, 'Data', [cellstr(T.Forras), cellstr(T.Name), kt_fmt3(T.X), kt_fmt3(T.Y), kt_fmt3(T.Z)], ...
                    'ColumnName', {'Forrás', 'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, 'RowName', {});
            elseif isfield(res, 'L') && isfield(res.L, 'positions')
                P0 = res.L.positions(:, :, res.zero_wheel, res.zero_steer, 1);
                uitable(g1, 'Data', [res.point_names(:), kt_fmt3(num2cell(P0))], ...
                    'ColumnName', {'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, 'RowName', {});
            end

            p2 = uipanel(g, 'Title', 'Használt beállítások (Settings)', 'FontWeight', 'bold');
            p2.Layout.Row = 1; p2.Layout.Column = 2;
            g2 = uigridlayout(p2, [1, 1]); g2.Padding = [6 6 6 6];
            if isfield(res, 'tables') && isfield(res.tables, 'settings_table') && ~isempty(res.tables.settings_table)
                Ts = res.tables.settings_table;
                uitable(g2, 'Data', kt_fmt3(table2cell(Ts)), 'ColumnName', Ts.Properties.VariableNames, 'RowName', {});
            elseif isfield(res, 'settings')
                [~, srows] = kt_settings_metadata(res.settings, res.model, res.mode);
                uitable(g2, 'Data', srows, 'ColumnName', {'Paraméter', 'Érték', 'Mértékegység', 'Leírás'}, 'RowName', {});
            end
        end

        function addVehicleInputsTab(~, tg, res)
            tab = uitab(tg, 'Title', 'Használt input pontok (Front & Rear)');
            g = uigridlayout(tab, [1, 2]);
            g.ColumnWidth = {'1x', '1x'}; g.Padding = [8 8 8 8]; g.ColumnSpacing = 10;

            for side_i = 1:2
                if side_i == 1
                    r_sub = res.resF; ttl = 'Első tengely (Front) pontok';
                else
                    r_sub = res.resR; ttl = 'Hátsó tengely (Rear) pontok';
                end
                pnl = uipanel(g, 'Title', ttl, 'FontWeight', 'bold');
                pnl.Layout.Row = 1; pnl.Layout.Column = side_i;
                gp = uigridlayout(pnl, [1, 1]); gp.Padding = [6 6 6 6];
                if isfield(r_sub, 'tables') && isfield(r_sub.tables, 'input_points')
                    T = r_sub.tables.input_points;
                    uitable(gp, 'Data', [cellstr(T.Forras), cellstr(T.Name), kt_fmt3(T.X), kt_fmt3(T.Y), kt_fmt3(T.Z)], ...
                        'ColumnName', {'Forrás', 'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, 'RowName', {});
                end
            end
        end
    end
end
