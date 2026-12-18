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
    g_t1.ColumnWidth = {440, '1x'};
    g_t1.Padding = [6 6 6 6]; g_t1.ColumnSpacing = 8;

    pnl_ctrl = uipanel(g_t1, 'Title', 'Szimulációs Paraméterek & Aktuális Értékek', ...
        'FontWeight', 'bold', 'FontSize', fs_tab1);
    pnl_ctrl.Layout.Row = 1; pnl_ctrl.Layout.Column = 1;

    g_ctrl = uigridlayout(pnl_ctrl, [4, 1]);
    g_ctrl.RowHeight = {92, 92, 92, '1x'};
    g_ctrl.Padding = [8 8 8 8]; g_ctrl.RowSpacing = 4;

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
    param_names = cell(nPlot, 1);
    for p = 1:nPlot
        param_names{p} = sprintf('%d. %s', p, plot_defs{p, 2});
    end
    tbl_vals = uitable(g_ctrl, ...
        'ColumnName', {'Paraméter', 'Front', 'Rear'}, 'ColumnWidth', {210, 90, 90}, ...
        'RowName', {}, 'FontSize', fs_tab1, 'Data', [param_names, cell(nPlot, 2)]);
    tbl_vals.Layout.Row = 4; tbl_vals.Layout.Column = 1;

    pnl_vis = uipanel(g_t1, 'Title', 'Felfüggesztés Nézetek', ...
        'FontWeight', 'bold', 'FontSize', fs_tab1);
    pnl_vis.Layout.Row = 1; pnl_vis.Layout.Column = 2;

    gl_vis = uigridlayout(pnl_vis, [3, 1]);
    gl_vis.RowHeight = {42, '1x', '1x'};
    gl_vis.Padding = [8 8 8 8];
    gl_vis.RowSpacing = 6;

    gl_bar = uigridlayout(gl_vis, [1, 6]);
    gl_bar.Layout.Row = 1; gl_bar.Layout.Column = 1;
    gl_bar.ColumnWidth = {65, 215, 55, 175, 85, 80};
    gl_bar.Padding = [0 0 0 0]; gl_bar.ColumnSpacing = 6;

    axle_items  = {'Mindkettő (Front + Rear)', 'Első tengely', 'Hátsó tengely'};
    angle_items = {'3D Izometrikus', 'Elölnézet (Y-Z)', 'Oldalnézet (X-Z)', 'Felülnézet (X-Y)'};
    uilabel(gl_bar, 'Text', 'Tengely:', 'FontWeight', 'bold', 'FontSize', fs_tab1);
    dd_axle = uidropdown(gl_bar, 'Items', axle_items, ...
        'Value', pick(opts, 'axle', axle_items{1}, axle_items), 'FontSize', fs_tab1, ...
        'ValueChangedFcn', @(~, ~) on_view_changed());
    uilabel(gl_bar, 'Text', 'Nézet:', 'FontWeight', 'bold', 'FontSize', fs_tab1);
    dd_angle = uidropdown(gl_bar, 'Items', angle_items, ...
        'Value', pick(opts, 'angle', angle_items{1}, angle_items), 'FontSize', fs_tab1, ...
        'ValueChangedFcn', @(~, ~) on_view_changed());
    chk_labels = uicheckbox(gl_bar, 'Text', 'Címkék', 'Value', pick_bool(opts, 'labels', true), ...
        'FontSize', fs_tab1, 'ValueChangedFcn', @(~, ~) update_overview_only());
    chk_wheel = uicheckbox(gl_bar, 'Text', 'Kerék', 'Value', pick_bool(opts, 'wheel', true), ...
        'FontSize', fs_tab1, 'ValueChangedFcn', @(~, ~) update_overview_only());

    [lim_x, lim_y, lim_z] = vehicle_limits(F, R);
    ax_selected = make_view_axes(gl_vis, 2, fs_tab1);
    ax_3d_both  = make_view_axes(gl_vis, 3, fs_tab1);
    kt_setup_3d_view(ax_selected, [120, 22]);
    kt_setup_3d_view(ax_3d_both, [120, 22]);
    title(ax_3d_both, 'Forgatható 3D Nézet — Front és Rear Rudak & Kerekek Együtt', 'FontSize', fs_tab1);
    sc_sel  = kt_scene(ax_selected);
    sc_both = kt_scene(ax_3d_both);

    %% ==================== 2-4. FUL ====================
    gl = struct();
    gl.t2 = make_grid(tab2); gl.t3 = make_grid(tab3); gl.t4 = make_grid(tab4);
    nT = numel(target_rolls);
    front_lines = gobjects(nPlot, nT);
    rear_lines  = gobjects(nPlot, nT);
    for p = 1:nPlot
        fname = plot_defs{p, 1};
        if plot_defs{p, 4} == tab2, g = gl.t2; elseif plot_defs{p, 4} == tab3, g = gl.t3; else, g = gl.t4; end
        ax = uiaxes(g);
        ax.Layout.Row = plot_defs{p, 5}(1);
        ax.Layout.Column = plot_defs{p, 5}(2);
        ax.FontSize = fs_plots;
        hold(ax, 'on'); grid(ax, 'on'); box(ax, 'on');
        title(ax, plot_defs{p, 3}, 'FontSize', fs_plots);
        xlabel(ax, 'Wheel Travel [mm]', 'FontSize', fs_plots);
        ylabel(ax, plot_defs{p, 2}, 'FontSize', fs_plots);
        for r_idx = 1:nT
            r_val = target_rolls(r_idx);
            lw = 1.6; if r_val == 0, lw = 2.6; end
            col = roll_colors(r_idx, :);
            front_lines(p, r_idx) = plot(ax, F.wt, get_curve_vs_wt(F, fname, 0, r_val), '-',  'Color', col, 'LineWidth', lw);
            rear_lines(p, r_idx)  = plot(ax, R.wt, get_curve_vs_wt(R, fname, 0, r_val), '--', 'Color', col, 'LineWidth', lw);
        end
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
            leg_l{r_idx + 2} = sprintf('Roll: %+.1f° (Alap)', r_val);
        else
            leg_l{r_idx + 2} = sprintf('Roll: %+.1f°', r_val);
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
            'wheel', chk_wheel.Value, 'tab', find(tg.Children == tg.SelectedTab, 1));
    end

    function [sld, edt, btn] = make_slider(parent_gl, row_i, label, unit, lims, setter, grid_vals)
        sub = uigridlayout(parent_gl, [2, 4]);
        sub.Layout.Row = row_i; sub.Layout.Column = 1;
        sub.RowHeight = {26, '1x'}; sub.ColumnWidth = {'1x', 80, 36, 34};
        sub.Padding = [0 0 12 0]; sub.RowSpacing = 2; sub.ColumnSpacing = 4;

        lbl = uilabel(sub, 'Text', label, 'FontWeight', 'bold', 'FontSize', fs_tab1);
        lbl.Layout.Row = 1; lbl.Layout.Column = 1;
        edt = uieditfield(sub, 'numeric', 'Value', 0, ...
            'FontSize', fs_tab1, 'HorizontalAlignment', 'right', 'ValueDisplayFormat', '%.2f', ...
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
        tdata = tbl_vals.Data;
        for p_i = 1:nPlot
            fn = plot_defs{p_i, 1};
            tdata{p_i, 2} = sprintf('%.3f', get_single_val(F, fn, wt_v, steer_v, roll_v));
            tdata{p_i, 3} = sprintf('%.3f', get_single_val(R, fn, wt_v, steer_v, roll_v));
        end
        tbl_vals.Data = tdata;
        show_lbl = logical(chk_labels.Value);
        show_wheel = logical(chk_wheel.Value);

        stF = interpolated_state(F, wt_v, steer_v, roll_v);
        stR = interpolated_state(R, wt_v, steer_v, roll_v);

        show_front = any(strcmp(dd_axle.Value, axle_items([1 2])));
        show_rear  = any(strcmp(dd_axle.Value, axle_items([1 3])));
        sc_sel.begin();
        if show_front, draw_axle(sc_sel, F, stF, show_lbl, show_wheel); end
        if show_rear,  draw_axle(sc_sel, R, stR, show_lbl, show_wheel); end
        sc_sel.finish();
        title(ax_selected, sprintf('%s — %s (WT: %.1f mm | Roll: %+.2f° | Steer: %.1f mm)', ...
            dd_axle.Value, dd_angle.Value, wt_v, roll_v, steer_v), 'FontSize', fs_tab1);

        sc_both.begin();
        draw_axle(sc_both, F, stF, show_lbl, show_wheel);
        draw_axle(sc_both, R, stR, show_lbl, show_wheel);
        sc_both.finish();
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
    D.caster      = L.caster;
    D.kpi         = L.kpi;
    D.scrub       = L.scrub_radius;
    D.trail       = L.mechanical_trail;
    D.half_track  = L.half_track;
    D.damper_len  = L.damper_length;
    D.damper_mr   = L.damper_MR;
    D.droplink_mr = L.arb_MR_droplink;
    D.rc_height   = res.roll_center(:, :, :, 3);
    D.rc_y        = res.roll_center(:, :, :, 2);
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
    s.Parb = [];
    if D.res.has_arb
        Parb = kt_interp_state(D.res.arb_hist, D, wt_v, steer_v, roll_v);
        if all(isfinite(Parb(:))), s.Parb = Parb; end
    end
    s.rc = [NaN, get_single_val(D, 'rc_y', wt_v, steer_v, roll_v), get_single_val(D, 'rc_height', wt_v, steer_v, roll_v)];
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

function draw_axle(sc, D, s, show_lbl, show_wheel)
    pL = s.pL; pR = s.pR; Parb = s.Parb;
    spec = D.spec; st = D.st;
    rod_col = [0.2 0.6 1.0];
    for P = {pL, pR}
        p = P{1};
        for k = 1:size(spec.vehicle_rods, 1)
            i1 = spec.vehicle_rods(k, 1); i2 = spec.vehicle_rods(k, 2);
            kt_draw_rod(sc, p(i1, :), p(i2, :), spec.vehicle_rods(k, 3), rod_col, 0.95);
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
    kt_gplot3(sc, [pL(:,1); NaN; pR(:,1)], [pL(:,2); NaN; pR(:,2)], [pL(:,3); NaN; pR(:,3)], 'o', 'MarkerSize', 5, ...
        'MarkerFaceColor', [1 0.85 0.1], 'MarkerEdgeColor', 'k', 'LineWidth', 1.0);
    kt_gplot3(sc, [s.cpL(1); s.cpR(1)], [s.cpL(2); s.cpR(2)], [s.cpL(3); s.cpR(3)], 'p', 'MarkerSize', 12, ...
        'MarkerFaceColor', [1 0.85 0.1], 'MarkerEdgeColor', 'k', 'LineWidth', 1.0, 'LineStyle', 'none');
    if show_lbl
        for k = 1:size(pL, 1)
            kt_gtext(sc, pL(k,1) + 5, pL(k,2) + 5, pL(k,3) + 5, sprintf('%sL%d', D.prefix, k), 'FontSize', 10, 'FontWeight', 'bold');
            kt_gtext(sc, pR(k,1) + 5, pR(k,2) + 5, pR(k,3) + 5, sprintf('%sR%d', D.prefix, k), 'FontSize', 10, 'FontWeight', 'bold');
        end
        kt_gtext(sc, s.cpL(1) + 5, s.cpL(2) + 5, s.cpL(3) + 5, sprintf('%sL CP', D.prefix), 'FontSize', 10, 'FontWeight', 'bold');
        kt_gtext(sc, s.cpR(1) + 5, s.cpR(2) + 5, s.cpR(3) + 5, sprintf('%sR CP', D.prefix), 'FontSize', 10, 'FontWeight', 'bold');
    end
    rc = s.rc;
    rc(1) = mean([pL(spec.wc, 1), pR(spec.wc, 1)]);
    kt_gplot3(sc, rc(1), rc(2), rc(3), 'p', 'MarkerSize', 11, 'MarkerFaceColor', [0.8 0 0.8], 'MarkerEdgeColor', 'k');
end
