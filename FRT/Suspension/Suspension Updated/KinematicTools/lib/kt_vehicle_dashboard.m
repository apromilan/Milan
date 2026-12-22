function [fig, api] = kt_vehicle_dashboard(resF, resR, target_rolls, parent_container, opts)
%KT_VEHICLE_DASHBOARD Teljes, mozgathato auto: elso es hatso tengely egy ablakban
%   (vagy egy megadott szulo kontenerben, pl. Full_Vehicle GUI / Results_Viewer).
%   opts (opcionalis): wt, roll, steer, axle, angle, labels, wheel, tab  -> kezdo allapot
%   api.get_state()  : az aktualis allapot (ujraepites utani visszaallitashoz).

    if nargin < 5 || isempty(opts), opts = struct(); end
    if ~isfield(resF, 'L') || ~isfield(resR, 'L')
        error('kt:badVehicleRes', ['A Full Vehicle eredmény nem tartalmaz tengely-adatot (L/R oldal). ' ...
            'Futtasd újra a szimulációt.']);
    end
    target_rolls = target_rolls(:)';

    F = parse_axle(resF);
    R = parse_axle(resR);
    roll_colors = roll_palette(numel(target_rolls));

    fs_tab1  = 13;
    fs_plots = 14;
    fs_leg   = 11;

    if nargin < 4 || isempty(parent_container)
        fig = uifigure('Name', sprintf('Vehicle Kinematics Dashboard (Front: %s, Rear: %s)', resF.name, resR.name), ...
            'WindowState', 'maximized');
        host = fig;
    else
        fig = ancestor(parent_container, 'figure');
        host = parent_container;
    end

    gl_root = uigridlayout(host, [1, 1]);
    gl_root.Padding = [4 4 4 4];
    tg = uitabgroup(gl_root);
    tab1 = uitab(tg, 'Title', '1. Áttekintés & Geometria');
    tab2 = uitab(tg, 'Title', '2. Görbék (1–4)');
    tab3 = uitab(tg, 'Title', '3. Görbék (5–8)');
    tab4 = uitab(tg, 'Title', '4. Görbék (9–11 & Jelmagyarázat)');

    %% ==================== 1. FUL ====================
    g_t1 = uigridlayout(tab1, [1, 2]);
    g_t1.ColumnWidth = {'0.95x', '1.25x'};
    g_t1.Padding = [6 6 6 6]; g_t1.ColumnSpacing = 8;

    pnl_ctrl = uipanel(g_t1, 'Title', 'Szimulációs Paraméterek & Aktuális Értékek (Teljes autó + Tengelyek)', ...
        'FontWeight', 'bold', 'FontSize', fs_tab1);
    pnl_ctrl.Layout.Row = 1; pnl_ctrl.Layout.Column = 1;

    g_ctrl = uigridlayout(pnl_ctrl, [5, 1]);
    g_ctrl.RowHeight = {64, 64, 64, 28, '1x'};
    g_ctrl.Padding = [6 6 6 6]; g_ctrl.RowSpacing = 2;

    wt_lims    = safe_limits([F.wt; R.wt]);
    roll_lims  = safe_limits([F.roll; R.roll]);
    steer_lims = safe_limits([F.steer; R.steer]);
    [sld_wt,    edt_wt,    btn_wt]    = make_slider(g_ctrl, 1, 'Wheel Travel [mm]:', 'mm', wt_lims,    @set_wt_value,    unique([F.wt; R.wt]));
    [sld_roll,  edt_roll,  btn_roll]  = make_slider(g_ctrl, 2, 'Chassis Roll [°]:',  '°',  roll_lims,  @set_roll_value,  unique([F.roll; R.roll]));
    [sld_steer, edt_steer, btn_steer] = make_slider(g_ctrl, 3, 'Rack Travel [mm]:',  'mm', steer_lims, @set_steer_value, unique([F.steer; R.steer]));
    if numel(unique([F.roll; R.roll])) <= 1
        sld_roll.Enable = 'off'; edt_roll.Enable = 'off'; btn_roll.Enable = 'off';
    end
    if numel(unique([F.steer; R.steer])) <= 1
        sld_steer.Enable = 'off'; edt_steer.Enable = 'off'; btn_steer.Enable = 'off';
    end
    if numel(unique([F.wt; R.wt])) <= 1
        sld_wt.Enable = 'off'; edt_wt.Enable = 'off'; btn_wt.Enable = 'off';
    end

    plot_defs = {
        'camber',      'Camber [°]',              '1. Wheel Travel - Camber',                tab2, [1, 1];
        'toe',         'Toe [°]',                 '2. Wheel Travel - Toe',                   tab2, [1, 2];
        'caster',      'Caster [°]',              '3. Wheel Travel - Caster',                tab2, [2, 1];
        'kpi',         'Kingpin Angle [°]',       '4. Wheel Travel - Kingpin Angle',         tab2, [2, 2];
        'scrub',       'Scrub Radius [mm]',       '5. Wheel Travel - Scrub Radius',          tab3, [1, 1];
        'trail',       'Mechanical Trail [mm]',   '6. Wheel Travel - Mechanical Trail',      tab3, [1, 2];
        'half_track',  'Half Track [mm]',         '7. Wheel Travel - Half Track',            tab3, [2, 1];
        'damper_mr',   'Damper MR [-]',           '8. Wheel Travel - Damper Motion Ratio',   tab3, [2, 2];
        'droplink_mr', 'Droplink MR [-]',         '9. Wheel Travel - Droplink Motion Ratio', tab4, [1, 1];
        'damper_len',  'Damper Length [mm]',      '10. Wheel Travel - Damper Length',        tab4, [1, 2];
        'rc_height',   'Roll Center Height [mm]', '11. Wheel Travel - Roll Center Height',   tab4, [2, 1];
    };
    nPlot = size(plot_defs, 1);
    fv_names = {
        'Front roll center [mm]';
        'Rear roll center [mm]';
        'Left pitch center [mm]';
        'Right pitch center [mm]';
        'Turn radius [m]';
        'Ackermann percentage [%]';
        'Front track [mm]';
        'Rear track [mm]';
        'Left wheelbase [mm]';
        'Right wheelbase [mm]';
        'Left steering ratio [-]';
        'Right steering ratio [-]';
        'Average steering ratio [-]';
        'Center of gravity [mm]'};
    nFV = numel(fv_names);
    param_names = cell(nFV + nPlot, 1);
    for k = 1:nFV
        param_names{k} = fv_names{k};
    end
    for p = 1:nPlot
        param_names{nFV + p} = sprintf('%d. %s', p, plot_defs{p, 2});
    end
    gl_ack = uigridlayout(g_ctrl, [1, 2]);
    gl_ack.Layout.Row = 4; gl_ack.Layout.Column = 1;
    gl_ack.ColumnWidth = {120, '1x'};
    gl_ack.Padding = [0 0 0 0]; gl_ack.ColumnSpacing = 6;
    uilabel(gl_ack, 'Text', 'Ackermann mód:', 'FontWeight', 'bold', 'FontSize', 12);
    ack_mode_items = {'Előjeles (Milliken)', 'OptimumKinematics'};
    dd_ack_mode = uidropdown(gl_ack, 'Items', ack_mode_items, ...
        'Value', pick(opts, 'ack_mode', ack_mode_items{1}, ack_mode_items), 'FontSize', 12, ...
        'ValueChangedFcn', @(~, ~) update_overview_only());

    tbl_vals = uitable(g_ctrl, ...
        'ColumnName', {'Paraméter', 'Front / Teljes autó', 'Rear'}, 'ColumnWidth', {'5x', '5x', '3x'}, ...
        'RowName', {}, 'FontSize', 12, 'Data', [param_names, cell(nFV + nPlot, 2)]);
    tbl_vals.Layout.Row = 5; tbl_vals.Layout.Column = 1;

    pnl_vis = uipanel(g_t1, 'Title', 'Felfüggesztés Nézet', ...
        'FontWeight', 'bold', 'FontSize', fs_tab1);
    pnl_vis.Layout.Row = 1; pnl_vis.Layout.Column = 2;

    gl_vis = uigridlayout(pnl_vis, [2, 1]);
    gl_vis.RowHeight = {42, '1x'};
    gl_vis.Padding = [8 8 8 8];
    gl_vis.RowSpacing = 6;

    gl_bar = uigridlayout(gl_vis, [1, 11]);
    gl_bar.Layout.Row = 1; gl_bar.Layout.Column = 1;
    gl_bar.ColumnWidth = {52, 150, 44, 130, 68, 60, 46, 46, 74, 70, 96};
    gl_bar.Padding = [0 0 0 0]; gl_bar.ColumnSpacing = 4;

    axle_items  = {'Mindkettő (Front + Rear)', 'Első tengely', 'Hátsó tengely'};
    angle_items = {'3D Izometrikus', 'Elölnézet (Y-Z)', 'Oldalnézet (X-Z)', 'Felülnézet (X-Y)'};
    uilabel(gl_bar, 'Text', 'Tengely:', 'FontWeight', 'bold', 'FontSize', 12);
    dd_axle = uidropdown(gl_bar, 'Items', axle_items, ...
        'Value', pick(opts, 'axle', axle_items{1}, axle_items), 'FontSize', 12, ...
        'ValueChangedFcn', @(~, ~) on_view_changed());
    uilabel(gl_bar, 'Text', 'Nézet:', 'FontWeight', 'bold', 'FontSize', 12);
    dd_angle = uidropdown(gl_bar, 'Items', angle_items, ...
        'Value', pick(opts, 'angle', angle_items{1}, angle_items), 'FontSize', 12, ...
        'ValueChangedFcn', @(~, ~) on_view_changed());
    chk_labels = uicheckbox(gl_bar, 'Text', 'Címkék', 'Value', pick_bool(opts, 'labels', true), ...
        'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_overview_only());
    chk_wheel = uicheckbox(gl_bar, 'Text', 'Kerék', 'Value', pick_bool(opts, 'wheel', true), ...
        'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_overview_only());
    chk_cp = uicheckbox(gl_bar, 'Text', 'CP', 'Value', pick_bool(opts, 'cp', false), ...
        'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_overview_only());
    chk_rc = uicheckbox(gl_bar, 'Text', 'RC', 'Value', pick_bool(opts, 'rc', false), ...
        'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_overview_only());
    chk_fic = uicheckbox(gl_bar, 'Text', 'Front IC', 'Value', pick_bool(opts, 'front_ic', false), ...
        'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_overview_only());
    chk_sic = uicheckbox(gl_bar, 'Text', 'Side IC', 'Value', pick_bool(opts, 'side_ic', false), ...
        'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_overview_only());
    chk_pc = uicheckbox(gl_bar, 'Text', 'Pitch Center', 'Value', pick_bool(opts, 'pitch_center', false), ...
        'FontSize', 11, 'ValueChangedFcn', @(~, ~) update_overview_only());

    [lim_x, lim_y, lim_z] = vehicle_limits(F, R);
    ax_selected = make_view_axes(gl_vis, 2, fs_tab1);
    kt_setup_3d_view(ax_selected, [120, 22]);
    sc_sel = kt_scene(ax_selected);

    % Statikus CG pozicio (tengelytav kozepen, Y=0, Z=cg_height)
    stF0 = interpolated_state(F, 0, 0, 0);
    stR0 = interpolated_state(R, 0, 0, 0);
    cg_static = [0.5 * (mean([stF0.cpL(1), stF0.cpR(1)]) + mean([stR0.cpL(1), stR0.cpR(1)])), 0, F.st.cg_height];

    %% ==================== 2-4. FUL ====================
    gl = struct();
    gl.t2 = make_grid(tab2); gl.t3 = make_grid(tab3); gl.t4 = make_grid(tab4);
    nT = numel(target_rolls);
    [~, zero_r_idx] = min(abs(target_rolls));
    front_lines = gobjects(nPlot, nT);
    rear_lines  = gobjects(nPlot, nT);
    for p = 1:nPlot
        fname = plot_defs{p, 1};
        if plot_defs{p, 4} == tab2, g = gl.t2; elseif plot_defs{p, 4} == tab3, g = gl.t3; else, g = gl.t4; end
        cell_gl = uigridlayout(g, [2, 1]);
        cell_gl.Layout.Row = plot_defs{p, 5}(1);
        cell_gl.Layout.Column = plot_defs{p, 5}(2);
        cell_gl.RowHeight = {24, '1x'};
        cell_gl.Padding = [0 0 0 0]; cell_gl.RowSpacing = 2;

        % Gorbenkenti valaszthato doles (Roll) kapcsolok: alapbol csak 0° van bekapcsolva
        rb = uigridlayout(cell_gl, [1, nT + 1]);
        rb.Layout.Row = 1; rb.Layout.Column = 1;
        rb.ColumnWidth = [{46}, repmat({'1x'}, 1, nT)];
        rb.Padding = [2 0 2 0]; rb.ColumnSpacing = 2;
        uilabel(rb, 'Text', 'Roll:', 'FontSize', 10, 'FontWeight', 'bold');

        ax = uiaxes(cell_gl);
        ax.Layout.Row = 2; ax.Layout.Column = 1;
        ax.FontSize = fs_plots;
        hold(ax, 'on'); grid(ax, 'on'); box(ax, 'on');
        title(ax, plot_defs{p, 3}, 'FontSize', fs_plots);
        xlabel(ax, 'Wheel Travel [mm]', 'FontSize', fs_plots);
        ylabel(ax, plot_defs{p, 2}, 'FontSize', fs_plots);
        for r_idx = 1:nT
            r_val = target_rolls(r_idx);
            is_def = (r_idx == zero_r_idx);
            vis_str = 'off'; if is_def, vis_str = 'on'; end
            lw = 1.6; if r_val == 0, lw = 2.6; end
            col = roll_colors(r_idx, :);
            front_lines(p, r_idx) = plot(ax, F.wt, get_curve_vs_wt(F, fname, 0, r_val), '-',  ...
                'Color', col, 'LineWidth', lw, 'Visible', vis_str);
            rear_lines(p, r_idx)  = plot(ax, R.wt, get_curve_vs_wt(R, fname, 0, r_val), '--', ...
                'Color', col, 'LineWidth', lw, 'Visible', vis_str);
            if r_val == 0
                r_lbl = '0°';
            elseif abs(r_val - round(r_val)) < 1e-9
                r_lbl = sprintf('%+.0f°', r_val);
            else
                r_lbl = sprintf('%+g°', r_val);
            end
            uicheckbox(rb, 'Text', r_lbl, 'Value', is_def, ...
                'FontSize', 10, 'FontWeight', 'bold', 'FontColor', col, ...
                'ValueChangedFcn', @(src, ~) toggle_roll_curve(p, r_idx, src.Value));
        end
    end

    function toggle_roll_curve(p_i, r_i, val)
        v = 'off'; if val, v = 'on'; end
        front_lines(p_i, r_i).Visible = v;
        rear_lines(p_i, r_i).Visible  = v;
    end

    ax_leg = uiaxes(gl.t4);
    ax_leg.Layout.Row = 2; ax_leg.Layout.Column = 2;
    ax_leg.Visible = 'off';
    ax_leg.FontSize = fs_leg;
    hold(ax_leg, 'on');
    leg_h = gobjects(nT + 2, 1);
    leg_l = cell(nT + 2, 1);
    leg_h(1) = plot(ax_leg, NaN, NaN, '-',  'Color', [0.5 0.5 0.5], 'LineWidth', 2.4); leg_l{1} = 'Első tengely - Folytonos';
    leg_h(2) = plot(ax_leg, NaN, NaN, '--', 'Color', [0.5 0.5 0.5], 'LineWidth', 2.4); leg_l{2} = 'Hátsó tengely - Szaggatott';
    for r_idx = 1:nT
        r_val = target_rolls(r_idx);
        lw = 1.8; if r_val == 0, lw = 2.8; end
        leg_h(r_idx + 2) = plot(ax_leg, NaN, NaN, '-', 'Color', roll_colors(r_idx, :), 'LineWidth', lw);
        if r_val == 0
            leg_l{r_idx + 2} = sprintf('Roll: %+.3f° (Alap)', r_val);
        else
            leg_l{r_idx + 2} = sprintf('Roll: %+.3f°', r_val);
        end
    end
    lgd = legend(ax_leg, leg_h, leg_l, 'Location', 'west', 'FontSize', fs_leg, 'NumColumns', 1, 'Box', 'on');
    title(lgd, 'Jelmagyarázat', 'FontSize', fs_leg);

    sld_wt.ValueChangingFcn    = @(~, evt) sync_and_preview(evt.Value, sld_roll.Value, sld_steer.Value, false);
    sld_roll.ValueChangingFcn  = @(~, evt) sync_and_preview(sld_wt.Value, evt.Value, sld_steer.Value, false);
    sld_steer.ValueChangingFcn = @(~, evt) sync_and_preview(sld_wt.Value, sld_roll.Value, evt.Value, true);

    % Kezdo allapot (ujraepites utan visszaallitva)
    sld_wt.Value    = clamp(pick_num(opts, 'wt', 0),    sld_wt.Limits);
    sld_roll.Value  = clamp(pick_num(opts, 'roll', 0),  sld_roll.Limits);
    sld_steer.Value = clamp(pick_num(opts, 'steer', 0), sld_steer.Limits);
    if isfield(opts, 'tab') && opts.tab >= 1 && opts.tab <= numel(tg.Children)
        tg.SelectedTab = tg.Children(opts.tab);
    end

    on_view_changed();
    if sld_steer.Value ~= 0, update_curves_for_steer(sld_steer.Value); end

    api.get_state = @get_state;

    function s = get_state()
        s = struct('wt', sld_wt.Value, 'roll', sld_roll.Value, 'steer', sld_steer.Value, ...
            'axle', dd_axle.Value, 'angle', dd_angle.Value, 'labels', chk_labels.Value, ...
            'wheel', chk_wheel.Value, 'cp', chk_cp.Value, 'rc', chk_rc.Value, ...
            'front_ic', chk_fic.Value, 'side_ic', chk_sic.Value, ...
            'pitch_center', chk_pc.Value, 'ack_mode', dd_ack_mode.Value, ...
            'tab', find(tg.Children == tg.SelectedTab, 1));
    end

    function [sld, edt, btn] = make_slider(parent_gl, row_i, label, unit, lims, setter, grid_vals)
        sub = uigridlayout(parent_gl, [2, 4]);
        sub.Layout.Row = row_i; sub.Layout.Column = 1;
        sub.RowHeight = {26, '1x'}; sub.ColumnWidth = {'1x', 80, 36, 34};
        sub.Padding = [0 0 12 0]; sub.RowSpacing = 2; sub.ColumnSpacing = 4;

        lbl = uilabel(sub, 'Text', label, 'FontWeight', 'bold', 'FontSize', fs_tab1);
        lbl.Layout.Row = 1; lbl.Layout.Column = 1;
        edt = uieditfield(sub, 'numeric', 'Value', 0, ...
            'FontSize', fs_tab1, 'HorizontalAlignment', 'right', 'ValueDisplayFormat', '%.3f', ...
            'ValueChangedFcn', @(src, ~) setter(src.Value));
        edt.Layout.Row = 1; edt.Layout.Column = 2;
        btn = uibutton(sub, 'push', 'Text', '0', ...
            'FontWeight', 'bold', 'FontSize', fs_tab1, 'ButtonPushedFcn', @(~, ~) setter(0));
        btn.Layout.Row = 1; btn.Layout.Column = 3;
        ul = uilabel(sub, 'Text', unit, 'FontWeight', 'bold', 'FontSize', fs_tab1);
        ul.Layout.Row = 1; ul.Layout.Column = 4;

        [tk, tl] = value_ticks(grid_vals, lims);
        sld = uislider(sub, 'Limits', lims, 'Value', 0, 'MajorTicks', tk, 'MajorTickLabels', tl, ...
            'MinorTicks', grid_vals(grid_vals >= lims(1) & grid_vals <= lims(2)), ...
            'FontSize', 11, 'ValueChangedFcn', @(src, ~) setter(src.Value));
        sld.BusyAction = 'cancel';
        sld.Interruptible = 'off';
        sld.Layout.Row = 2; sld.Layout.Column = [1 4];
    end

    function ax = make_view_axes(parent_gl, row, fs)
        ax = uiaxes(parent_gl);
        ax.Layout.Row = row; ax.Layout.Column = 1;
        ax.FontSize = fs;
        grid(ax, 'on'); box(ax, 'on'); hold(ax, 'on');
        xlabel(ax, 'X [mm]', 'FontSize', fs); ylabel(ax, 'Y [mm]', 'FontSize', fs); zlabel(ax, 'Z [mm]', 'FontSize', fs);
        light('Parent', ax, 'Position', [1 1 1], 'Style', 'infinite');
        lighting(ax, 'gouraud');
        xlim(ax, lim_x); ylim(ax, lim_y); zlim(ax, lim_z);
        daspect(ax, [1 1 1]);
    end

    function g = make_grid(tab)
        g = uigridlayout(tab, [2, 2]);
        g.Padding = [10 10 10 10]; g.RowSpacing = 10; g.ColumnSpacing = 10;
    end

    function on_view_changed()
        switch dd_angle.Value
            case 'Elölnézet (Y-Z)',  view(ax_selected, 90, 0);
            case 'Oldalnézet (X-Z)', view(ax_selected, 0, 0);
            case 'Felülnézet (X-Y)', view(ax_selected, 0, 90);
            case '3D Izometrikus',   view(ax_selected, 120, 22);
        end
        update_overview_only();
    end

    function set_wt_value(val)
        sld_wt.Value = clamp(val, sld_wt.Limits);
        update_overview_only(sld_wt.Value, sld_roll.Value, sld_steer.Value);
    end

    function set_roll_value(val)
        sld_roll.Value = clamp(val, sld_roll.Limits);
        update_overview_only(sld_wt.Value, sld_roll.Value, sld_steer.Value);
    end

    function set_steer_value(val)
        sld_steer.Value = clamp(val, sld_steer.Limits);
        update_curves_for_steer(sld_steer.Value);
        update_overview_only(sld_wt.Value, sld_roll.Value, sld_steer.Value);
    end

    function sync_and_preview(wt_v, roll_v, steer_v, steer_changed)
        if steer_changed
            update_curves_for_steer(steer_v);
        end
        update_overview_only(wt_v, roll_v, steer_v);
        drawnow limitrate;
    end

    function update_curves_for_steer(steer_val)
        for p_i = 1:nPlot
            fn = plot_defs{p_i, 1};
            for r_i = 1:nT
                front_lines(p_i, r_i).YData = get_curve_vs_wt(F, fn, steer_val, target_rolls(r_i));
                rear_lines(p_i, r_i).YData  = get_curve_vs_wt(R, fn, steer_val, target_rolls(r_i));
            end
        end
    end

    function update_overview_only(wt_v, roll_v, steer_v)
        if nargin < 1
            wt_v = sld_wt.Value; roll_v = sld_roll.Value; steer_v = sld_steer.Value;
        end
        edt_wt.Value = wt_v; edt_roll.Value = roll_v; edt_steer.Value = steer_v;

        stF = interpolated_state(F, wt_v, steer_v, roll_v);
        stR = interpolated_state(R, wt_v, steer_v, roll_v);

        % --- Teljes autos parameterek (Excel 5-6. lap alapjan) ---
        fv = compute_full_vehicle_metrics(F, R, stF, stR, cg_static, wt_v, steer_v, roll_v);
        fmt3v = @(v) sprintf('[%.3f; %.3f; %.3f]', v(1), v(2), v(3));
        tdata = tbl_vals.Data;
        if strcmp(dd_ack_mode.Value, 'OptimumKinematics')
            ack_disp_val = fv.ackermann_optkin;
            tdata{6, 1} = 'Ackermann % (OptimumKinematics)';
        else
            ack_disp_val = fv.ackermann_pct;
            tdata{6, 1} = 'Ackermann % (Előjeles)';
        end
        fv_vals = {
            fmt3v(fv.front_rc);
            fmt3v(fv.rear_rc);
            fmt3v(fv.left_pc);
            fmt3v(fv.right_pc);
            sprintf('%.3f', fv.turn_radius_m);
            sprintf('%.3f', ack_disp_val);
            sprintf('%.3f', fv.front_track);
            sprintf('%.3f', fv.rear_track);
            sprintf('%.3f', fv.left_wb);
            sprintf('%.3f', fv.right_wb);
            sprintf('%.3f', fv.sr_left);
            sprintf('%.3f', fv.sr_right);
            sprintf('%.3f', fv.sr_avg);
            fmt3v(fv.cg)};
        for k = 1:nFV
            tdata{k, 2} = fv_vals{k};
            tdata{k, 3} = '-';
        end
        for p_i = 1:nPlot
            fn = plot_defs{p_i, 1};
            tdata{nFV + p_i, 2} = sprintf('%.3f', get_single_val(F, fn, wt_v, steer_v, roll_v));
            tdata{nFV + p_i, 3} = sprintf('%.3f', get_single_val(R, fn, wt_v, steer_v, roll_v));
        end
        tbl_vals.Data = tdata;

        show_lbl = logical(chk_labels.Value);
        show_wheel = logical(chk_wheel.Value);
        vis_v = struct('show_cp',       logical(chk_cp.Value), ...
                       'show_rc',       logical(chk_rc.Value), ...
                       'show_front_ic', logical(chk_fic.Value), ...
                       'show_side_ic',  logical(chk_sic.Value), ...
                       'show_pc',       logical(chk_pc.Value), ...
                       'show_lbl',      show_lbl);

        show_front = any(strcmp(dd_axle.Value, axle_items([1 2])));
        show_rear  = any(strcmp(dd_axle.Value, axle_items([1 3])));
        sc_sel.begin();
        coll_pairs = {};
        if show_front
            ccF = draw_axle(sc_sel, F, stF, show_lbl, show_wheel, vis_v);
            coll_pairs = [coll_pairs, kt_collision_text(ccF{1}, 'Első-Bal'), kt_collision_text(ccF{2}, 'Első-Jobb')]; %#ok<AGROW>
        end
        if show_rear
            ccR = draw_axle(sc_sel, R, stR, show_lbl, show_wheel, vis_v);
            coll_pairs = [coll_pairs, kt_collision_text(ccR{1}, 'Hátsó-Bal'), kt_collision_text(ccR{2}, 'Hátsó-Jobb')]; %#ok<AGROW>
        end
        if show_front && show_rear && vis_v.show_pc
            draw_pitch_centers(sc_sel, stF, stR);
        end
        sc_sel.finish();
        title(ax_selected, sprintf('%s — %s (WT: %.3f mm | Roll: %+.3f° | Steer: %.3f mm)', ...
            dd_axle.Value, dd_angle.Value, wt_v, roll_v, steer_v), 'FontSize', fs_tab1);
        if isempty(coll_pairs)
            subtitle(ax_selected, '');
        else
            subtitle(ax_selected, ['ÜTKÖZÉS: ' strjoin(coll_pairs, ' | ')], 'Color', [0.85 0 0], 'FontWeight', 'bold', 'FontSize', 10);
        end
    end
end

%% ==================== SEGEDFUGGVENYEK ====================
function v = pick(opts, name, def, allowed)
    v = def;
    if isfield(opts, name) && any(strcmp(allowed, opts.(name))), v = opts.(name); end
end

function v = pick_bool(opts, name, def)
    v = def;
    if isfield(opts, name), v = logical(opts.(name)); end
end

function v = pick_num(opts, name, def)
    v = def;
    if isfield(opts, name) && isnumeric(opts.(name)) && isscalar(opts.(name)), v = double(opts.(name)); end
end

function [tk, tl] = value_ticks(vals, lims)
    vals = vals(:)';
    vals = vals(vals >= lims(1) & vals <= lims(2));
    if numel(vals) < 2
        tk = lims; tl = arrayfun(@(v) sprintf('%g', v), tk, 'UniformOutput', false);
        return;
    end
    tk = vals;
    if numel(tk) > 9
        span = lims(2) - lims(1);
        tk = [];
        steps = [1 2 2.5 5] * 10^floor(log10(span / 20));
        steps = [steps, steps * 10, steps * 100];
        for ss = steps
            cand = vals(abs(vals / ss - round(vals / ss)) < 1e-6);
            if numel(cand) >= 2 && numel(cand) <= 9, tk = cand; break; end
        end
        if isempty(tk), tk = linspace(lims(1), lims(2), 7); end
    end
    tk = unique([lims(1), tk, lims(2)]);
    tl = arrayfun(@(v) sprintf('%g', v), tk, 'UniformOutput', false);
end

function [xl, yl, zl] = vehicle_limits(F, R)
    P = [reshape(permute(F.res.L.positions, [1 3 4 5 2]), [], 3); ...
         reshape(permute(F.res.R.positions, [1 3 4 5 2]), [], 3); ...
         reshape(permute(R.res.L.positions, [1 3 4 5 2]), [], 3); ...
         reshape(permute(R.res.R.positions, [1 3 4 5 2]), [], 3)];
    WC = [reshape(F.res.L.wheel_center, [], 3); reshape(F.res.R.wheel_center, [], 3); ...
          reshape(R.res.L.wheel_center, [], 3); reshape(R.res.R.wheel_center, [], 3)];
    r = max(F.st.wheel_radius, R.st.wheel_radius);
    w = max(F.st.tire_width, R.st.tire_width);
    [xl, yl, zl] = kt_auto_axis_limits(P, WC, r, w);
end

function D = parse_axle(res)
    D.res   = res;
    D.wt    = res.wheel_travel_range(:);
    D.steer = res.steering_range(:);
    D.roll  = res.roll_range(:);
    L = res.L;
    D.camber      = L.camber;
    D.toe         = L.toe;
    D.toe_R       = res.R.toe;
    D.caster      = L.caster;
    D.kpi         = L.kpi;
    D.scrub       = L.scrub_radius;
    D.trail       = L.mechanical_trail;
    D.half_track  = L.half_track;
    D.damper_len  = L.damper_length;
    D.damper_mr   = L.damper_MR;
    D.droplink_mr = L.arb_MR_droplink;
    D.rc_x        = res.roll_center(:, :, :, 1);
    D.rc_y        = res.roll_center(:, :, :, 2);
    D.rc_height   = res.roll_center(:, :, :, 3);
    D.spec = res.draw;
    D.st   = res.settings;
    D.prefix = res.axle(1);
    % Elore permutalt pozicio-tombok a gyors interpolaciohoz
    D.pos_L = permute(res.L.positions, [3 4 5 1 2]);
    D.pos_R = permute(res.R.positions, [3 4 5 1 2]);
end

function lims = safe_limits(v)
    lims = [min(v), max(v)];
    if lims(1) == lims(2), lims = lims + [-1 1]; end
end

function v = clamp(v, lims)
    if ~isfinite(v), v = 0; end
    v = max(min(v, lims(2)), lims(1));
end

function C = roll_palette(n)
    base = [0.00 0.20 0.70; 0.00 0.45 0.85; 0.00 0.65 0.80; 0.20 0.75 0.55; 0.45 0.45 0.45; ...
            0.85 0.65 0.00; 0.95 0.45 0.00; 0.90 0.20 0.10; 0.75 0.00 0.00];
    if n == size(base, 1)
        C = base;
    elseif n == 1
        C = base(5, :);
    else
        C = interp1(linspace(0, 1, size(base, 1)), base, linspace(0, 1, n));
    end
end

function y = get_curve_vs_wt(D, fname, steer_val, roll_val)
    M = D.(fname);
    y = zeros(numel(D.wt), 1);
    for w = 1:numel(D.wt)
        y(w) = kt_interp_state(M(w, :, :), struct('wt', D.wt(w), 'steer', D.steer, 'roll', D.roll), ...
            D.wt(w), steer_val, roll_val);
    end
end

function val = get_single_val(D, fname, wt_val, steer_val, roll_val)
    val = kt_interp_state(D.(fname), D, wt_val, steer_val, roll_val);
end

function s = interpolated_state(D, wt_v, steer_v, roll_v)
    s.pL = kt_interp_state(D.pos_L, D, wt_v, steer_v, roll_v);
    s.pR = kt_interp_state(D.pos_R, D, wt_v, steer_v, roll_v);
    s.nL = interp_normal(D.res.L, D, wt_v, steer_v, roll_v);
    s.nR = interp_normal(D.res.R, D, wt_v, steer_v, roll_v);
    s.cpL = reshape(kt_interp_state(D.res.L.contact_patch, D, wt_v, steer_v, roll_v), 1, 3);
    s.cpR = reshape(kt_interp_state(D.res.R.contact_patch, D, wt_v, steer_v, roll_v), 1, 3);
    if isfield(D.res.L, 'front_ic')
        s.ficL = reshape(kt_interp_state(D.res.L.front_ic, D, wt_v, steer_v, roll_v), 1, 3);
        s.ficR = reshape(kt_interp_state(D.res.R.front_ic, D, wt_v, steer_v, roll_v), 1, 3);
    else
        s.ficL = nan(1, 3); s.ficR = nan(1, 3);
    end
    if isfield(D.res.L, 'side_ic')
        s.sicL = reshape(kt_interp_state(D.res.L.side_ic, D, wt_v, steer_v, roll_v), 1, 3);
        s.sicR = reshape(kt_interp_state(D.res.R.side_ic, D, wt_v, steer_v, roll_v), 1, 3);
    else
        s.sicL = nan(1, 3); s.sicR = nan(1, 3);
    end
    s.Parb = [];
    if D.res.has_arb
        Parb = kt_interp_state(D.res.arb_hist, D, wt_v, steer_v, roll_v);
        if all(isfinite(Parb(:))), s.Parb = Parb; end
    end
    s.rc = [get_single_val(D, 'rc_x', wt_v, steer_v, roll_v), ...
            get_single_val(D, 'rc_y', wt_v, steer_v, roll_v), ...
            get_single_val(D, 'rc_height', wt_v, steer_v, roll_v)];
end

function n = interp_normal(S, D, wt_v, steer_v, roll_v)
    R_raw = kt_interp_state(S.R_hist, D, wt_v, steer_v, roll_v);
    [U, ~, V] = svd(R_raw);
    Rm = U * V';
    if det(Rm) < 0
        U(:, 3) = -U(:, 3);
        Rm = U * V';
    end
    n = Rm * S.initial_normal;
    n = n / max(norm(n), 1e-12);
end

function cc_both = draw_axle(sc, D, s, show_lbl, show_wheel, vis)
    if nargin < 6 || isempty(vis), vis = struct('show_front_ic', false, 'show_side_ic', false); end
    pL = s.pL; pR = s.pR; Parb = s.Parb;
    spec = D.spec; st = D.st;
    rod_col = [0.2 0.6 1.0];
    Ps = {pL, pR}; ns = {s.nL, s.nR};
    coll = []; if isfield(st, 'collision'), coll = st.collision; end
    cc_both = cell(1, 2);
    for side_i = 1:2
        p = Ps{side_i}; n_s = ns{side_i};
        cc = kt_collision_check(p, n_s, spec, coll);
        cc_both{side_i} = cc;
        mot_r = 48; mot_l = 160.2; mot_off = -63.4;
        if ~isempty(coll)
            if isfield(coll, 'motor_radius'),   mot_r   = coll.motor_radius; end
            if isfield(coll, 'motor_length'),   mot_l   = coll.motor_length; end
            if isfield(coll, 'motor_y_offset'), mot_off = coll.motor_y_offset; end
        end
        mot_a = 1.0; if isfield(st, 'motor_alpha'), mot_a = st.motor_alpha; end
        nu = n_s(:) / max(norm(n_s), 1e-12);
        kt_draw_cylinder(sc, p(spec.wc, :)' + mot_off * nu, nu, mot_r, mot_l, [0.4 0.4 0.4], mot_a);
        for i = 1:numel(cc)
            col = rod_col; if cc(i).collided, col = [1 0 0]; end
            kt_draw_rod(sc, cc(i).C, cc(i).K, cc(i).radius, col, 0.95);
        end
        n_coll = numel(spec.collision_C);
        for k = 1:size(spec.vehicle_rods, 1)
            i1 = spec.vehicle_rods(k, 1); i2 = spec.vehicle_rods(k, 2);
            is_main = false;
            for mc = 1:n_coll
                if (i1 == spec.collision_C(mc) && i2 == spec.collision_K(mc)) || ...
                   (i1 == spec.collision_K(mc) && i2 == spec.collision_C(mc))
                    is_main = true; break;
                end
            end
            if ~is_main && max(i1, i2) <= size(p, 1)
                kt_draw_rod(sc, p(i1, :), p(i2, :), spec.vehicle_rods(k, 3), rod_col, 0.95);
            end
        end
    end
    if show_wheel
        kt_draw_tire(sc, pL(spec.wc, :), s.nL, st.wheel_radius, st.rim_diameter, st.tire_width, st.tire_alpha, st.rim_alpha, 'low');
        kt_draw_tire(sc, pR(spec.wc, :), s.nR, st.wheel_radius, st.rim_diameter, st.tire_width, st.tire_alpha, st.rim_alpha, 'low');
    end
    if ~isempty(Parb)
        rc = spec.rocker_center;
        kt_draw_rod(sc, pL(rc, :), Parb(1, :), 4, rod_col, 0.95);
        kt_draw_rod(sc, pR(rc, :), Parb(4, :), 4, rod_col, 0.95);
        kt_draw_rod(sc, Parb(1, :), Parb(2, :), 3, rod_col, 0.95);
        kt_draw_rod(sc, Parb(4, :), Parb(5, :), 3, rod_col, 0.95);
        kt_draw_rod(sc, Parb(2, :), Parb(3, :), 4, rod_col, 0.95);
        kt_draw_rod(sc, Parb(5, :), Parb(6, :), 4, rod_col, 0.95);
        kt_draw_rod(sc, Parb(3, :), Parb(6, :), 5, rod_col, 0.95);
        kt_gplot3(sc, Parb(:,1), Parb(:,2), Parb(:,3), 'o', 'MarkerSize', 5, 'MarkerFaceColor', [1 0.85 0.1], ...
            'MarkerEdgeColor', 'k', 'LineWidth', 1.0);
        if show_lbl
            names = {'ARB-D L', 'ARB-B L', 'ARB-T L', 'ARB-D R', 'ARB-B R', 'ARB-T R'};
            for k = 1:6
                kt_gtext(sc, Parb(k,1) + 5, Parb(k,2) + 5, Parb(k,3) + 5, sprintf('%s %s', D.prefix, names{k}), ...
                    'FontSize', 10, 'FontWeight', 'bold');
            end
        end
    end
    show_cp = isfield(vis, 'show_cp') && vis.show_cp;
    show_rc = isfield(vis, 'show_rc') && vis.show_rc;
    kt_gplot3(sc, [pL(:,1); NaN; pR(:,1)], [pL(:,2); NaN; pR(:,2)], [pL(:,3); NaN; pR(:,3)], 'o', 'MarkerSize', 5, ...
        'MarkerFaceColor', [1 0.85 0.1], 'MarkerEdgeColor', 'k', 'LineWidth', 1.0);
    if show_lbl
        for k = 1:size(pL, 1)
            kt_gtext(sc, pL(k,1) + 5, pL(k,2) + 5, pL(k,3) + 5, sprintf('%sL%d', D.prefix, k), 'FontSize', 10, 'FontWeight', 'bold');
            kt_gtext(sc, pR(k,1) + 5, pR(k,2) + 5, pR(k,3) + 5, sprintf('%sR%d', D.prefix, k), 'FontSize', 10, 'FontWeight', 'bold');
        end
    end
    if show_cp
        kt_gplot3(sc, [s.cpL(1); s.cpR(1)], [s.cpL(2); s.cpR(2)], [s.cpL(3); s.cpR(3)], 'p', 'MarkerSize', 12, ...
            'MarkerFaceColor', [1 0.85 0.1], 'MarkerEdgeColor', 'k', 'LineWidth', 1.0, 'LineStyle', 'none');
        if all(isfinite(s.cpL))
            kt_gtext(sc, s.cpL(1) + 8, s.cpL(2) + 8, s.cpL(3) + 8, ...
                sprintf('%sL CP (%.3f, %.3f, %.3f)', D.prefix, s.cpL(1), s.cpL(2), s.cpL(3)), ...
                'Color', [0.45 0.30 0.0], 'FontSize', 9, 'FontWeight', 'bold');
        end
        if all(isfinite(s.cpR))
            kt_gtext(sc, s.cpR(1) + 8, s.cpR(2) + 8, s.cpR(3) + 8, ...
                sprintf('%sR CP (%.3f, %.3f, %.3f)', D.prefix, s.cpR(1), s.cpR(2), s.cpR(3)), ...
                'Color', [0.45 0.30 0.0], 'FontSize', 9, 'FontWeight', 'bold');
        end
    end
    if show_rc
        rc = s.rc;
        if ~isfinite(rc(1))
            rc(1) = mean([pL(spec.wc, 1), pR(spec.wc, 1)]);
        end
        kt_gplot3(sc, rc(1), rc(2), rc(3), 'p', 'MarkerSize', 13, 'MarkerFaceColor', [0.8 0 0.8], 'MarkerEdgeColor', 'k');
        kt_gplot3(sc, [rc(1) rc(1)], [rc(2) rc(2)], [0 rc(3)], 'm--', 'LineWidth', 1.3);
        if all(isfinite(rc))
            kt_gtext(sc, rc(1) + 10, rc(2) + 10, rc(3) + 15, ...
                sprintf('%s RC (%.3f, %.3f, %.3f)', D.prefix, rc(1), rc(2), rc(3)), ...
                'Color', [0.65 0.0 0.65], 'FontSize', 9, 'FontWeight', 'bold');
        end
    end
    if isfield(vis, 'show_front_ic') && vis.show_front_ic
        kt_draw_ic_line(sc, s.cpL, s.ficL, [0.85 0.1 0.1], [D.prefix 'L Front IC']);
        kt_draw_ic_line(sc, s.cpR, s.ficR, [0.85 0.1 0.1], [D.prefix 'R Front IC']);
    end
    if isfield(vis, 'show_side_ic') && vis.show_side_ic
        kt_draw_ic_line(sc, s.cpL, s.sicL, [0.05 0.35 0.85], [D.prefix 'L Side IC']);
        kt_draw_ic_line(sc, s.cpR, s.sicR, [0.05 0.35 0.85], [D.prefix 'R Side IC']);
    end
end

function draw_pitch_centers(sc, stF, stR)
    pairs = {stF.cpL, stF.sicL, stR.cpL, stR.sicL, 'L PC'; ...
             stF.cpR, stF.sicR, stR.cpR, stR.sicR, 'R PC'};
    col = [0.0 0.55 0.35];
    for k = 1:2
        cpF = pairs{k, 1}; siF = pairs{k, 2};
        cpR = pairs{k, 3}; siR = pairs{k, 4};
        tag = pairs{k, 5};
        pc = intersect_xz_3d(cpF, siF, cpR, siR);
        if all(isfinite(pc)) && norm(pc - 0.5*(cpF + cpR)) < 1e4
            kt_gplot3(sc, [cpF(1) pc(1) cpR(1)], [cpF(2) pc(2) cpR(2)], [cpF(3) pc(3) cpR(3)], ...
                '-.', 'Color', col, 'LineWidth', 1.4);
            kt_gplot3(sc, pc(1), pc(2), pc(3), 'd', 'MarkerFaceColor', col, 'MarkerEdgeColor', 'k', 'MarkerSize', 10);
            kt_gtext(sc, pc(1) + 10, pc(2) + 10, pc(3) + 14, ...
                sprintf('%s (%.3f, %.3f, %.3f)', tag, pc(1), pc(2), pc(3)), ...
                'Color', col, 'FontSize', 9, 'FontWeight', 'bold');
        else
            kt_gplot3(sc, [NaN NaN NaN], [NaN NaN NaN], [NaN NaN NaN], '-.', 'Color', col, 'LineWidth', 1.4);
            kt_gplot3(sc, NaN, NaN, NaN, 'd', 'MarkerFaceColor', col, 'MarkerEdgeColor', 'k', 'MarkerSize', 10);
            kt_gtext(sc, NaN, NaN, NaN, '', 'Color', col, 'FontSize', 9, 'FontWeight', 'bold');
        end
    end
end

function pc = intersect_xz_3d(cpF, siF, cpR, siR)
    pc = nan(1, 3);
    if ~all(isfinite([cpF, siF, cpR, siR])), return; end
    d1 = [siF(1) - cpF(1); siF(3) - cpF(3)];
    d2 = [siR(1) - cpR(1); siR(3) - cpR(3)];
    n1 = norm(d1); n2 = norm(d2);
    if n1 < 1e-6 || n2 < 1e-6, return; end
    d1 = d1 / n1; d2 = d2 / n2;
    M = [d1, -d2];
    if abs(det(M)) < 1e-6, return; end
    t = M \ [cpR(1) - cpF(1); cpR(3) - cpF(3)];
    xz = [cpF(1); cpF(3)] + t(1) * d1;
    pc = [xz(1), 0.5 * (cpF(2) + cpR(2)), xz(2)];
end

function fv = compute_full_vehicle_metrics(F, R, stF, stR, cg_static, wt_v, steer_v, roll_v)
%COMPUTE_FULL_VEHICLE_METRICS Teljes jarmu parameterek (OptimumKinematics konvencio).
    rcF = stF.rc;
    if ~isfinite(rcF(1)), rcF(1) = mean([stF.pL(F.spec.wc, 1), stF.pR(F.spec.wc, 1)]); end
    rcR = stR.rc;
    if ~isfinite(rcR(1)), rcR(1) = mean([stR.pL(R.spec.wc, 1), stR.pR(R.spec.wc, 1)]); end

    fv.front_rc    = rcF;
    fv.rear_rc     = rcR;
    fv.left_pc     = intersect_xz_3d(stF.cpL, stF.sicL, stR.cpL, stR.sicL);
    fv.right_pc    = intersect_xz_3d(stF.cpR, stF.sicR, stR.cpR, stR.sicR);
    fv.front_track = abs(stF.cpL(2) - stF.cpR(2));
    fv.rear_track  = abs(stR.cpL(2) - stR.cpR(2));
    fv.left_wb     = abs(stF.cpL(1) - stR.cpL(1));
    fv.right_wb    = abs(stF.cpR(1) - stR.cpR(1));

    wb_avg = 0.5 * (fv.left_wb + fv.right_wb);
    t_f    = fv.front_track;

    % Kerek-elkormanyzasi szogek (bal kanyar = pozitiv): bal=+toe_L, jobb=-toe_R
    toeL_0 = get_single_val(F, 'toe',   0, 0, 0);
    toeR_0 = get_single_val(F, 'toe_R', 0, 0, 0);
    steerL =  (get_single_val(F, 'toe',   wt_v, steer_v, roll_v) - toeL_0);
    steerR = -(get_single_val(F, 'toe_R', wt_v, steer_v, roll_v) - toeR_0);
    delta_avg = 0.5 * (steerL + steerR);

    % Turn radius [m] (jarmu kozeppontjara: sqrt((L/tan(d))^2 + (L/2)^2))
    if abs(delta_avg) > 1e-3
        r_mm = hypot(wb_avg / tand(abs(delta_avg)), 0.5 * wb_avg);
        fv.turn_radius_m = r_mm / 1000;
    else
        fv.turn_radius_m = Inf;
    end

    % Ackermann percentage [%]:
    %   ackermann_pct    : Elojeles (szokasos / Milliken): 100 * (d_in - d_out) / (d_ack - d_out)
    %                      0% = parhuzamos, 100% = idealis Ackermann, <0% = anti-Ackermann
    %   ackermann_optkin : OptimumKinematics (Help File 7.3.3.22, Fig. 61): 100 * (d_in / d_ack)
    % (+toe a bal kereken = toe-in = jobb kanyar -> delta_avg >= 0 eseten a JOBB kerek a belso!)
    fv.ackermann_pct    = NaN;
    fv.ackermann_optkin = NaN;
    if abs(steerL) > 0.05 && abs(steerR) > 0.05
        if delta_avg >= 0
            d_in = abs(steerR); d_out = abs(steerL);
        else
            d_in = abs(steerL); d_out = abs(steerR);
        end
        denom = (wb_avg / tand(d_out)) - t_f;
        if denom > 1e-3
            d_ack = atand(wb_avg / denom);
            if abs(d_ack - d_out) > 1e-6
                fv.ackermann_pct = 100 * (d_in - d_out) / (d_ack - d_out);
            end
            if abs(d_ack) > 1e-6
                fv.ackermann_optkin = 100 * (d_in / d_ack);
            end
        end
    end

    % Steering ratios (d(SWA)/d(RWA)), SWA/rack = 99.546 / 30 deg/mm (FRED-006 attetel)
    swa_per_mm = 99.546 / 30;
    s_min = min(F.steer); s_max = max(F.steer);
    if s_max - s_min > 1e-3
        ds = min(1.0, 0.25 * (s_max - s_min));
        s1 = max(s_min, steer_v - ds);
        s2 = min(s_max, steer_v + ds);
        if s2 - s1 > 1e-6
            dL =  (get_single_val(F, 'toe',   wt_v, s2, roll_v) - get_single_val(F, 'toe',   wt_v, s1, roll_v));
            dR = -(get_single_val(F, 'toe_R', wt_v, s2, roll_v) - get_single_val(F, 'toe_R', wt_v, s1, roll_v));
            dSWA = swa_per_mm * (s2 - s1);
            fv.sr_left  = abs(dSWA / dL);
            fv.sr_right = abs(dSWA / dR);
            fv.sr_avg   = abs(dSWA / (0.5 * (dL + dR)));
        else
            fv.sr_left = NaN; fv.sr_right = NaN; fv.sr_avg = NaN;
        end
    else
        fv.sr_left = NaN; fv.sr_right = NaN; fv.sr_avg = NaN;
    end

    % Center of gravity [mm]: heave (-wt_v) + roll forgatas a roll-tengely korul
    rc_z_avg = 0.5 * (rcF(3) + rcR(3));
    if ~isfinite(rc_z_avg), rc_z_avg = 0; end
    cg_h = [cg_static(1), cg_static(2), cg_static(3) - wt_v];
    piv  = [cg_static(1), 0, rc_z_avg];
    rr_rad = deg2rad(roll_v);
    Rroll = [1 0 0; 0 cos(rr_rad) -sin(rr_rad); 0 sin(rr_rad) cos(rr_rad)];
    fv.cg = (Rroll * (cg_h - piv)' + piv')';
end
