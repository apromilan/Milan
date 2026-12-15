function fig = opt_launch_gui(case_name, model_type, axle_pos, run_headless)
%OPT_LAUNCH_GUI Teljes oldalas optimalizalo ablak a 4 kulonallo scripthez.

    if nargin < 4, run_headless = false; end
    if run_headless
        p = opt_paths();
        pts = opt_read_points(fullfile(p.points_dir, [case_name '_Points.xlsx']), 'Points', model_type);
        tgt = opt_read_targets(fullfile(p.targets_dir, [case_name '_Targets.xlsx']), 'Linkage', axle_pos);
        st  = opt_default_settings(model_type, axle_pos);
        st.MaxFunEvals = 10;
        fig = opt_run_linkage(model_type, pts, tgt, st);
        return;
    end

    fig = uifigure('Name', sprintf('Optimalization — %s (%s | %s)', case_name, model_type, axle_pos), ...
        'WindowState', 'maximized');

    gl_root = uigridlayout(fig, [2, 1]);
    gl_root.RowHeight = {50, '1x'};
    gl_root.Padding = [6 6 6 6]; gl_root.RowSpacing = 6;

    % Felso vezerlosav
    pnl_top = uipanel(gl_root);
    pnl_top.Layout.Row = 1;
    gl_top = uigridlayout(pnl_top, [1, 8]);
    gl_top.ColumnWidth = {240, 95, 180, 185, 185, '1x', 75, 95};
    gl_top.Padding = [8 6 8 6]; gl_top.ColumnSpacing = 8;

    uilabel(gl_top, 'Text', sprintf('%s  [%s — %s]', case_name, model_type, axle_pos), ...
        'FontSize', 14, 'FontWeight', 'bold');
    uilabel(gl_top, 'Text', 'Megjegyzés:', 'FontSize', 12, 'HorizontalAlignment', 'right');
    edt_note = uieditfield(gl_top, 'text', 'Placeholder', 'pl. Verseny setup v1...', 'FontSize', 12);
    btn_run  = uibutton(gl_top, 'push', 'Text', '▶ Optimalizálás indítása', ...
        'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.16 0.58 0.28], 'FontColor', 'w');
    btn_stop = uibutton(gl_top, 'push', 'Text', '■ Stop (eddigi eredmény)', ...
        'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.78 0.20 0.20], 'FontColor', 'w');
    lbl_stat = uilabel(gl_top, 'Text', 'Kész.', 'FontSize', 12, 'FontWeight', 'bold');
    uilabel(gl_top, 'Text', 'Dark mode', 'FontSize', 12, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
    uiswitch(gl_top, 'slider', 'Items', {'Ki', 'Be'}, 'Value', 'Ki', ...
        'ValueChangedFcn', @(src, ~) opt_apply_theme(fig, strcmp(src.Value, 'Be')));

    tg = uitabgroup(gl_root);
    tg.Layout.Row = 2;

    function set_status(msg, col)
        lbl_stat.Text = msg;
        if nargin >= 2 && ~isempty(col), lbl_stat.FontColor = col; end
    end

    api = opt_workspace_panel(tg, case_name, model_type, axle_pos, @set_status);

    btn_run.ButtonPushedFcn  = @(~, ~) api.run_optimization(edt_note.Value);
    btn_stop.ButtonPushedFcn = @(~, ~) setappdata(0, 'OPT_STOP_FLAG', true);
end
