function api = opt_workspace_panel(parent_tg, case_name, model_type, axle_pos, status_cb)
%OPT_WORKSPACE_PANEL Kozos 4-fules munkaterulet (Pontok, Celgorbek, Settings, Eredmenyek)
%   Hasznalja mind a 4 Opt_*.m script (opt_launch_gui), mind az Optimalization_App.

    p = opt_paths();
    if nargin < 5 || isempty(status_cb)
        status_cb = @(msg, col) [];
    end

    state = struct();
    state.case_name  = case_name;
    state.model_type = model_type;
    state.axle_pos   = axle_pos;
    state.stage      = 'Linkage';
    state.settings   = opt_default_settings(model_type, axle_pos);
    state.pts_tbl    = [];
    state.rk_tbl     = [];
    state.arb_tbl    = [];
    state.tgt        = [];
    state.last_out   = [];
    state.last_excel = '';

    % --- 4 ful letrehozasa ---
    tab_pts = uitab(parent_tg, 'Title', '1. Kezdeti pontok & Előnézet');
    tab_tgt = uitab(parent_tg, 'Title', '2. Célgörbék (Targets)');
    tab_set = uitab(parent_tg, 'Title', '3. Beállítások (Settings)');
    tab_res = uitab(parent_tg, 'Title', '4. Eredmények (3D + 4 Plot)');

    % ==================== TAB 1: KEZDETI PONTOK ====================
    gl1 = uigridlayout(tab_pts, [2, 1]);
    gl1.RowHeight = {96, '1x'}; gl1.Padding = [8 8 8 8]; gl1.RowSpacing = 8;

    pnl_f = uipanel(gl1, 'Title', 'Bemeneti Excel fájlok és fázisfüggőség (Rudazat -> Rocker -> ARB)', ...
        'FontWeight', 'bold', 'FontSize', 12);
    pnl_f.Layout.Row = 1;
    gl_f = uigridlayout(pnl_f, [2, 6]);
    gl_f.RowHeight = {20, 32};
    gl_f.ColumnWidth = {'1x', '1x', '1x', 175, 115, 165};
    gl_f.Padding = [8 4 8 6]; gl_f.RowSpacing = 2; gl_f.ColumnSpacing = 6;

    uilabel(gl_f, 'Text', 'Rudazat pontok (Inputs/Points):', 'FontWeight', 'bold');
    uilabel(gl_f, 'Text', 'Rocker pontok (Inputs/Rocker):', 'FontWeight', 'bold');
    uilabel(gl_f, 'Text', 'ARB pontok (Inputs/ARB):', 'FontWeight', 'bold');
    uilabel(gl_f, 'Text', 'Optimalizálási fázis:', 'FontWeight', 'bold');
    uilabel(gl_f, 'Text', '');
    uilabel(gl_f, 'Text', '');

    dd_pts = uidropdown(gl_f, 'Items', {'-'}, 'FontSize', 11);
    dd_rk  = uidropdown(gl_f, 'Items', {'-'}, 'FontSize', 11);
    dd_arb = uidropdown(gl_f, 'Items', {'-'}, 'FontSize', 11);
    dd_stage = uidropdown(gl_f, 'Items', {'Rudazat (Linkage)', 'Rocker', 'ARB'}, ...
        'Value', 'Rudazat (Linkage)', 'FontSize', 12, 'FontWeight', 'bold');
    btn_ref_pts = uibutton(gl_f, 'push', 'Text', '↻ Frissítés', ...
        'FontSize', 11, 'FontWeight', 'bold');
    btn_save_pts = uibutton(gl_f, 'push', 'Text', 'Mentés új Excelként', ...
        'FontSize', 11, 'FontWeight', 'bold', 'BackgroundColor', [0.18 0.45 0.78], 'FontColor', 'w');

    gl1_body = uigridlayout(gl1, [1, 2]);
    gl1_body.Layout.Row = 2; gl1_body.ColumnWidth = {'1.15x', '1x'};
    gl1_body.Padding = [0 0 0 0]; gl1_body.ColumnSpacing = 8;

    pnl_pt_tbl = uipanel(gl1_body, 'Title', 'Kezdeti pontok (X/Y/Z helyben szerkeszthető)', 'FontWeight', 'bold', 'FontSize', 12);
    pnl_pt_tbl.Layout.Row = 1; pnl_pt_tbl.Layout.Column = 1;
    gt1 = uigridlayout(pnl_pt_tbl, [1, 1]); gt1.Padding = [6 6 6 6];
    tbl_pts = uitable(gt1, 'ColumnName', {'Forrás', 'Pont neve', 'X [mm]', 'Y [mm]', 'Z [mm]'}, ...
        'ColumnWidth', {75, '1x', 85, 85, 85}, ...
        'ColumnEditable', [false false true true true], 'RowName', {}, 'FontSize', 12);

    pnl_pt_prev = uipanel(gl1_body, 'Title', '3D és Kezdeti Görbe Előnézet', 'FontWeight', 'bold', 'FontSize', 12);
    pnl_pt_prev.Layout.Row = 1; pnl_pt_prev.Layout.Column = 2;
    gp1 = uigridlayout(pnl_pt_prev, [4, 1]);
    gp1.RowHeight = {26, '1.15x', 28, '1x'}; gp1.Padding = [6 6 6 6]; gp1.RowSpacing = 4;
    g_p3bar = uigridlayout(gp1, [1, 6]);
    g_p3bar.Layout.Row = 1; g_p3bar.Layout.Column = 1;
    g_p3bar.ColumnWidth = {'1x', 46, 46, 76, 70, 92}; g_p3bar.Padding = [0 0 0 0]; g_p3bar.ColumnSpacing = 3;
    uilabel(g_p3bar, 'Text', '3D Előnézet:', 'FontSize', 11, 'FontWeight', 'bold');
    chk_prev_cp  = uicheckbox(g_p3bar, 'Text', 'CP',          'Value', false, 'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_points_preview());
    chk_prev_rc  = uicheckbox(g_p3bar, 'Text', 'RC',          'Value', false, 'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_points_preview());
    chk_prev_fic = uicheckbox(g_p3bar, 'Text', 'Front IC',    'Value', false, 'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_points_preview());
    chk_prev_sic = uicheckbox(g_p3bar, 'Text', 'Side IC',     'Value', false, 'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_points_preview());
    chk_prev_crd = uicheckbox(g_p3bar, 'Text', 'Koordináták', 'Value', true,  'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_points_preview());
    ax_pt3d = uiaxes(gp1);
    ax_pt3d.Layout.Row = 2; ax_pt3d.Layout.Column = 1;
    dd_init_curve = uidropdown(gp1, 'Items', {'Camber (Heave)', 'Toe (Heave)', 'Roll Center Z (Heave)', 'Rocker Motion Ratio', 'ARB Motion Ratio'}, ...
        'Value', 'Camber (Heave)', 'FontSize', 11);
    dd_init_curve.Layout.Row = 3; dd_init_curve.Layout.Column = 1;
    ax_pt_curve = uiaxes(gp1);
    ax_pt_curve.Layout.Row = 4; ax_pt_curve.Layout.Column = 1;

    % ==================== TAB 2: CELGORBEK ====================
    gl2 = uigridlayout(tab_tgt, [2, 1]);
    gl2.RowHeight = {56, '1x'}; gl2.Padding = [8 8 8 8]; gl2.RowSpacing = 8;

    pnl_tbar = uipanel(gl2); pnl_tbar.Layout.Row = 1;
    gl_tb = uigridlayout(pnl_tbar, [1, 6]);
    gl_tb.ColumnWidth = {125, '1x', 125, 170, 115, 170};
    gl_tb.Padding = [8 8 8 8]; gl_tb.ColumnSpacing = 6;
    uilabel(gl_tb, 'Text', 'Célgörbe Excel:', 'FontWeight', 'bold', 'FontSize', 12);
    dd_tgt = uidropdown(gl_tb, 'Items', {'-'}, 'FontSize', 11);
    uilabel(gl_tb, 'Text', 'Szerkesztett görbe:', 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    dd_tgt_edit = uidropdown(gl_tb, 'Items', {'-'}, 'FontSize', 11);
    btn_ref_tgt = uibutton(gl_tb, 'push', 'Text', '↻ Frissítés', ...
        'FontSize', 11, 'FontWeight', 'bold');
    btn_save_tgt = uibutton(gl_tb, 'push', 'Text', 'Mentés új Excelként', ...
        'FontSize', 11, 'FontWeight', 'bold', 'BackgroundColor', [0.18 0.45 0.78], 'FontColor', 'w');

    gl2_body = uigridlayout(gl2, [1, 2]);
    gl2_body.Layout.Row = 2; gl2_body.ColumnWidth = {'0.85x', '1.35x'};
    gl2_body.Padding = [0 0 0 0]; gl2_body.ColumnSpacing = 8;

    pnl_ttbl = uipanel(gl2_body, 'Title', 'Célgörbe szerkesztése (helyben, 0.1-es léptékkel & meredekséggel)', 'FontWeight', 'bold', 'FontSize', 12);
    pnl_ttbl.Layout.Row = 1; pnl_ttbl.Layout.Column = 1;
    gt2 = uigridlayout(pnl_ttbl, [2, 1]);
    gt2.RowHeight = {112, '1x'}; gt2.Padding = [6 6 6 6]; gt2.RowSpacing = 6;

    % Gyors-szerkeszto sav: Eltolas (+-0.1), Meredekseg (+-0.1), Linearis Y(0)+m, Kijelolt sor +-0.1
    pnl_tadj = uipanel(gt2, 'BorderType', 'line');
    pnl_tadj.Layout.Row = 1; pnl_tadj.Layout.Column = 1;
    ga_t = uigridlayout(pnl_tadj, [3, 1]);
    ga_t.RowHeight = {30, 30, 30}; ga_t.Padding = [6 4 6 4]; ga_t.RowSpacing = 4;

    % 1. sor: Lepes + Eltolas (- / +) + Meredekseg billentes (- / +)
    g_r1 = uigridlayout(ga_t, [1, 7]);
    g_r1.ColumnWidth = {48, 60, 62, 34, 34, 82, 74}; g_r1.Padding = [0 0 0 0]; g_r1.ColumnSpacing = 4;
    uilabel(g_r1, 'Text', 'Lépés:', 'FontSize', 11, 'FontWeight', 'bold');
    edt_tstep = uieditfield(g_r1, 'numeric', 'Value', 0.1, 'Limits', [1e-6, 1e4], 'FontSize', 11);
    uilabel(g_r1, 'Text', 'Eltolás:', 'FontSize', 11, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    btn_off_m = uibutton(g_r1, 'push', 'Text', '−', 'FontSize', 13, 'FontWeight', 'bold');
    btn_off_p = uibutton(g_r1, 'push', 'Text', '+', 'FontSize', 13, 'FontWeight', 'bold');
    uilabel(g_r1, 'Text', 'Meredekség:', 'FontSize', 11, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    g_slp_b = uigridlayout(g_r1, [1, 2]); g_slp_b.Padding = [0 0 0 0]; g_slp_b.ColumnSpacing = 4;
    btn_slp_m = uibutton(g_slp_b, 'push', 'Text', '−', 'FontSize', 13, 'FontWeight', 'bold');
    btn_slp_p = uibutton(g_slp_b, 'push', 'Text', '+', 'FontSize', 13, 'FontWeight', 'bold');

    % 2. sor: Kozvetlen linearis beallitas Y(0) + Meredekseg [dY/dX] + Alkalmaz + Elojel forditas
    g_r2 = uigridlayout(ga_t, [1, 6]);
    g_r2.ColumnWidth = {42, 68, 86, 76, 82, 42}; g_r2.Padding = [0 0 0 0]; g_r2.ColumnSpacing = 4;
    uilabel(g_r2, 'Text', 'Y(0):', 'FontSize', 11, 'FontWeight', 'bold');
    edt_ty0 = uieditfield(g_r2, 'numeric', 'Value', 0, 'FontSize', 11);
    uilabel(g_r2, 'Text', 'Mered. [dY/dX]:', 'FontSize', 11, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    edt_tslp = uieditfield(g_r2, 'numeric', 'Value', 0, 'ValueDisplayFormat', '%.3f', 'FontSize', 11);
    btn_lin_apply = uibutton(g_r2, 'push', 'Text', 'Lineáris', 'FontSize', 11, 'FontWeight', 'bold');
    btn_flip_sgn  = uibutton(g_r2, 'push', 'Text', '±', 'FontSize', 12, 'FontWeight', 'bold', ...
        'Tooltip', 'Előjel megfordítása (y = -y)');

    % 3. sor: Kijelolt sor +- lepes + aktualis gorbe info
    g_r3 = uigridlayout(ga_t, [1, 4]);
    g_r3.ColumnWidth = {92, 34, 34, '1x'}; g_r3.Padding = [0 0 0 0]; g_r3.ColumnSpacing = 4;
    uilabel(g_r3, 'Text', 'Kijelölt sor(ok):', 'FontSize', 11, 'FontWeight', 'bold');
    btn_row_m = uibutton(g_r3, 'push', 'Text', '−', 'FontSize', 13, 'FontWeight', 'bold');
    btn_row_p = uibutton(g_r3, 'push', 'Text', '+', 'FontSize', 13, 'FontWeight', 'bold');
    lbl_tinfo = uilabel(g_r3, 'Text', 'Tipp: jelölj ki sort a táblázatban vagy használd a +/− gombokat.', ...
        'FontSize', 10, 'FontColor', [0.35 0.35 0.45]);

    tbl_tgt = uitable(gt2, 'ColumnName', {'X', 'Cél érték'}, ...
        'ColumnWidth', {100, '1x'}, 'ColumnEditable', [false true], 'RowName', {}, 'FontSize', 12);
    tbl_tgt.Layout.Row = 2; tbl_tgt.Layout.Column = 1;
    sel_tgt_rows = [];

    pnl_tpl = uipanel(gl2_body, 'Title', 'Célgörbe előnézet (2 görbe egymás alatt)', 'FontWeight', 'bold', 'FontSize', 12);
    pnl_tpl.Layout.Row = 1; pnl_tpl.Layout.Column = 2;
    gp2 = uigridlayout(pnl_tpl, [4, 1]);
    gp2.RowHeight = {28, '1x', 28, '1x'}; gp2.Padding = [6 6 6 6]; gp2.RowSpacing = 4;
    dd_tgt_p1 = uidropdown(gp2, 'Items', {'-'}, 'FontSize', 11);
    ax_tgt1   = uiaxes(gp2);
    dd_tgt_p2 = uidropdown(gp2, 'Items', {'-'}, 'FontSize', 11);
    ax_tgt2   = uiaxes(gp2);

    % ==================== TAB 3: SETTINGS ====================
    gl3 = uigridlayout(tab_set, [2, 1]);
    gl3.RowHeight = {36, '1x'}; gl3.Padding = [8 8 8 8]; gl3.RowSpacing = 6;
    gl3_bar = uigridlayout(gl3, [1, 2]);
    gl3_bar.ColumnWidth = {'1x', 230}; gl3_bar.Padding = [0 0 0 0];
    uilabel(gl3_bar, 'Text', 'Témákra bontott beállítások: Pontok (Rudazat), Rocker, ARB és közös Jármű & Solver (Érték oszlop szerkeszthető).', 'FontSize', 12);
    btn_reset_set = uibutton(gl3_bar, 'push', 'Text', 'Alapértelmezett visszaállítása', 'FontSize', 11);

    tg_set = uitabgroup(gl3);
    set_topics = {
        'points',  'Pontok (Rudazat)';
        'rocker',  'Rocker';
        'arb',     'ARB';
        'general', 'Jármű & Solver';
    };
    set_tabs = gobjects(size(set_topics, 1), 1);
    tbl_set_list = gobjects(size(set_topics, 1), 1);
    for ti = 1:size(set_topics, 1)
        set_tabs(ti) = uitab(tg_set, 'Title', set_topics{ti, 2});
        gl_ti = uigridlayout(set_tabs(ti), [1, 1]);
        gl_ti.Padding = [4 4 4 4];
        [~, t_rows] = opt_settings_metadata(state.settings, [], set_topics{ti, 1});
        tbl_set_list(ti) = uitable(gl_ti, 'Data', t_rows, ...
            'ColumnName', {'Paraméter', 'Érték', 'Mértékegység', 'Leírás'}, ...
            'ColumnWidth', {185, 145, 85, '1x'}, ...
            'ColumnEditable', [false true false false], 'RowName', {}, 'FontSize', 12);
    end

    % ==================== TAB 4: EREDMENYEK + SOLVER MONITOR ====================
    gl_res_root = uigridlayout(tab_res, [2, 1]);
    gl_res_root.RowHeight = {135, '1x'};
    gl_res_root.Padding = [4 4 4 4]; gl_res_root.RowSpacing = 6;

    pnl_sol = uipanel(gl_res_root, 'Title', 'Solver Monitor (Hibrid QP + SQP / fmincon élő állapot)', 'FontWeight', 'bold', 'FontSize', 11);
    pnl_sol.Layout.Row = 1; pnl_sol.Layout.Column = 1;
    gl_sol = uigridlayout(pnl_sol, [2, 1]);
    gl_sol.RowHeight = {28, '1x'}; gl_sol.Padding = [6 4 6 4]; gl_sol.RowSpacing = 4;

    gl_sol_top = uigridlayout(gl_sol, [1, 2]);
    gl_sol_top.ColumnWidth = {'1x', 195}; gl_sol_top.Padding = [0 0 0 0];
    lbl_solver_live = uilabel(gl_sol_top, ...
        'Text', 'Iter: - | F-count: - | Cost: - | Feasibility: - | Optimality: - | Step: -', ...
        'FontSize', 11, 'FontWeight', 'bold');
    uibutton(gl_sol_top, 'push', 'Text', '■ Stop (eddigi eredmény)', ...
        'FontSize', 11, 'FontWeight', 'bold', ...
        'BackgroundColor', [0.78 0.20 0.20], 'FontColor', 'w', ...
        'ButtonPushedFcn', @(~, ~) setappdata(0, 'OPT_STOP_FLAG', true));

    txt_solver_log = uitextarea(gl_sol, 'Editable', 'off', 'FontName', 'Consolas', 'FontSize', 10, ...
        'Value', {'Iter   F-count           f(x)   Feasibility   Optimality        Step'});

    gl_res = uigridlayout(gl_res_root, [1, 1]);
    gl_res.Layout.Row = 2; gl_res.Layout.Column = 1;
    gl_res.Padding = [2 2 2 2];
    uilabel(gl_res, 'Text', 'Kattints a "▶ Optimalizálás indítása" gombra az eredmények megjelenítéséhez.', ...
        'HorizontalAlignment', 'center', 'FontSize', 14, 'FontColor', [0.45 0.45 0.50]);

    % --- Esemenykezelok ---
    dd_pts.ValueChangedFcn        = @(~, ~) reload_points_from_files();
    dd_rk.ValueChangedFcn         = @(~, ~) reload_points_from_files();
    dd_arb.ValueChangedFcn        = @(~, ~) reload_points_from_files();
    dd_stage.ValueChangedFcn      = @(~, ~) on_stage_changed();
    tbl_pts.CellEditCallback      = @(~, evt) on_points_edited(evt);
    dd_init_curve.ValueChangedFcn = @(~, ~) update_init_curve_preview();
    btn_ref_pts.ButtonPushedFcn   = @(~, ~) on_refresh_points_clicked();
    btn_save_pts.ButtonPushedFcn  = @(~, ~) save_points_excel();

    dd_tgt.ValueChangedFcn        = @(~, ~) reload_targets_from_file();
    dd_tgt_edit.ValueChangedFcn   = @(~, ~) populate_target_table();
    dd_tgt_p1.ValueChangedFcn     = @(~, ~) update_target_plots();
    dd_tgt_p2.ValueChangedFcn     = @(~, ~) update_target_plots();
    tbl_tgt.CellEditCallback      = @(~, evt) on_target_edited(evt);
    tbl_tgt.CellSelectionCallback = @(~, evt) set_sel_tgt_rows(evt);
    btn_off_m.ButtonPushedFcn     = @(~, ~) shift_target_curve(-1);
    btn_off_p.ButtonPushedFcn     = @(~, ~) shift_target_curve(+1);
    btn_slp_m.ButtonPushedFcn     = @(~, ~) tilt_target_curve(-1);
    btn_slp_p.ButtonPushedFcn     = @(~, ~) tilt_target_curve(+1);
    btn_lin_apply.ButtonPushedFcn = @(~, ~) apply_linear_target();
    btn_flip_sgn.ButtonPushedFcn  = @(~, ~) flip_target_sign();
    btn_row_m.ButtonPushedFcn     = @(~, ~) nudge_selected_rows(-1);
    btn_row_p.ButtonPushedFcn     = @(~, ~) nudge_selected_rows(+1);
    btn_ref_tgt.ButtonPushedFcn   = @(~, ~) on_refresh_targets_clicked();
    btn_save_tgt.ButtonPushedFcn  = @(~, ~) save_targets_excel();

    for ti = 1:numel(tbl_set_list)
        tbl_set_list(ti).CellEditCallback      = @(src, ~) on_settings_edited(src);
        tbl_set_list(ti).CellSelectionCallback = @(src, evt) on_settings_selected(src, evt);
    end
    btn_reset_set.ButtonPushedFcn = @(~, ~) reset_settings();

    % --- Kezdeti betoltes ---
    refresh_file_lists();
    reload_points_from_files();
    on_stage_changed();

    % --- Publikus API a host szamara (beagyazott fuggvenyek -> elo allapot!) ---
    api.run_optimization    = @run_optimization;
    api.load_result         = @load_result_into_tab;
    api.get_state           = @get_live_state;
    api.refresh_files       = @on_refresh_points_clicked;
    api.update_stage_points = @update_stage_points_fn;

    function st = get_live_state()
        sync_all_settings_from_tables();
        st = state;
    end

    function update_stage_points_fn(stage_nm, new_tbl)
        switch stage_nm
            case 'Linkage', state.pts_tbl = new_tbl;
            case 'Rocker',  state.rk_tbl  = new_tbl;
            case 'ARB',     state.arb_tbl = new_tbl;
        end
        populate_points_table();
        update_points_preview();
    end

    function on_refresh_points_clicked()
        refresh_file_lists();
        reload_points_from_files();
        reload_targets_from_file();
        drawnow;
        status_cb(sprintf('Excel fájlok frissítve (%s).', datestr(now, 'HH:MM:SS')), [0.15 0.55 0.25]); %#ok<TNOW1,DATST>
    end

    function on_refresh_targets_clicked()
        refresh_target_file_list();
        reload_targets_from_file();
        drawnow;
        status_cb(sprintf('Célgörbe Excel frissítve (%s).', datestr(now, 'HH:MM:SS')), [0.15 0.55 0.25]); %#ok<TNOW1,DATST>
    end

    function refresh_file_lists()
        prev_pts = dd_pts.Value; prev_rk = dd_rk.Value; prev_arb = dd_arb.Value;
        pts_list = opt_list_input_files(p.points_dir, state.case_name);
        rk_list  = opt_list_input_files(p.rocker_dir, state.case_name);
        arb_list = opt_list_input_files(p.arb_dir,    state.case_name);
        dd_pts.Items = [{'-'}; pts_list(:)]';
        dd_rk.Items  = [{'-'}; rk_list(:)]';
        dd_arb.Items = [{'-'}; arb_list(:)]';
        if any(strcmp(dd_pts.Items, prev_pts)) && ~strcmp(prev_pts, '-')
            dd_pts.Value = prev_pts;
        elseif ~isempty(pts_list)
            dd_pts.Value = pts_list{1};
        end
        if any(strcmp(dd_rk.Items, prev_rk)) && ~strcmp(prev_rk, '-')
            dd_rk.Value = prev_rk;
        elseif ~isempty(rk_list)
            dd_rk.Value = rk_list{1};
        end
        if any(strcmp(dd_arb.Items, prev_arb)) && ~strcmp(prev_arb, '-')
            dd_arb.Value = prev_arb;
        elseif ~isempty(arb_list)
            dd_arb.Value = arb_list{1};
        end
        refresh_target_file_list();
    end

    function refresh_target_file_list()
        prev_t = dd_tgt.Value;
        switch state.stage
            case 'Linkage', pfx = [state.case_name '_Targets'];
            case 'Rocker',  pfx = [state.case_name '_Rocker_Targets'];
            case 'ARB',     pfx = [state.case_name '_ARB_Targets'];
        end
        t_list = opt_list_input_files(p.targets_dir, pfx);
        if isempty(t_list)
            dd_tgt.Items = {'-'}; dd_tgt.Value = '-';
        else
            dd_tgt.Items = t_list;
            if any(strcmp(t_list, prev_t))
                dd_tgt.Value = prev_t;
            else
                dd_tgt.Value = t_list{1};
            end
        end
    end

    function on_stage_changed()
        v = dd_stage.Value;
        if contains(v, 'Rocker')
            state.stage = 'Rocker';
            tg_set.SelectedTab = set_tabs(2);
        elseif contains(v, 'ARB')
            state.stage = 'ARB';
            tg_set.SelectedTab = set_tabs(3);
        else
            state.stage = 'Linkage';
            tg_set.SelectedTab = set_tabs(1);
        end
        refresh_target_file_list();
        reload_targets_from_file();
        check_dependencies();
    end

    function ok = check_dependencies()
        ok = true;
        if strcmp(state.stage, 'Rocker') && isempty(state.pts_tbl)
            ok = false;
            status_cb('Hiba: Rocker optimalizáláshoz előbb Rudazat (Points) pontok kellenek!', [0.75 0.15 0.15]);
        elseif strcmp(state.stage, 'Rocker') && isempty(state.rk_tbl)
            ok = false;
            status_cb('Hiba: Rocker optimalizáláshoz válassz Rocker Excelt is!', [0.75 0.15 0.15]);
        elseif strcmp(state.stage, 'ARB') && (isempty(state.pts_tbl) || isempty(state.rk_tbl) || isempty(state.arb_tbl))
            ok = false;
            status_cb('Hiba: ARB optimalizáláshoz Rudazat ÉS Rocker pontok is kellenek!', [0.75 0.15 0.15]);
        else
            status_cb(sprintf('Kész (%s | %s fázis).', state.case_name, state.stage), [0.15 0.35 0.55]);
        end
    end

    function reload_points_from_files()
        state.pts_tbl = []; state.rk_tbl = []; state.arb_tbl = [];
        err_msg = '';
        if ~strcmp(dd_pts.Value, '-')
            try
                state.pts_tbl = opt_read_points(fullfile(p.points_dir, dd_pts.Value), 'Points', state.model_type);
            catch ME
                err_msg = ME.message;
            end
        end
        if ~strcmp(dd_rk.Value, '-')
            try
                state.rk_tbl = opt_read_points(fullfile(p.rocker_dir, dd_rk.Value), 'Rocker', state.model_type);
            catch ME
                if isempty(err_msg), err_msg = ME.message; end
            end
        end
        if ~strcmp(dd_arb.Value, '-')
            try
                state.arb_tbl = opt_read_points(fullfile(p.arb_dir, dd_arb.Value), 'ARB', state.model_type);
            catch ME
                if isempty(err_msg), err_msg = ME.message; end
            end
        end
        populate_points_table();
        update_points_preview();
        if ~isempty(err_msg)
            status_cb(['Excel betöltési hiba: ' err_msg], [0.75 0.15 0.15]);
        else
            check_dependencies();
        end
    end

    function populate_points_table()
        rows = {};
        if ~isempty(state.pts_tbl)
            for k = 1:height(state.pts_tbl)
                rows(end+1, :) = {'Points', state.pts_tbl.Name{k}, opt_fmt3(state.pts_tbl.X(k)), opt_fmt3(state.pts_tbl.Y(k)), opt_fmt3(state.pts_tbl.Z(k))}; %#ok<AGROW>
            end
        end
        if ~isempty(state.rk_tbl)
            for k = 1:height(state.rk_tbl)
                rows(end+1, :) = {'Rocker', state.rk_tbl.Name{k}, opt_fmt3(state.rk_tbl.X(k)), opt_fmt3(state.rk_tbl.Y(k)), opt_fmt3(state.rk_tbl.Z(k))}; %#ok<AGROW>
            end
        end
        if ~isempty(state.arb_tbl)
            for k = 1:height(state.arb_tbl)
                rows(end+1, :) = {'ARB', state.arb_tbl.Name{k}, opt_fmt3(state.arb_tbl.X(k)), opt_fmt3(state.arb_tbl.Y(k)), opt_fmt3(state.arb_tbl.Z(k))}; %#ok<AGROW>
            end
        end
        tbl_pts.Data = rows;
    end

    function on_points_edited(evt)
        r = evt.Indices(1); c = evt.Indices(2);
        val = opt_parse_num(evt.NewData);
        if ~isfinite(val)
            populate_points_table();
            return;
        end
        tbl_pts.Data{r, c} = opt_fmt3(val);
        src_name = tbl_pts.Data{r, 1};
        pt_name  = tbl_pts.Data{r, 2};
        col_xyz  = {'X', 'Y', 'Z'};
        fld = col_xyz{c - 2};
        switch src_name
            case 'Points'
                idx = find(strcmp(state.pts_tbl.Name, pt_name), 1);
                if ~isempty(idx), state.pts_tbl.(fld)(idx) = val; end
            case 'Rocker'
                idx = find(strcmp(state.rk_tbl.Name, pt_name), 1);
                if ~isempty(idx), state.rk_tbl.(fld)(idx) = val; end
            case 'ARB'
                idx = find(strcmp(state.arb_tbl.Name, pt_name), 1);
                if ~isempty(idx), state.arb_tbl.(fld)(idx) = val; end
        end
        update_points_preview();
    end

    function update_points_preview()
        if isempty(state.pts_tbl), return; end
        try
            [C, K, WC, rk_pts, arb_pts] = opt_points_table_to_CK(state.model_type, state.pts_tbl, state.rk_tbl, state.arb_tbl);
            opts_fs = optimoptions('fsolve', 'Display', 'off', 'MaxIterations', 100, 'Algorithm', 'levenberg-marquardt');
            st0 = opt_eval_state(state.model_type, C, K, WC, 0, 0, 0, state.settings, opts_fs, 0);
            rkL = []; rkR = []; arb_st = [];
            u = opt_math_utils();
            if ~isempty(rk_pts)
                rkL = struct('A', rk_pts.RockerAxis, 'C', rk_pts.RockerCenter, ...
                    'P9', rk_pts.PushrodRocker, 'P10', rk_pts.PushrodUpright, ...
                    'P13', rk_pts.DamperRocker, 'P14', rk_pts.DamperChassis);
                rkR = struct('A', u.mirror_y(rk_pts.RockerAxis), 'C', u.mirror_y(rk_pts.RockerCenter), ...
                    'P9', u.mirror_y(rk_pts.PushrodRocker), 'P10', u.mirror_y(rk_pts.PushrodUpright), ...
                    'P13', u.mirror_y(rk_pts.DamperRocker), 'P14', u.mirror_y(rk_pts.DamperChassis));
            end
            if ~isempty(arb_pts)
                arb_st = struct('DL', arb_pts.ARBDroplinkRocker, 'BL', arb_pts.ARBDroplinkBlade, ...
                    'TL', arb_pts.ARBBladeTorsionBar, ...
                    'DR', u.mirror_y(arb_pts.ARBDroplinkRocker), ...
                    'BR', u.mirror_y(arb_pts.ARBDroplinkBlade), ...
                    'TR', u.mirror_y(arb_pts.ARBBladeTorsionBar));
            end
            rc_pt = [st0.CP(1), 0, st0.rc_z];
            vis_prev = struct('show_cp',       logical(chk_prev_cp.Value), ...
                              'show_rc',       logical(chk_prev_rc.Value), ...
                              'show_front_ic', logical(chk_prev_fic.Value), ...
                              'show_side_ic',  logical(chk_prev_sic.Value), ...
                              'show_coords',   logical(chk_prev_crd.Value));
            opt_draw_3d(ax_pt3d, st0, [], rkL, rkR, arb_st, rc_pt, state.model_type, state.settings, 'Kezdeti tengely (3D)', vis_prev);
            update_init_curve_preview();
        catch
        end
    end

    function update_init_curve_preview()
        if isempty(state.pts_tbl), return; end
        try
            [C, K, WC, rk_pts, arb_pts] = opt_points_table_to_CK(state.model_type, state.pts_tbl, state.rk_tbl, state.arb_tbl);
            res0 = opt_sweep_kinematics(state.model_type, C, K, WC, rk_pts, arb_pts, state.settings, -30:5:30, -30:10:30, -2:1:2);
            cla(ax_pt_curve); hold(ax_pt_curve, 'on'); grid(ax_pt_curve, 'on');
            cn = dd_init_curve.Value;
            switch cn
                case 'Camber (Heave)',      plot(ax_pt_curve, res0.dz, res0.Camber, 'b-o', 'LineWidth', 1.5);
                case 'Toe (Heave)',         plot(ax_pt_curve, res0.dz, res0.Toe, 'b-o', 'LineWidth', 1.5);
                case 'Roll Center Z (Heave)', plot(ax_pt_curve, res0.dz, res0.RC_Z, 'b-o', 'LineWidth', 1.5);
                case 'Rocker Motion Ratio', plot(ax_pt_curve, res0.dz, res0.MR, 'b-o', 'LineWidth', 1.5);
                case 'ARB Motion Ratio',    plot(ax_pt_curve, res0.dz, res0.ARB_MR, 'b-o', 'LineWidth', 1.5);
            end
            title(ax_pt_curve, ['Kezdeti: ' cn], 'FontSize', 11);
            xlabel(ax_pt_curve, 'Rugóút Z [mm]');
        catch
        end
    end

    function save_points_excel()
        saved = '';
        if strcmp(state.stage, 'Linkage') && ~isempty(state.pts_tbl)
            saved = opt_write_points_excel(p.points_dir, [state.case_name '_Points'], state.pts_tbl, true);
            pts_list = opt_list_input_files(p.points_dir, state.case_name);
            dd_pts.Items = [{'-'}; pts_list(:)]';
            [~, fn, ex] = fileparts(saved); dd_pts.Value = [fn ex];
        elseif strcmp(state.stage, 'Rocker') && ~isempty(state.rk_tbl)
            saved = opt_write_points_excel(p.rocker_dir, [state.case_name '_Rocker'], state.rk_tbl, true);
            rk_list = opt_list_input_files(p.rocker_dir, state.case_name);
            dd_rk.Items = [{'-'}; rk_list(:)]';
            [~, fn, ex] = fileparts(saved); dd_rk.Value = [fn ex];
        elseif strcmp(state.stage, 'ARB') && ~isempty(state.arb_tbl)
            saved = opt_write_points_excel(p.arb_dir, [state.case_name '_ARB'], state.arb_tbl, true);
            arb_list = opt_list_input_files(p.arb_dir, state.case_name);
            dd_arb.Items = [{'-'}; arb_list(:)]';
            [~, fn, ex] = fileparts(saved); dd_arb.Value = [fn ex];
        end
        if ~isempty(saved)
            [~, fn, ex] = fileparts(saved);
            status_cb(['Új pont Excel mentve: ' fn ex], [0.15 0.55 0.25]);
        end
    end

    function reload_targets_from_file()
        fp = '';
        if ~strcmp(dd_tgt.Value, '-')
            fp = fullfile(p.targets_dir, dd_tgt.Value);
        end
        prev_edit = dd_tgt_edit.Value;
        prev_p1   = dd_tgt_p1.Value;
        prev_p2   = dd_tgt_p2.Value;
        try
            state.tgt = opt_read_targets(fp, state.stage, state.axle_pos);
        catch ME
            status_cb(['Célgörbe betöltési hiba: ' ME.message], [0.75 0.15 0.15]);
            return;
        end
        nms = state.tgt.curve_names;
        dd_tgt_edit.Items = nms;
        if any(strcmp(nms, prev_edit)), dd_tgt_edit.Value = prev_edit; else, dd_tgt_edit.Value = nms{1}; end
        dd_tgt_p1.Items = nms;
        if any(strcmp(nms, prev_p1)), dd_tgt_p1.Value = prev_p1; else, dd_tgt_p1.Value = nms{1}; end
        if numel(nms) >= 2
            dd_tgt_p2.Items = nms;
            if any(strcmp(nms, prev_p2)), dd_tgt_p2.Value = prev_p2; else, dd_tgt_p2.Value = nms{2}; end
            dd_tgt_p2.Visible = 'on'; ax_tgt2.Visible = 'on';
        else
            dd_tgt_p2.Items = nms; dd_tgt_p2.Value = nms{1};
            dd_tgt_p2.Visible = 'off';
        end
        populate_target_table();
        update_target_plots();
    end

    function populate_target_table()
        nm = dd_tgt_edit.Value;
        if isempty(state.tgt) || ~isfield(state.tgt.curves, nm), return; end
        c = state.tgt.curves.(nm);
        tbl_tgt.Data = [opt_fmt3(c.x(:)), opt_fmt3(c.y(:))];
        sync_target_shaper_fields(c);
    end

    function sync_target_shaper_fields(c)
        if numel(c.x) < 2, return; end
        p_lin = polyfit(c.x(:), c.y(:), 1);
        edt_tslp.Value = round(p_lin(1), 5);
        edt_ty0.Value  = round(interp1(c.x(:), c.y(:), 0, 'linear', 'extrap'), 4);
        lbl_tinfo.Text = sprintf('Y(0)=%.3f | Mered.=%.3f | Végpontok: [%.3f .. %.3f]', ...
            edt_ty0.Value, p_lin(1), c.y(1), c.y(end));
    end

    function set_sel_tgt_rows(evt)
        if isempty(evt.Indices), sel_tgt_rows = []; else, sel_tgt_rows = unique(evt.Indices(:, 1)); end
    end

    function shift_target_curve(sgn)
        nm = dd_tgt_edit.Value;
        if isempty(state.tgt) || ~isfield(state.tgt.curves, nm), return; end
        step = edt_tstep.Value;
        state.tgt.curves.(nm).y = state.tgt.curves.(nm).y + sgn * step;
        populate_target_table();
        update_target_plots();
    end

    function tilt_target_curve(sgn)
        nm = dd_tgt_edit.Value;
        if isempty(state.tgt) || ~isfield(state.tgt.curves, nm), return; end
        c = state.tgt.curves.(nm);
        step = edt_tstep.Value;
        xmax = max(abs(c.x));
        if xmax < 1e-9, return; end
        % Vegpontokban +-step meredekseg-valtozas X=0 korul billentve (gorbuletet megtartja)
        state.tgt.curves.(nm).y = c.y + sgn * step * (c.x / xmax);
        populate_target_table();
        update_target_plots();
    end

    function apply_linear_target()
        nm = dd_tgt_edit.Value;
        if isempty(state.tgt) || ~isfield(state.tgt.curves, nm), return; end
        c = state.tgt.curves.(nm);
        state.tgt.curves.(nm).y = edt_ty0.Value + edt_tslp.Value * c.x;
        populate_target_table();
        update_target_plots();
    end

    function flip_target_sign()
        nm = dd_tgt_edit.Value;
        if isempty(state.tgt) || ~isfield(state.tgt.curves, nm), return; end
        state.tgt.curves.(nm).y = -state.tgt.curves.(nm).y;
        populate_target_table();
        update_target_plots();
    end

    function nudge_selected_rows(sgn)
        nm = dd_tgt_edit.Value;
        if isempty(state.tgt) || ~isfield(state.tgt.curves, nm) || isempty(sel_tgt_rows), return; end
        step = edt_tstep.Value;
        n = numel(state.tgt.curves.(nm).y);
        rows = sel_tgt_rows(sel_tgt_rows >= 1 & sel_tgt_rows <= n);
        if isempty(rows), return; end
        state.tgt.curves.(nm).y(rows) = state.tgt.curves.(nm).y(rows) + sgn * step;
        populate_target_table();
        update_target_plots();
    end

    function on_target_edited(evt)
        r = evt.Indices(1);
        val = opt_parse_num(evt.NewData);
        if ~isfinite(val)
            populate_target_table();
            return;
        end
        tbl_tgt.Data{r, 2} = opt_fmt3(val);
        nm = dd_tgt_edit.Value;
        state.tgt.curves.(nm).y(r) = val;
        sync_target_shaper_fields(state.tgt.curves.(nm));
        update_target_plots();
    end

    function update_target_plots()
        draw_tgt_ax(ax_tgt1, dd_tgt_p1.Value);
        if strcmp(dd_tgt_p2.Visible, 'on')
            draw_tgt_ax(ax_tgt2, dd_tgt_p2.Value);
        else
            cla(ax_tgt2);
        end
    end

    function draw_tgt_ax(ax, nm)
        cla(ax); grid(ax, 'on'); hold(ax, 'on');
        if isempty(state.tgt) || ~isfield(state.tgt.curves, nm), return; end
        c = state.tgt.curves.(nm);
        xq = linspace(c.x(1), c.x(end), 101);
        yq = interp1(c.x, c.y, xq, 'pchip');
        plot(ax, xq, yq, 'r-', 'LineWidth', 1.8);
        plot(ax, c.x, c.y, 'ko', 'MarkerFaceColor', 'k', 'MarkerSize', 5);
        xlabel(ax, c.xlabel); ylabel(ax, c.ylabel);
        title(ax, ['Célgörbe: ' nm], 'FontWeight', 'bold');
    end

    function save_targets_excel()
        switch state.stage
            case 'Linkage', bname = [state.case_name '_Targets'];
            case 'Rocker',  bname = [state.case_name '_Rocker_Targets'];
            case 'ARB',     bname = [state.case_name '_ARB_Targets'];
        end
        saved = opt_write_targets_excel(p.targets_dir, bname, state.tgt, true);
        refresh_target_file_list();
        [~, fn, ex] = fileparts(saved);
        dd_tgt.Value = [fn ex];
        status_cb(['Új célgörbe Excel mentve: ' fn ex], [0.15 0.55 0.25]);
    end

    function sync_all_settings_from_tables()
        for ti = 1:numel(tbl_set_list)
            state.settings = opt_settings_metadata(state.settings, tbl_set_list(ti).Data);
        end
    end

    function populate_all_settings_tables()
        for ti = 1:numel(tbl_set_list)
            [~, t_rows] = opt_settings_metadata(state.settings, [], set_topics{ti, 1});
            tbl_set_list(ti).Data = t_rows;
        end
    end

    function on_settings_edited(src_tbl)
        state.settings = opt_settings_metadata(state.settings, src_tbl.Data);
    end

    function on_settings_selected(src_tbl, evt)
        if isempty(evt.Indices), return; end
        r = evt.Indices(1);
        if strcmp(src_tbl.Data{r, 1}, 'PointBounds')
            is_dk = false;
            try
                fig_anc = ancestor(src_tbl, 'figure');
                if ~isempty(fig_anc) && isprop(fig_anc, 'Theme') && strcmpi(fig_anc.Theme.BaseColorStyle, 'dark')
                    is_dk = true;
                end
            catch
            end
            [pb_new, ok_pb] = opt_edit_bounds_dialog(state.settings.PointBounds, state.model_type, is_dk);
            if ok_pb
                state.settings.PointBounds = pb_new;
                populate_all_settings_tables();
                status_cb('Egyedi pont határok (Boundary) frissítve.', [0.15 0.55 0.25]);
            end
        end
    end

    function reset_settings()
        state.settings = opt_default_settings(state.model_type, state.axle_pos);
        populate_all_settings_tables();
        status_cb('Beállítások visszaállítva az alapértelmezettre.', [0.15 0.35 0.55]);
    end

    function on_solver_progress(info)
        lbl_solver_live.Text = sprintf('Iter: %d | F-count: %d | Cost: %.3f | Feasibility: %.3e | Optimality: %.3e | Step: %.3e', ...
            info.iteration, info.funccount, info.fval, info.constrviolation, info.firstorderopt, info.stepsize);
        lines = txt_solver_log.Value;
        lines{end+1, 1} = info.line;
        if numel(lines) > 200
            lines = [lines(1); lines(end-150:end)];
        end
        txt_solver_log.Value = lines;
        try, scroll(txt_solver_log, 'bottom'); catch, end
        status_cb(sprintf('Fut (%s): Iter %d | F-count %d | Cost %.3f | Feas %.2e', ...
            state.stage, info.iteration, info.funccount, info.fval, info.constrviolation), [0.80 0.45 0.05]);
    end

    function run_optimization(note_str)
        if ~check_dependencies(), return; end
        sync_all_settings_from_tables();
        txt_solver_log.Value = {'Iter   F-count           f(x)   Feasibility   Optimality        Step'};
        lbl_solver_live.Text = 'Indítás...';
        delete(gl_res.Children);
        uilabel(gl_res, 'Text', 'Optimalizálás folyamatban... A "■ Stop (eddigi eredmény)" gombbal bármikor megállítható.', ...
            'HorizontalAlignment', 'center', 'FontSize', 13, 'FontColor', [0.80 0.45 0.05]);
        parent_tg.SelectedTab = tab_res;
        status_cb(sprintf('Optimalizálás fut (%s | %s)...', state.case_name, state.stage), [0.80 0.45 0.05]);
        drawnow;

        switch state.stage
            case 'Linkage'
                out = opt_run_linkage(state.model_type, state.pts_tbl, state.tgt, state.settings, @on_solver_progress);
                out_base = [state.case_name '_Points'];
                state.pts_tbl = out.pts_opt_tbl;
            case 'Rocker'
                out = opt_run_rocker(state.model_type, state.pts_tbl, state.rk_tbl, state.tgt, state.settings, @on_solver_progress);
                out_base = [state.case_name '_Rocker'];
                state.rk_tbl = out.pts_opt_tbl;
            case 'ARB'
                out = opt_run_arb(state.model_type, state.pts_tbl, state.rk_tbl, state.arb_tbl, state.tgt, state.settings, @on_solver_progress);
                out_base = [state.case_name '_ARB'];
                state.arb_tbl = out.pts_opt_tbl;
        end

        out_excel = opt_write_points_excel(p.output, out_base, out.pts_opt_tbl, true);
        % .mat verziozott mentes a History fülhöz
        [~, fn, ~] = fileparts(out_excel);
        mat_path = fullfile(p.output, [fn '.mat']);
        tgt_snap = state.tgt;
        set_snap = state.settings;
        case_nm  = state.case_name; %#ok<NASGU>
        note     = note_str; %#ok<NASGU>
        save(mat_path, 'out', 'tgt_snap', 'set_snap', 'out_excel', 'case_nm', 'note');

        state.last_out   = out;
        state.last_excel = out_excel;

        populate_points_table();
        opt_results_panel(gl_res, out, state.tgt, state.settings, out_excel);
        parent_tg.SelectedTab = tab_res;
        if isfield(out, 'solver_meta') && out.solver_meta.stopped
            status_cb(sprintf('Leállítva (eddigi eredmény)! Cost = %.3f | Mentve: %s.xlsx', out.fval, fn), [0.18 0.45 0.78]);
        else
            status_cb(sprintf('Kész! Cost = %.3f | Mentve: %s.xlsx', out.fval, fn), [0.15 0.55 0.25]);
        end
    end

    function load_result_into_tab(mat_path)
        d = load(mat_path);
        opt_results_panel(gl_res, d.out, d.tgt_snap, d.set_snap, d.out_excel);
        parent_tg.SelectedTab = tab_res;
    end
end
