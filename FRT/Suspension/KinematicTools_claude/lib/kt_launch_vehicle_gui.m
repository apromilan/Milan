function out = kt_launch_vehicle_gui(front_def, rear_def, front_set, rear_set, target_rolls, run_headless)
%KT_LAUNCH_VEHICLE_GUI Teljes oldalas indito & eredmenymegjelenito GUI a Full_Vehicle.m-hez.

    if nargin < 6, run_headless = false; end
    kt_migrate_legacy();
    p = kt_paths();

    if run_headless
        out = execute_vehicle_and_save(front_def, rear_def, front_set, rear_set, target_rolls, '');
        return;
    end

    fig = uifigure('Name', 'KinematicTools — Full Vehicle Szimuláció', ...
        'WindowState', 'maximized');
    out = fig;

    gl_root = uigridlayout(fig, [2, 1]);
    gl_root.RowHeight = {48, '1x'};
    gl_root.Padding = [6 6 6 6]; gl_root.RowSpacing = 6;

    % --- FELSO VEZERLOSAV ---
    pnl_top = uipanel(gl_root);
    pnl_top.Layout.Row = 1; pnl_top.Layout.Column = 1;
    gl_top = uigridlayout(pnl_top, [1, 8]);
    gl_top.ColumnWidth = {230, 120, 200, 195, 240, '1x', 75, 95};
    gl_top.Padding = [8 6 8 6]; gl_top.ColumnSpacing = 8;

    uilabel(gl_top, 'Text', 'Full Vehicle (Front + Rear)', 'FontSize', 14, 'FontWeight', 'bold');
    uilabel(gl_top, 'Text', 'Verzió megjegyzés:', 'FontSize', 12, 'HorizontalAlignment', 'right');
    edt_note = uieditfield(gl_top, 'text', 'Placeholder', 'pl. Teljes autó alap...', 'FontSize', 12);
    btn_ref_all = uibutton(gl_top, 'push', 'Text', '↻ Fájlok & Pontok frissítése', ...
        'FontSize', 12, 'FontWeight', 'bold');
    btn_run = uibutton(gl_top, 'push', 'Text', '▶ Teljes autó futtatása', ...
        'FontSize', 13, 'FontWeight', 'bold', 'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w');
    lbl_status = uilabel(gl_top, 'Text', 'Kész. Válaszd ki az első és hátsó tengely fájljait és beállításait.', ...
        'FontSize', 12, 'FontWeight', 'bold');
    uilabel(gl_top, 'Text', 'Dark mode', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    uiswitch(gl_top, 'slider', 'Items', {'Ki', 'Be'}, 'Value', 'Ki', ...
        'ValueChangedFcn', @(src, ~) kt_apply_theme(fig, strcmp(src.Value, 'Be')));

    tg = uitabgroup(gl_root);
    tg.Layout.Row = 2; tg.Layout.Column = 1;

    % ==================== 1. FUL: ELSO & HATSO INPUT FAJLOK ====================
    tab_in = uitab(tg, 'Title', '1. Input fájlok & Pontok (Front / Rear)');
    gl_in = uigridlayout(tab_in, [1, 2]);
    gl_in.ColumnWidth = {'1x', '1x'};
    gl_in.Padding = [8 8 8 8]; gl_in.ColumnSpacing = 10;

    F_ui = build_axle_selector(gl_in, 1, 'Első tengely (Front)', front_def);
    R_ui = build_axle_selector(gl_in, 2, 'Hátsó tengely (Rear)', rear_def);

    % ==================== 2. FUL: SETTINGS ====================
    tab_set = uitab(tg, 'Title', '2. Beállítások (Settings)');
    gl_set = uigridlayout(tab_set, [2, 2]);
    gl_set.RowHeight = {42, '1x'};
    gl_set.ColumnWidth = {'1x', '1x'};
    gl_set.Padding = [8 8 8 8]; gl_set.RowSpacing = 6; gl_set.ColumnSpacing = 10;

    pnl_tr = uipanel(gl_set, 'BorderType', 'line');
    pnl_tr.Layout.Row = 1; pnl_tr.Layout.Column = [1 2];
    gtr = uigridlayout(pnl_tr, [1, 3]);
    gtr.ColumnWidth = {260, 320, '1x'}; gtr.Padding = [8 4 8 4];
    uilabel(gtr, 'Text', 'Görbecsalád TargetRolls szögek [deg]:', 'FontWeight', 'bold', 'FontSize', 12);
    edt_trolls = uieditfield(gtr, 'text', 'Value', strtrim(sprintf('%.4g ', target_rolls)), 'FontSize', 12);
    btn_reset = uibutton(gtr, 'push', 'Text', 'Alapértelmezett Settings visszaállítása', 'FontSize', 12);

    p_fs = uipanel(gl_set, 'Title', 'Első tengely (Front) Settings', 'FontWeight', 'bold', 'FontSize', 12);
    p_fs.Layout.Row = 2; p_fs.Layout.Column = 1;
    g_fs = uigridlayout(p_fs, [1, 1]); g_fs.Padding = [6 6 6 6];
    [~, f_rows] = kt_settings_metadata(front_set, front_def.type, 'Axle');
    tbl_fset = uitable(g_fs, 'Data', f_rows, ...
        'ColumnName', {'Paraméter', 'Érték', 'Mértékegység', 'Leírás'}, ...
        'ColumnWidth', {150, 140, 80, '1x'}, 'ColumnEditable', [false true false false], 'RowName', {});

    p_rs = uipanel(gl_set, 'Title', 'Hátsó tengely (Rear) Settings', 'FontWeight', 'bold', 'FontSize', 12);
    p_rs.Layout.Row = 2; p_rs.Layout.Column = 2;
    g_rs = uigridlayout(p_rs, [1, 1]); g_rs.Padding = [6 6 6 6];
    [~, r_rows] = kt_settings_metadata(rear_set, rear_def.type, 'Axle');
    tbl_rset = uitable(g_rs, 'Data', r_rows, ...
        'ColumnName', {'Paraméter', 'Érték', 'Mértékegység', 'Leírás'}, ...
        'ColumnWidth', {150, 140, 80, '1x'}, 'ColumnEditable', [false true false false], 'RowName', {});

    % ==================== 3. FUL: EREDMENYEK ====================
    tab_res = uitab(tg, 'Title', '3. Eredmények (Futtatás után)');
    gl_res = uigridlayout(tab_res, [1, 1]); gl_res.Padding = [2 2 2 2];
    uilabel(gl_res, 'Text', 'Kattints a "▶ Teljes autó futtatása" gombra a számítás indításához.', ...
        'HorizontalAlignment', 'center', 'FontSize', 14, 'FontColor', [0.4 0.4 0.45]);

    btn_ref_all.ButtonPushedFcn = @(~, ~) refresh_all_files_and_points();
    btn_reset.ButtonPushedFcn   = @(~, ~) reset_all();
    btn_run.ButtonPushedFcn     = @(~, ~) run_clicked();

    last_res = []; last_f_s = []; last_r_s = []; last_api = [];
    tbl_fset.CellEditCallback  = @(~, ~) live_apply();
    tbl_rset.CellEditCallback  = @(~, ~) live_apply();
    edt_trolls.ValueChangedFcn = @(~, ~) live_apply();

    refresh_side(F_ui, tbl_fset, front_set, 'Front');
    refresh_side(R_ui, tbl_rset, rear_set, 'Rear');

    function [pts_list, arb_list, rk_list] = get_folder_lists()
        kt_migrate_legacy();
        pts_list = kt_list_input_files(p.points_dir); if isempty(pts_list), pts_list = {'-'}; end
        arb_list = [{'Nincs (ARB kikapcsolva)'}, kt_list_input_files(p.arb_dir)];
        rk_list  = kt_list_input_files(p.rocker_dir); if isempty(rk_list), rk_list = {'-'}; end
    end

    function sync_ui_dropdowns(ui)
        [pts_list, arb_list, rk_list] = get_folder_lists();
        cp = ui.dd_pts.Value; ca = ui.dd_arb.Value; cr = ui.dd_rk.Value;
        ui.dd_pts.Items = pts_list;
        ui.dd_arb.Items = arb_list;
        ui.dd_rk.Items  = rk_list;
        if any(strcmp(pts_list, cp)), ui.dd_pts.Value = cp; end
        if any(strcmp(arb_list, ca)), ui.dd_arb.Value = ca; end
        if any(strcmp(rk_list,  cr)), ui.dd_rk.Value  = cr; end
    end

    function refresh_all_files_and_points()
        sync_ui_dropdowns(F_ui);
        sync_ui_dropdowns(R_ui);
        refresh_side(F_ui, tbl_fset, front_set, 'Front');
        refresh_side(R_ui, tbl_rset, rear_set, 'Rear');
    end

    function ui = build_axle_selector(parent_gl, col_i, title_str, def)
        pnl = uipanel(parent_gl, 'Title', title_str, 'FontWeight', 'bold', 'FontSize', 12);
        pnl.Layout.Row = 1; pnl.Layout.Column = col_i;
        g = uigridlayout(pnl, [2, 1]);
        g.RowHeight = {145, '1x'}; g.Padding = [6 6 6 6]; g.RowSpacing = 6;

        gs = uigridlayout(g, [4, 2]);
        gs.Layout.Row = 1; gs.Layout.Column = 1;
        gs.ColumnWidth = {160, '1x'}; gs.RowHeight = {28, 28, 28, 28};
        gs.Padding = [2 2 2 2]; gs.RowSpacing = 4;

        [pts_list, arb_list, rk_list] = get_folder_lists();

        uilabel(gs, 'Text', 'Felfüggesztés típusa:', 'FontWeight', 'bold');
        ui.dd_type = uidropdown(gs, 'Items', {'DAA', 'MULTILINK'}, 'Value', upper(def.type));

        uilabel(gs, 'Text', 'Rúdpontok Excel:', 'FontWeight', 'bold');
        ui.dd_pts = uidropdown(gs, 'Items', pts_list, 'Value', pick_match(pts_list, def.points));

        uilabel(gs, 'Text', 'ARB pontok Excel:', 'FontWeight', 'bold');
        ui.dd_arb = uidropdown(gs, 'Items', arb_list, 'Value', pick_match(arb_list, def.arb));

        uilabel(gs, 'Text', 'Rocker pontok Excel:', 'FontWeight', 'bold');
        ui.dd_rk = uidropdown(gs, 'Items', rk_list, 'Value', pick_match(rk_list, def.rocker));

        ui.tbl = uitable(g, 'ColumnName', {'Forrás', 'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, ...
            'ColumnWidth', {70, '1x', 80, 80, 80}, 'RowName', {});
        ui.tbl.Layout.Row = 2; ui.tbl.Layout.Column = 1;

        ui.dd_pts.DropDownOpeningFcn = @(~, ~) sync_ui_dropdowns(ui);
        ui.dd_arb.DropDownOpeningFcn = @(~, ~) sync_ui_dropdowns(ui);
        ui.dd_rk.DropDownOpeningFcn  = @(~, ~) sync_ui_dropdowns(ui);

        if col_i == 1
            ui.dd_type.ValueChangedFcn = @(~, ~) refresh_side(ui, tbl_fset, front_set, 'Front');
            ui.dd_pts.ValueChangedFcn  = @(~, ~) refresh_side(ui, tbl_fset, front_set, 'Front');
            ui.dd_arb.ValueChangedFcn  = @(~, ~) refresh_side(ui, tbl_fset, front_set, 'Front');
            ui.dd_rk.ValueChangedFcn   = @(~, ~) refresh_side(ui, tbl_fset, front_set, 'Front');
        else
            ui.dd_type.ValueChangedFcn = @(~, ~) refresh_side(ui, tbl_rset, rear_set, 'Rear');
            ui.dd_pts.ValueChangedFcn  = @(~, ~) refresh_side(ui, tbl_rset, rear_set, 'Rear');
            ui.dd_arb.ValueChangedFcn  = @(~, ~) refresh_side(ui, tbl_rset, rear_set, 'Rear');
            ui.dd_rk.ValueChangedFcn   = @(~, ~) refresh_side(ui, tbl_rset, rear_set, 'Rear');
        end
    end

    function refresh_side(ui, tbl_s, base_s, axle_pos)
        try
            fsel = struct('points', ui.dd_pts.Value, 'arb', ui.dd_arb.Value, 'rocker', ui.dd_rk.Value);
            cur_s = table_to_struct(tbl_s.Data, base_s);
            cur_s.SuspensionType = ui.dd_type.Value;
            cfg_p = kt_load_split_config(['Vehicle_' axle_pos], 'Axle', ui.dd_type.Value, axle_pos, fsel, cur_s);
            T = cfg_p.all_points_table;
            ui.tbl.Data = [cellstr(T.Forras), cellstr(T.Name), num2cell(T.X), num2cell(T.Y), num2cell(T.Z)];
            lbl_status.Text = sprintf('Pontok frissítve (%s: %d pont).', axle_pos, height(T));
            lbl_status.FontColor = [0.15 0.25 0.45];
        catch err
            ui.tbl.Data = {};
            lbl_status.Text = sprintf('Hiba (%s pontok): %s', axle_pos, err.message);
            lbl_status.FontColor = [0.75 0.1 0.1];
        end
    end

    function reset_all()
        edt_trolls.Value = strtrim(sprintf('%.4g ', target_rolls));
        [~, fr] = kt_settings_metadata(front_set, F_ui.dd_type.Value, 'Axle');
        [~, rr] = kt_settings_metadata(rear_set,  R_ui.dd_type.Value, 'Axle');
        tbl_fset.Data = fr; tbl_rset.Data = rr;
        live_apply();
    end

    function render_result(keep_state)
        opts = struct();
        if keep_state && ~isempty(last_api)
            try, opts = last_api.get_state(); catch, end
        end
        delete(gl_res.Children);
        [~, last_api] = kt_vehicle_dashboard(last_res.resF, last_res.resR, last_res.target_rolls, gl_res, opts);
    end

    function live_apply()
        %LIVE_APPLY Settings modositas azonnali alkalmazasa a mar futtatott eredmenyre.
        if isempty(last_res), return; end
        warn_prev = warning('off', 'all');
        wc = onCleanup(@() warning(warn_prev)); %#ok<NASGU>
        try
            fsel = struct('type', F_ui.dd_type.Value, 'points', F_ui.dd_pts.Value, 'arb', F_ui.dd_arb.Value, 'rocker', F_ui.dd_rk.Value);
            rsel = struct('type', R_ui.dd_type.Value, 'points', R_ui.dd_pts.Value, 'arb', R_ui.dd_arb.Value, 'rocker', R_ui.dd_rk.Value);
            fs = table_to_struct(tbl_fset.Data, front_set); fs.SuspensionType = fsel.type;
            rs = table_to_struct(tbl_rset.Data, rear_set);  rs.SuspensionType = rsel.type;
            tr = kt_parse_value(edt_trolls.Value);
            if isempty(tr) || ~isnumeric(tr), tr = target_rolls; end
            tr = tr(:)';
            [rF, lF] = kt_apply_live_settings(last_res.resF, fs, last_f_s);
            [rR, lR] = kt_apply_live_settings(last_res.resR, rs, last_r_s);
            order = {'none', 'visual', 'post', 'full'};
            lvl = max(find(strcmp(order, lF)), find(strcmp(order, lR)));
            if ~isequal(tr, last_res.target_rolls(:)'), lvl = max(lvl, 2); end
            if lvl == 1, return; end
            if lvl == 4
                lbl_status.Text = 'Kinematikai változás — automatikus újraszámolás (Front + Rear)...';
                drawnow;
                last_res = compute_vehicle(fsel, rsel, fs, rs, tr);
                lbl_status.Text = 'Eredmény újraszámolva (nem mentett — a ▶ futtatás új verzióként menti).';
            else
                last_res.resF = rF; last_res.resR = rR; last_res.target_rolls = tr;
                lbl_status.Text = 'Beállítás alkalmazva az aktuális eredményen (újraszámolás nélkül).';
            end
            last_f_s = fs; last_r_s = rs;
            render_result(true);
            lbl_status.FontColor = [0.1 0.45 0.75];
        catch err
            lbl_status.Text = ['Élő frissítés hiba: ' err.message];
            lbl_status.FontColor = [0.8 0.1 0.1];
        end
    end

    function run_clicked()
        btn_run.Enable = 'off';
        lbl_status.Text = 'Teljes autó szimuláció futtatása (Front + Rear)...';
        lbl_status.FontColor = [0.75 0.45 0.0];
        drawnow;
        try
            f_sel = struct('type', F_ui.dd_type.Value, 'points', F_ui.dd_pts.Value, 'arb', F_ui.dd_arb.Value, 'rocker', F_ui.dd_rk.Value);
            r_sel = struct('type', R_ui.dd_type.Value, 'points', R_ui.dd_pts.Value, 'arb', R_ui.dd_arb.Value, 'rocker', R_ui.dd_rk.Value);
            f_s = table_to_struct(tbl_fset.Data, front_set); f_s.SuspensionType = f_sel.type;
            r_s = table_to_struct(tbl_rset.Data, rear_set);  r_s.SuspensionType = r_sel.type;
            tr_vals = kt_parse_value(edt_trolls.Value);
            if isempty(tr_vals) || ~isnumeric(tr_vals), tr_vals = target_rolls; end

            [res, saved_file] = execute_vehicle_and_save(f_sel, r_sel, f_s, r_s, tr_vals, edt_note.Value);

            last_res = res; last_f_s = f_s; last_r_s = r_s; last_api = [];
            render_result(false);
            tg.SelectedTab = tab_res;

            [~, sf_n, sf_e] = fileparts(saved_file);
            lbl_status.Text = sprintf('Kész! Mentve (%s): %s%s', res.meta.version_str, sf_n, sf_e);
            lbl_status.FontColor = [0.1 0.5 0.2];
        catch err
            lbl_status.Text = ['Hiba: ' err.message];
            lbl_status.FontColor = [0.8 0.1 0.1];
            uialert(fig, err.message, 'Teljes autó szimulációs hiba');
        end
        btn_run.Enable = 'on';
    end
end

function [res, saved_file] = execute_vehicle_and_save(f_sel, r_sel, f_s, r_s, target_rolls, note)
    warn_prev = warning('off', 'all');
    cleanup = onCleanup(@() warning(warn_prev));

    res = compute_vehicle(f_sel, r_sel, f_s, r_s, target_rolls);
    [saved_file, res] = kt_save_results(res, note);
end

function res = compute_vehicle(f_sel, r_sel, f_s, r_s, target_rolls)
    cfgF = kt_load_split_config([f_sel.type '_Front'], 'Axle', f_sel.type, 'Front', f_sel, f_s);
    if strcmpi(cfgF.type, 'DAA'), resF = kt_daa_axle(cfgF); else, resF = kt_ml_axle(cfgF); end
    resF.input_files = cfgF.input_files;
    resF.tables = kt_build_result_tables(resF);
    resF.tables.input_points = cfgF.all_points_table;

    cfgR = kt_load_split_config([r_sel.type '_Rear'], 'Axle', r_sel.type, 'Rear', r_sel, r_s);
    if strcmpi(cfgR.type, 'DAA'), resR = kt_daa_axle(cfgR); else, resR = kt_ml_axle(cfgR); end
    resR.input_files = cfgR.input_files;
    resR.tables = kt_build_result_tables(resR);
    resR.tables.input_points = cfgR.all_points_table;

    res = struct( ...
        'model',        'FULL_VEHICLE', ...
        'mode',         'FullVehicle', ...
        'name',         'Full_Vehicle', ...
        'axle',         'Both', ...
        'resF',         resF, ...
        'resR',         resR, ...
        'target_rolls', target_rolls(:)');
end

function s = table_to_struct(d, base)
    s = base;
    for r = 1:size(d, 1)
        s.(char(d{r, 1})) = d{r, 2};
    end
end

function val = pick_match(items, target)
    idx = find(strcmpi(items, target), 1);
    if ~isempty(idx), val = items{idx}; else, val = items{1}; end
end
