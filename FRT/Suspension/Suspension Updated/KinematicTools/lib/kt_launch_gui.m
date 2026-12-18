function out = kt_launch_gui(case_name, mode, model_type, axle_pos, default_files, default_settings, run_headless)
%KT_LAUNCH_GUI Teljes oldalas indito & eredmenymegjelenito GUI minden Quarter es Axle scripthez.
%   1. ful: Rudpontok, ARB pontok es Rocker pontok Excel valasztasa legordulo menukkel
%           + az osszes behivott pont elo megjelenitese tablazatban es 3D-ben.
%   2. ful: Szimulacios beallitasok (Settings) szerkesztese.
%   Futtatas gomb: csendes szamolas + verziozott .mat mentes + diagramok kirajzolasa.

    if nargin < 7, run_headless = false; end
    kt_migrate_legacy();
    p = kt_paths();

    if run_headless
        out = execute_and_save(case_name, mode, model_type, axle_pos, default_files, default_settings, '', []);
        return;
    end

    fig = uifigure('Name', sprintf('KinematicTools — %s (%s | %s)', case_name, model_type, mode), ...
        'WindowState', 'maximized');
    out = fig;

    gl_root = uigridlayout(fig, [2, 1]);
    gl_root.RowHeight = {48, '1x'};
    gl_root.Padding = [6 6 6 6]; gl_root.RowSpacing = 6;

    % --- FELSO VEZERLOSAV ---
    pnl_top = uipanel(gl_root);
    pnl_top.Layout.Row = 1; pnl_top.Layout.Column = 1;
    gl_top = uigridlayout(pnl_top, [1, 7]);
    gl_top.ColumnWidth = {260, 125, 220, 230, '1x', 75, 95};
    gl_top.Padding = [8 6 8 6]; gl_top.ColumnSpacing = 8;

    uilabel(gl_top, 'Text', sprintf('%s  [%s — %s]', case_name, model_type, mode), ...
        'FontSize', 14, 'FontWeight', 'bold');
    uilabel(gl_top, 'Text', 'Verzió megjegyzés:', 'FontSize', 12, 'HorizontalAlignment', 'right');
    edt_note = uieditfield(gl_top, 'text', 'Placeholder', 'pl. Alap geometria...', 'FontSize', 12);
    btn_run = uibutton(gl_top, 'push', 'Text', '▶ Szimuláció futtatása', ...
        'FontSize', 13, 'FontWeight', 'bold', 'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w');
    lbl_status = uilabel(gl_top, 'Text', 'Kész. Válaszd ki az Excel fájlokat és a beállításokat.', ...
        'FontSize', 12, 'FontWeight', 'bold');
    uilabel(gl_top, 'Text', 'Dark mode', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    uiswitch(gl_top, 'slider', 'Items', {'Ki', 'Be'}, 'Value', 'Ki', ...
        'ValueChangedFcn', @(src, ~) kt_apply_theme(fig, strcmp(src.Value, 'Be')));

    % --- FO TABGROUP ---
    tg = uitabgroup(gl_root);
    tg.Layout.Row = 2; tg.Layout.Column = 1;

    % ==================== 1. FUL: INPUT FAJLOK & OSSZES PONT ====================
    tab_in = uitab(tg, 'Title', '1. Input fájlok & Pontok');
    gl_in = uigridlayout(tab_in, [2, 1]);
    gl_in.RowHeight = {95, '1x'};
    gl_in.Padding = [8 8 8 8]; gl_in.RowSpacing = 8;

    pnl_sel = uipanel(gl_in, 'Title', 'Bemeneti Excel fájlok kiválasztása (Inputs/Points, Inputs/ARB, Inputs/Rocker)', ...
        'FontWeight', 'bold', 'FontSize', 12);
    pnl_sel.Layout.Row = 1; pnl_sel.Layout.Column = 1;
    gl_sel = uigridlayout(pnl_sel, [2, 4]);
    gl_sel.RowHeight = {22, 32};
    gl_sel.ColumnWidth = {'1x', '1x', '1x', 220};
    gl_sel.Padding = [8 4 8 6]; gl_sel.RowSpacing = 2; gl_sel.ColumnSpacing = 10;

    uilabel(gl_sel, 'Text', 'Rúdpontok Excel (Inputs/Points):', 'FontWeight', 'bold');
    uilabel(gl_sel, 'Text', 'ARB pontok Excel (Inputs/ARB):', 'FontWeight', 'bold');
    uilabel(gl_sel, 'Text', 'Rocker pontok Excel (Inputs/Rocker):', 'FontWeight', 'bold');
    uilabel(gl_sel, 'Text', '');

    dd_pts = uidropdown(gl_sel, 'Items', {'-'}, 'FontSize', 12);
    dd_arb = uidropdown(gl_sel, 'Items', {'Nincs (ARB kikapcsolva)'}, 'FontSize', 12);
    dd_rk  = uidropdown(gl_sel, 'Items', {'-'}, 'FontSize', 12);
    btn_ref_files = uibutton(gl_sel, 'push', 'Text', '↻ Fájlok & Pontok frissítése', ...
        'FontSize', 12, 'FontWeight', 'bold');

    gl_pts_view = uigridlayout(gl_in, [1, 2]);
    gl_pts_view.Layout.Row = 2; gl_pts_view.Layout.Column = 1;
    gl_pts_view.ColumnWidth = {'1.35x', '1x'};
    gl_pts_view.Padding = [0 0 0 0]; gl_pts_view.ColumnSpacing = 8;

    pnl_tbl_pts = uipanel(gl_pts_view, 'Title', 'Összes behívott pont (Points + Rocker + ARB) — X/Y/Z helyben is szerkeszthető', ...
        'FontWeight', 'bold', 'FontSize', 12);
    pnl_tbl_pts.Layout.Row = 1; pnl_tbl_pts.Layout.Column = 1;
    gt_p = uigridlayout(pnl_tbl_pts, [1, 1]); gt_p.Padding = [6 6 6 6];
    tbl_pts = uitable(gt_p, 'ColumnName', {'Forrás', 'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, ...
        'ColumnWidth', {80, '1x', 95, 95, 95}, ...
        'ColumnEditable', [false false true true true], ...
        'RowName', {}, 'FontSize', 12);

    pnl_3d_pts = uipanel(gl_pts_view, 'Title', 'Behívott pontok 3D előnézete', 'FontWeight', 'bold', 'FontSize', 12);
    pnl_3d_pts.Layout.Row = 1; pnl_3d_pts.Layout.Column = 2;
    ga_p = uigridlayout(pnl_3d_pts, [1, 1]); ga_p.Padding = [6 6 6 6];
    ax_pts = uiaxes(ga_p);

    % ==================== 2. FUL: SETTINGS ====================
    tab_set = uitab(tg, 'Title', '2. Beállítások (Settings)');
    gl_set = uigridlayout(tab_set, [2, 1]);
    gl_set.RowHeight = {38, '1x'};
    gl_set.Padding = [8 8 8 8]; gl_set.RowSpacing = 6;

    gl_sbar = uigridlayout(gl_set, [1, 2]);
    gl_sbar.Layout.Row = 1; gl_sbar.Layout.Column = 1;
    gl_sbar.ColumnWidth = {'1x', 240}; gl_sbar.Padding = [0 0 0 0];
    uilabel(gl_sbar, 'Text', 'Az "Érték" oszlop cellái közvetlenül szerkeszthetők (tartományok: pl. -30:2:30, vektorok: pl. 16 16 16 16 12 14).', ...
        'FontSize', 12);
    btn_reset_set = uibutton(gl_sbar, 'push', 'Text', 'Alapértelmezett Settings visszaállítása', 'FontSize', 12);

    [~, init_rows] = kt_settings_metadata(default_settings, model_type, mode);
    tbl_set = uitable(gl_set, 'Data', init_rows, ...
        'ColumnName', {'Paraméter', 'Érték', 'Mértékegység', 'Leírás'}, ...
        'ColumnWidth', {170, 180, 95, '1x'}, ...
        'ColumnEditable', [false, true, false, false], ...
        'RowName', {}, 'FontSize', 12);
    tbl_set.Layout.Row = 2; tbl_set.Layout.Column = 1;

    % --- EREDMENYEK TAB (FUTTATAS UTAN TOLTODIK FEL) ---
    tab_res = uitab(tg, 'Title', '3. Eredmények (Futtatás után)');
    gl_res_host = uigridlayout(tab_res, [1, 1]); gl_res_host.Padding = [2 2 2 2];
    uilabel(gl_res_host, 'Text', 'Kattints a "▶ Szimuláció futtatása" gombra a számítás indításához és az eredmények megjelenítéséhez.', ...
        'HorizontalAlignment', 'center', 'FontSize', 14, 'FontColor', [0.4 0.4 0.45]);

    points_dirty = false;
    last_res = []; last_set = []; last_api = [];
    tbl_set.CellEditCallback = @(~, ~) live_apply(false);

    % --- CALLBACK-EK (DropDownOpeningFcn biztosítja az új fájlok azonnali listázását!) ---
    dd_pts.DropDownOpeningFcn = @(~, ~) sync_dropdown_items_only();
    dd_arb.DropDownOpeningFcn = @(~, ~) sync_dropdown_items_only();
    dd_rk.DropDownOpeningFcn  = @(~, ~) sync_dropdown_items_only();

    dd_pts.ValueChangedFcn = @(~, ~) reload_points_preview(false);
    dd_arb.ValueChangedFcn = @(~, ~) reload_points_preview(true);
    dd_rk.ValueChangedFcn  = @(~, ~) reload_points_preview(false);
    btn_ref_files.ButtonPushedFcn = @(~, ~) populate_dropdowns(false);
    btn_reset_set.ButtonPushedFcn = @(~, ~) reset_settings_table();
    tbl_pts.CellEditCallback      = @(~, ~) on_points_edited();
    btn_run.ButtonPushedFcn       = @(~, ~) run_clicked();

    populate_dropdowns(true);

    function [pts_list, arb_list, rk_list] = scan_input_folders()
        kt_migrate_legacy();
        pts_list = kt_list_input_files(p.points_dir);
        arb_list = [{'Nincs (ARB kikapcsolva)'}, kt_list_input_files(p.arb_dir)];
        rk_list  = kt_list_input_files(p.rocker_dir);
        if isempty(pts_list), pts_list = {'(Nincs fájl az Inputs/Points mappában)'}; end
        if isempty(rk_list),  rk_list  = {'(Nincs fájl az Inputs/Rocker mappában)'}; end
    end

    function sync_dropdown_items_only()
        [pts_list, arb_list, rk_list] = scan_input_folders();
        cur_p = dd_pts.Value; cur_a = dd_arb.Value; cur_r = dd_rk.Value;
        dd_pts.Items = pts_list;
        dd_arb.Items = arb_list;
        dd_rk.Items  = rk_list;
        if any(strcmp(pts_list, cur_p)), dd_pts.Value = cur_p; end
        if any(strcmp(arb_list, cur_a)), dd_arb.Value = cur_a; end
        if any(strcmp(rk_list,  cur_r)), dd_rk.Value  = cur_r; end
    end

    function populate_dropdowns(use_defaults)
        [pts_list, arb_list, rk_list] = scan_input_folders();

        cur_p = dd_pts.Value; cur_a = dd_arb.Value; cur_r = dd_rk.Value;
        dd_pts.Items = pts_list;
        dd_arb.Items = arb_list;
        dd_rk.Items  = rk_list;

        if use_defaults
            dd_pts.Value = pick_match(pts_list, default_files.points);
            if strcmpi(strtrim(char(default_settings.ARBType)), 'none')
                dd_arb.Value = 'Nincs (ARB kikapcsolva)';
            else
                dd_arb.Value = pick_match(arb_list, default_files.arb);
            end
            dd_rk.Value  = pick_match(rk_list, default_files.rocker);
        else
            if any(strcmp(pts_list, cur_p)), dd_pts.Value = cur_p; end
            if any(strcmp(arb_list, cur_a)), dd_arb.Value = cur_a; end
            if any(strcmp(rk_list,  cur_r)), dd_rk.Value  = cur_r; end
        end
        points_dirty = false;
        reload_points_preview(false);
    end

    function reload_points_preview(arb_changed)
        if nargin < 1, arb_changed = false; end
        try
            files_sel = struct('points', dd_pts.Value, 'arb', dd_arb.Value, 'rocker', dd_rk.Value);
            cur_set = get_current_settings();
            if arb_changed
                if startsWith(lower(dd_arb.Value), 'nincs')
                    cur_set.ARBType = 'none';
                elseif strcmpi(strtrim(char(cur_set.ARBType)), 'none')
                    cur_set.ARBType = 'U';
                end
                [~, rows_upd] = kt_settings_metadata(cur_set, model_type, mode);
                tbl_set.Data = rows_upd;
            end
            cfg_prev = kt_load_split_config(case_name, mode, model_type, axle_pos, files_sel, cur_set);
            T = cfg_prev.all_points_table;
            tbl_pts.Data = [cellstr(T.Forras), cellstr(T.Name), kt_fmt3(T.X), kt_fmt3(T.Y), kt_fmt3(T.Z)];
            points_dirty = false;
            plot_points_preview(ax_pts, T);
            lbl_status.Text = sprintf('Betöltve: %d pont (%s | %s | %s)', height(T), ...
                cfg_prev.input_files.points, cfg_prev.input_files.rocker, cfg_prev.input_files.arb);
            lbl_status.FontColor = [0.15 0.25 0.45];
        catch err
            tbl_pts.Data = {};
            cla(ax_pts);
            lbl_status.Text = ['Hiba a pontok betöltésekor: ' err.message];
            lbl_status.FontColor = [0.75 0.1 0.1];
        end
    end

    function on_points_edited()
        points_dirty = true;
        T_ed = get_points_table_from_ui();
        if ~isempty(T_ed)
            plot_points_preview(ax_pts, T_ed);
            lbl_status.Text = sprintf('Pontok módosítva a táblázatban (%d pont). Futtatáskor ezek az értékek lesznek használva.', height(T_ed));
            lbl_status.FontColor = [0.65 0.35 0.0];
            live_apply(true);
        end
    end

    function T_out = get_points_table_from_ui()
        d = tbl_pts.Data;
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

    function reset_settings_table()
        [~, rows] = kt_settings_metadata(default_settings, model_type, mode);
        tbl_set.Data = rows;
        lbl_status.Text = 'Beállítások visszaállítva a script alapértelmezett értékeire.';
        lbl_status.FontColor = [0.15 0.25 0.45];
        live_apply(false);
    end

    function render_result(keep_state)
        opts = struct();
        if keep_state && ~isempty(last_api)
            try, opts = last_api.get_state(); catch, end
        end
        delete(gl_res_host.Children);
        if strcmpi(mode, 'Quarter')
            [~, last_api] = kt_quarter_dashboard(last_res, gl_res_host, opts);
        else
            [~, last_api] = kt_axle_dashboard(last_res, gl_res_host, opts);
        end
    end

    function live_apply(points_changed)
        %LIVE_APPLY Settings / pont modositas azonnali alkalmazasa a mar futtatott eredmenyre.
        if isempty(last_res), return; end
        warn_prev = warning('off', 'all');
        wc = onCleanup(@() warning(warn_prev)); %#ok<NASGU>
        try
            cur_set = get_current_settings();
            if points_changed
                lvl = 'full';
            else
                [r2, lvl] = kt_apply_live_settings(last_res, cur_set, last_set);
            end
            switch lvl
                case 'none'
                    return;
                case {'visual', 'post'}
                    last_res = r2; last_set = cur_set;
                    [~, rows] = kt_settings_metadata(cur_set, model_type, mode);
                    last_res.tables.settings_table = cell2table(rows, 'VariableNames', {'Parameter', 'Value', 'Unit', 'Description'});
                    render_result(true);
                    lbl_status.Text = 'Beállítás alkalmazva az aktuális eredményen (újraszámolás nélkül).';
                case 'full'
                    lbl_status.Text = 'Kinematikai változás — automatikus újraszámolás...';
                    drawnow;
                    files_sel = struct('points', dd_pts.Value, 'arb', dd_arb.Value, 'rocker', dd_rk.Value);
                    if points_dirty, ov = get_points_table_from_ui(); else, ov = []; end
                    last_res = compute_only(case_name, mode, model_type, axle_pos, files_sel, cur_set, ov);
                    last_set = cur_set;
                    render_result(true);
                    lbl_status.Text = 'Eredmény újraszámolva (nem mentett — a ▶ Futtatás új verzióként menti).';
            end
            lbl_status.FontColor = [0.1 0.45 0.75];
        catch err
            lbl_status.Text = ['Élő frissítés hiba: ' err.message];
            lbl_status.FontColor = [0.8 0.1 0.1];
        end
    end

    function s = get_current_settings()
        s = default_settings;
        d = tbl_set.Data;
        for r = 1:size(d, 1)
            key = char(d{r, 1});
            s.(key) = d{r, 2};
        end
    end

    function run_clicked()
        btn_run.Enable = 'off';
        lbl_status.Text = 'Szimuláció futása folyamatban...';
        lbl_status.FontColor = [0.75 0.45 0.0];
        drawnow;

        try
            files_sel = struct('points', dd_pts.Value, 'arb', dd_arb.Value, 'rocker', dd_rk.Value);
            cur_set   = get_current_settings();
            note_str  = edt_note.Value;
            if points_dirty
                ov_pts = get_points_table_from_ui();
            else
                ov_pts = [];
            end

            [res, saved_file] = execute_and_save(case_name, mode, model_type, axle_pos, files_sel, cur_set, note_str, ov_pts);

            last_res = res; last_set = cur_set; last_api = [];
            render_result(false);
            tg.SelectedTab = tab_res;

            [~, sf_name, sf_ext] = fileparts(saved_file);
            lbl_status.Text = sprintf('Kész! Mentve (%s): %s%s', res.meta.version_str, sf_name, sf_ext);
            lbl_status.FontColor = [0.1 0.5 0.2];
        catch err
            lbl_status.Text = ['Szimulációs hiba: ' err.message];
            lbl_status.FontColor = [0.8 0.1 0.1];
            uialert(fig, err.message, 'Szimulációs hiba');
        end
        btn_run.Enable = 'on';
    end
end

function [res, saved_file] = execute_and_save(case_name, mode, model_type, axle_pos, files_sel, settings, note, ov_pts)
    warn_prev = warning('off', 'all');
    cleanup = onCleanup(@() warning(warn_prev));

    res = compute_only(case_name, mode, model_type, axle_pos, files_sel, settings, ov_pts);
    [saved_file, res] = kt_save_results(res, note);
end

function res = compute_only(case_name, mode, model_type, axle_pos, files_sel, settings, ov_pts)
    cfg = kt_load_split_config(case_name, mode, model_type, axle_pos, files_sel, settings, ov_pts);
    if strcmpi(mode, 'Quarter')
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
    [~, set_rows] = kt_settings_metadata(settings, model_type, mode);
    res.tables.settings_table = cell2table(set_rows, 'VariableNames', {'Parameter', 'Value', 'Unit', 'Description'});
end

function val = pick_match(items, target)
    idx = find(strcmpi(items, target), 1);
    if ~isempty(idx)
        val = items{idx};
    else
        val = items{1};
    end
end

function plot_points_preview(ax, T)
    kt_plot_points_preview(ax, T, 'Statikus pontok és rudak (bal oldal)');
end
