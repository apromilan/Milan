classdef Optimalization_App < matlab.apps.AppBase
%OPTIMALIZATION_APP Mindent egyesito MATLAB App a 4 futomutipus optimalizaciojahoz.
%   Inditas: Optimalization_App
%   Funkciok:
%     - DAA Front, DAA Rear, Multilink Front, Multilink Rear valasztasa egy helyen
%     - Rudazat -> Rocker -> ARB fazisok fuggesegi logikaval
%     - Kezdeti pontok es celgorbek Excel betoltese, szerkesztese, verziozott mentese
%     - Beallitasok (utkozes, sulyok, jarmuparameterek, hatarok)
%     - 3D forgathato nezet (rudazat + rocker + ARB) + csuszkak + 4 plot egy oldalon
%     - Dark mode + Verziokezelt Output Excel & .mat visszatoltes

    properties (Access = public)
        UIFigure matlab.ui.Figure
    end

    properties (Access = private)
        dd_case      matlab.ui.control.DropDown
        edt_note     matlab.ui.control.EditField
        btn_run      matlab.ui.control.Button
        btn_stop     matlab.ui.control.Button
        lbl_status   matlab.ui.control.Label
        sw_dark      matlab.ui.control.Switch
        is_dark      logical = false

        tg_main      matlab.ui.container.TabGroup
        tab_hist     matlab.ui.container.Tab
        dd_hist      matlab.ui.control.DropDown
        lbl_hist     matlab.ui.control.Label
        gl_hist_body matlab.ui.container.GridLayout
        hist_map

        cur_api      = []
    end

    methods (Access = public)
        function app = Optimalization_App()
            addpath(fullfile(fileparts(mfilename('fullpath')), 'lib'));
            app.buildUI();
            app.onCaseChanged();
            app.scanHistory();
            if nargout == 0
                clear app;
            end
        end
    end

    methods (Access = private)
        function buildUI(app)
            app.UIFigure = uifigure('Name', 'Optimalization — Egységes Futómű Optimalizáló App', ...
                'WindowState', 'maximized');

            gl_root = uigridlayout(app.UIFigure, [2, 1]);
            gl_root.RowHeight = {52, '1x'};
            gl_root.Padding = [6 6 6 6]; gl_root.RowSpacing = 6;

            % Felso sav
            pnl_top = uipanel(gl_root); pnl_top.Layout.Row = 1;
            gl_top = uigridlayout(pnl_top, [1, 10]);
            gl_top.ColumnWidth = {115, 240, 80, 155, 175, 175, '1x', 145, 70, 90};
            gl_top.Padding = [8 6 8 6]; gl_top.ColumnSpacing = 8;

            uilabel(gl_top, 'Text', 'Futómű típus:', 'FontSize', 13, 'FontWeight', 'bold');
            app.dd_case = uidropdown(gl_top, ...
                'Items', {'DAA Front (Double A-Arm Első)', ...
                          'DAA Rear (Double A-Arm Hátsó)', ...
                          'Multilink Front (Multilink Első)', ...
                          'Multilink Rear (Multilink Hátsó)'}, ...
                'Value', 'DAA Front (Double A-Arm Első)', ...
                'FontSize', 12, 'FontWeight', 'bold', ...
                'ValueChangedFcn', @(~, ~) app.onCaseChanged());

            uilabel(gl_top, 'Text', 'Megjegyzés:', 'FontSize', 12, 'HorizontalAlignment', 'right');
            app.edt_note = uieditfield(gl_top, 'text', 'Placeholder', 'pl. Verseny setup v1...', 'FontSize', 12);

            app.btn_run = uibutton(gl_top, 'push', 'Text', '▶ Optimalizálás indítása', ...
                'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.runCurrent());
            app.btn_stop = uibutton(gl_top, 'push', 'Text', '■ Stop (eddigi eredmény)', ...
                'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.78 0.20 0.20], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) setappdata(0, 'OPT_STOP_FLAG', true));

            app.lbl_status = uilabel(gl_top, 'Text', 'Kész.', 'FontSize', 12, 'FontWeight', 'bold');

            uibutton(gl_top, 'push', 'Text', '? ARB & ANSYS Súgó', ...
                'FontSize', 11, 'FontWeight', 'bold', 'BackgroundColor', [0.18 0.44 0.72], 'FontColor', 'w', ...
                'Tooltip', 'ARB MR definíció, 3D droplink szög és ANSYS tervezési menet', ...
                'ButtonPushedFcn', @(~, ~) opt_arb_help_dialog(strcmp(app.sw_dark.Value, 'Be')));

            uilabel(gl_top, 'Text', 'Dark mode', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
            app.sw_dark = uiswitch(gl_top, 'slider', 'Items', {'Ki', 'Be'}, 'Value', 'Ki', ...
                'ValueChangedFcn', @(src, ~) app.setDarkMode(strcmp(src.Value, 'Be')));

            app.tg_main = uitabgroup(gl_root);
            app.tg_main.Layout.Row = 2;
        end

        function onCaseChanged(app)
            [cname, mtype, apos] = app.parseCase();
            delete(app.tg_main.Children);
            app.cur_api = opt_workspace_panel(app.tg_main, cname, mtype, apos, @(m, c) app.setStatus(m, c));

            % 5. ful: Mentett eredmenyek & verziokezelo
            app.tab_hist = uitab(app.tg_main, 'Title', '5. Mentett Eredmények & Verziók');
            glh = uigridlayout(app.tab_hist, [2, 1]);
            glh.RowHeight = {50, '1x'}; glh.Padding = [8 8 8 8]; glh.RowSpacing = 6;

            bar = uigridlayout(glh, [1, 5]);
            bar.ColumnWidth = {140, '1x', 130, 110, 120}; bar.Padding = [0 4 0 4];
            uilabel(bar, 'Text', 'Mentett verziók:', 'FontWeight', 'bold', 'FontSize', 12);
            app.dd_hist = uidropdown(bar, 'Items', {'-'}, 'FontSize', 11);
            uibutton(bar, 'push', 'Text', 'Betöltés', 'FontSize', 11, 'FontWeight', 'bold', ...
                'ButtonPushedFcn', @(~, ~) app.loadHistoryItem());
            uibutton(bar, 'push', 'Text', 'Frissítés', 'FontSize', 11, ...
                'ButtonPushedFcn', @(~, ~) app.scanHistory());
            uibutton(bar, 'push', 'Text', 'Törlés', 'FontSize', 11, 'BackgroundColor', [0.75 0.2 0.2], 'FontColor', 'w', ...
                'ButtonPushedFcn', @(~, ~) app.deleteHistoryItem());

            app.gl_hist_body = uigridlayout(glh, [1, 1]);
            app.gl_hist_body.Padding = [2 2 2 2];
            app.lbl_hist = uilabel(app.gl_hist_body, 'Text', 'Válassz egy mentett verziót és kattints a Betöltés gombra.', ...
                'HorizontalAlignment', 'center', 'FontSize', 13);

            app.scanHistory();
            if app.is_dark
                opt_apply_theme(app.UIFigure, true);
            end
        end

        function [cname, mtype, apos] = parseCase(app)
            v = app.dd_case.Value;
            if startsWith(v, 'DAA Front')
                cname = 'DAA_Front'; mtype = 'DAA'; apos = 'Front';
            elseif startsWith(v, 'DAA Rear')
                cname = 'DAA_Rear'; mtype = 'DAA'; apos = 'Rear';
            elseif startsWith(v, 'Multilink Front')
                cname = 'Multilink_Front'; mtype = 'Multilink'; apos = 'Front';
            else
                cname = 'Multilink_Rear'; mtype = 'Multilink'; apos = 'Rear';
            end
        end

        function runCurrent(app)
            if ~isempty(app.cur_api)
                app.cur_api.run_optimization(app.edt_note.Value);
                app.scanHistory();
                if app.is_dark
                    opt_apply_theme(app.UIFigure, true);
                end
            end
        end

        function scanHistory(app)
            if isempty(app.dd_hist) || ~isvalid(app.dd_hist), return; end
            p = opt_paths();
            d = dir(fullfile(p.output, '*.mat'));
            app.hist_map = containers.Map();
            if isempty(d)
                app.dd_hist.Items = {'Nincs mentett eredmény'};
                app.dd_hist.Value = 'Nincs mentett eredmény';
                return;
            end
            [~, ord] = sort([d.datenum], 'descend');
            d = d(ord);
            items = cell(1, numel(d));
            for k = 1:numel(d)
                items{k} = d(k).name;
                app.hist_map(d(k).name) = fullfile(p.output, d(k).name);
            end
            app.dd_hist.Items = items;
            app.dd_hist.Value = items{1};
        end

        function loadHistoryItem(app)
            nm = app.dd_hist.Value;
            if isempty(app.hist_map) || ~isKey(app.hist_map, nm), return; end
            d = load(app.hist_map(nm));
            opt_results_panel(app.gl_hist_body, d.out, d.tgt_snap, d.set_snap, d.out_excel);
            if app.is_dark
                opt_apply_theme(app.UIFigure, true);
            end
        end

        function deleteHistoryItem(app)
            nm = app.dd_hist.Value;
            if isempty(app.hist_map) || ~isKey(app.hist_map, nm), return; end
            fp = app.hist_map(nm);
            if exist(fp, 'file'), delete(fp); end
            xlsx_fp = strrep(fp, '.mat', '.xlsx');
            if exist(xlsx_fp, 'file'), delete(xlsx_fp); end
            app.scanHistory();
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
