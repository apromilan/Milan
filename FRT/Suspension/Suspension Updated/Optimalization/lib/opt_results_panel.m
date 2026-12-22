function opt_results_panel(parent_gl, out, tgt, settings, out_excel_path)
%OPT_RESULTS_PANEL Eredmenyek megjelenitese egy oldalon: 3D forgathato nezet + csuszkak + 4 plot (2x2).

    delete(parent_gl.Children);
    parent_gl.RowHeight = {34, '1x'};
    parent_gl.ColumnWidth = {'1x'};
    parent_gl.Padding = [4 4 4 4];
    parent_gl.RowSpacing = 6;

    % --- Felso osszefoglalo sav ---
    bar = uigridlayout(parent_gl, [1, 11]);
    bar.Layout.Row = 1; bar.Layout.Column = 1;
    bar.ColumnWidth = {'1x', 46, 46, 76, 70, 92, 120, 50, 50, 52, 46};
    bar.Padding = [4 2 4 2]; bar.ColumnSpacing = 4;

    [~, fn, ext] = fileparts(out_excel_path);
    if isempty(fn), excel_lbl = 'Nincs mentve'; else, excel_lbl = [fn ext]; end
    sum_txt = sprintf('Fázis: %s | Cost: %.3f | Idő: %.3f s | Mentett Excel: %s', ...
        out.stage, out.fval, out.elapsed, excel_lbl);
    if strcmpi(out.stage, 'ARB') && isfield(out, 'arb_blade_info')
        bi = out.arb_blade_info;
        sum_txt = sprintf('Fázis: ARB | Cost: %.3f | Δθ_blade: %+.3f° | MinTrans: %.3f° | Idő: %.3f s | %s', ...
            out.fval, bi.theta0_opt_deg, bi.min_trans_opt_deg, out.elapsed, excel_lbl);
    end
    uilabel(bar, 'Text', sum_txt, 'FontSize', 12, 'FontWeight', 'bold');

    chk_cp  = uicheckbox(bar, 'Text', 'CP',          'Value', false, 'FontSize', 11);
    chk_rc  = uicheckbox(bar, 'Text', 'RC',          'Value', false, 'FontSize', 11);
    chk_fic = uicheckbox(bar, 'Text', 'Front IC',    'Value', false, 'FontSize', 11);
    chk_sic = uicheckbox(bar, 'Text', 'Side IC',     'Value', false, 'FontSize', 11);
    chk_crd = uicheckbox(bar, 'Text', 'Koordináták', 'Value', true,  'FontSize', 11);
    dd_3d_mode = uidropdown(bar, 'Items', {'Optimalizált 3D', 'Kezdeti 3D'}, 'Value', 'Optimalizált 3D', 'FontSize', 11);
    btn_top   = uibutton(bar, 'push', 'Text', 'Top',   'FontSize', 11, 'FontWeight', 'bold');
    btn_side  = uibutton(bar, 'push', 'Text', 'Side',  'FontSize', 11, 'FontWeight', 'bold');
    btn_front = uibutton(bar, 'push', 'Text', 'Front', 'FontSize', 11, 'FontWeight', 'bold');
    btn_reset_v = uibutton(bar, 'push', 'Text', '3D',  'FontSize', 11, 'FontWeight', 'bold');

    % --- Fo tartalom: Bal = 3D + csuszkak | Jobb = 4 plot (2x2) ---
    gl_body = uigridlayout(parent_gl, [1, 2]);
    gl_body.Layout.Row = 2; gl_body.Layout.Column = 1;
    gl_body.ColumnWidth = {'1x', '1.25x'};
    gl_body.Padding = [0 0 0 0]; gl_body.ColumnSpacing = 8;

    % BAL: 3D + csuszkak (Wheel Travel, Rack Travel, Chassis Roll)
    pnl_3d = uipanel(gl_body, 'Title', '3D Tengely Nézet (Bal + Jobb | Rudazat + Rocker + ARB)', 'FontWeight', 'bold', 'FontSize', 12);
    pnl_3d.Layout.Row = 1; pnl_3d.Layout.Column = 1;
    gl_3d = uigridlayout(pnl_3d, [2, 1]);
    gl_3d.RowHeight = {'1x', 135};
    gl_3d.Padding = [4 4 4 4]; gl_3d.RowSpacing = 4;

    ax3d = uiaxes(gl_3d);
    ax3d.Layout.Row = 1; ax3d.Layout.Column = 1;
    hold(ax3d, 'on'); grid(ax3d, 'on'); axis(ax3d, 'equal');
    xlabel(ax3d, 'X [mm]'); ylabel(ax3d, 'Y [mm]'); zlabel(ax3d, 'Z [mm]');

    % Fix tengelyhatarok + talajsik + feny egyszeri beallitasa -> nincs ugralas!
    st_ref = out.res_opt.states_heave{out.res_opt.zero_wheel};
    if ~isempty(st_ref) && st_ref.ok
        wc0 = st_ref.WC;
        y_lim = max(abs(wc0(2)), 650) + settings.TireWidth + 80;
        xlim(ax3d, [wc0(1) - 420, wc0(1) + 420]);
        ylim(ax3d, [-y_lim, y_lim]);
        zlim(ax3d, [-40, max(720, wc0(3) + settings.WheelRadius + 250)]);
        [Xf, Yf] = meshgrid(linspace(wc0(1) - 420, wc0(1) + 420, 8), linspace(-y_lim, y_lim, 8));
        surf(ax3d, Xf, Yf, zeros(size(Xf)), 'FaceColor', [0.85 0.88 0.94], 'EdgeColor', 'none', 'FaceAlpha', 0.30, ...
            'HandleVisibility', 'off', 'PickableParts', 'none');
    end
    opt_setup_3d_view(ax3d, [120, 22]);
    lighting(ax3d, 'gouraud'); material(ax3d, 'dull');
    light('Parent', ax3d, 'Position', [1 1 1], 'Style', 'infinite');
    sc_3d = kt_scene(ax3d);

    pnl_ctl = uipanel(gl_3d, 'BorderType', 'none');
    pnl_ctl.Layout.Row = 2; pnl_ctl.Layout.Column = 1;

    % JOBB: 4 plot (2x2) + Ackermann megjelenitesi mod valaszto
    pnl_plots = uipanel(gl_body, 'Title', 'Összehasonlító Görbék (4 grafikon egy oldalon)', 'FontWeight', 'bold', 'FontSize', 12);
    pnl_plots.Layout.Row = 1; pnl_plots.Layout.Column = 2;
    gl_pwrap = uigridlayout(pnl_plots, [2, 1]);
    gl_pwrap.RowHeight = {28, '1x'}; gl_pwrap.ColumnWidth = {'1x'};
    gl_pwrap.Padding = [6 4 6 6]; gl_pwrap.RowSpacing = 4;

    gl_ackbar = uigridlayout(gl_pwrap, [1, 3]);
    gl_ackbar.Layout.Row = 1; gl_ackbar.Layout.Column = 1;
    gl_ackbar.ColumnWidth = {160, 210, '1x'};
    gl_ackbar.Padding = [0 0 0 0]; gl_ackbar.ColumnSpacing = 6;
    uilabel(gl_ackbar, 'Text', 'Ackermann megjelenítés:', 'FontSize', 11, 'FontWeight', 'bold');
    ack_mode_items = {'Előjeles (Milliken)', 'OptimumKinematics'};
    dd_ack_mode = uidropdown(gl_ackbar, 'Items', ack_mode_items, 'Value', ack_mode_items{1}, 'FontSize', 11);
    uilabel(gl_ackbar, 'Text', '(Az optimalizálás mindig az előjeles módszerrel történik)', ...
        'FontSize', 10, 'FontColor', [0.4 0.45 0.52]);

    gl_p = uigridlayout(gl_pwrap, [2, 2]);
    gl_p.Layout.Row = 2; gl_p.Layout.Column = 1;
    gl_p.RowHeight = {'1x', '1x'}; gl_p.ColumnWidth = {'1x', '1x'};
    gl_p.Padding = [0 0 0 0]; gl_p.RowSpacing = 6; gl_p.ColumnSpacing = 6;

    [curve_items, def_4] = get_curve_options(out, settings);
    plot_axes = gobjects(4, 1);
    plot_dds  = gobjects(4, 1);
    for k = 1:4
        cell_gl = uigridlayout(gl_p, [2, 1]);
        cell_gl.Layout.Row = ceil(k / 2);
        cell_gl.Layout.Column = mod(k - 1, 2) + 1;
        cell_gl.RowHeight = {28, '1x'};
        cell_gl.Padding = [2 2 2 2]; cell_gl.RowSpacing = 2;

        plot_dds(k) = uidropdown(cell_gl, 'Items', curve_items, 'Value', def_4{k}, 'FontSize', 11);
        plot_axes(k) = uiaxes(cell_gl);
        plot_dds(k).ValueChangedFcn = @(~, ~) draw_one_plot(plot_axes(k), plot_dds(k).Value, out, tgt, settings, dd_ack_mode.Value);
        draw_one_plot(plot_axes(k), plot_dds(k).Value, out, tgt, settings, dd_ack_mode.Value);
    end
    dd_ack_mode.ValueChangedFcn = @(~, ~) refresh_ack_plots();

    function refresh_ack_plots()
        for pk = 1:4
            if contains(plot_dds(pk).Value, 'Ackermann')
                draw_one_plot(plot_axes(pk), plot_dds(pk).Value, out, tgt, settings, dd_ack_mode.Value);
            end
        end
    end

    % 3D frissito callback: mindharom csuszka (Heave + Steer + Roll) egyutt, szuperponalva!
    cur_fz = out.res_opt.zero_wheel;
    cur_fr = out.res_opt.zero_steer;
    cur_fl = out.res_opt.zero_roll;

    function update_3d(fz, fr, fl)
        cur_fz = fz; cur_fr = fr; cur_fl = fl;
        if strcmp(dd_3d_mode.Value, 'Optimalizált 3D')
            r = out.res_opt;
        else
            r = out.res_init;
        end
        [stL, stR, rkL, rkR, arb_st, rc_pt, wt_v, st_v, rl_v] = eval_combined_pose(r, fz, fr, fl);
        ttl = sprintf('%s | WT=%.3f mm | Steer=%.3f mm | Roll=%.3f°', ...
            dd_3d_mode.Value, wt_v, st_v, rl_v);
        vis_3d = struct('show_cp',       logical(chk_cp.Value), ...
                        'show_rc',       logical(chk_rc.Value), ...
                        'show_front_ic', logical(chk_fic.Value), ...
                        'show_side_ic',  logical(chk_sic.Value), ...
                        'show_coords',   logical(chk_crd.Value));
        opt_draw_3d(sc_3d, stL, stR, rkL, rkR, arb_st, rc_pt, out.model_type, settings, ttl, vis_3d);
    end

    opt_dashboard_controls(pnl_ctl, out.res_opt.dz, out.res_opt.dy, out.res_opt.droll, @(fz, fr, fl) update_3d(fz, fr, fl));
    chk_cp.ValueChangedFcn      = @(~, ~) update_3d(cur_fz, cur_fr, cur_fl);
    chk_rc.ValueChangedFcn      = @(~, ~) update_3d(cur_fz, cur_fr, cur_fl);
    chk_fic.ValueChangedFcn     = @(~, ~) update_3d(cur_fz, cur_fr, cur_fl);
    chk_sic.ValueChangedFcn     = @(~, ~) update_3d(cur_fz, cur_fr, cur_fl);
    chk_crd.ValueChangedFcn     = @(~, ~) update_3d(cur_fz, cur_fr, cur_fl);
    dd_3d_mode.ValueChangedFcn  = @(~, ~) update_3d(cur_fz, cur_fr, cur_fl);
    btn_top.ButtonPushedFcn     = @(~, ~) view(ax3d, [0, 90]);
    btn_side.ButtonPushedFcn    = @(~, ~) view(ax3d, [0, 0]);
    btn_front.ButtonPushedFcn   = @(~, ~) view(ax3d, [90, 0]);
    btn_reset_v.ButtonPushedFcn = @(~, ~) view(ax3d, [120, 22]);
    update_3d(cur_fz, cur_fr, cur_fl);
end

function [stL, stR, rkL, rkR, arb_st, rc_pt, wt_v, st_v, rl_v] = eval_combined_pose(r, fz, fr, fl)
    wt_v = interp_val(r.dz, fz);
    st_v = interp_val(r.dy, fr);
    rl_v = interp_val(r.droll, fl);

    st0L = r.states_heave{r.zero_wheel};
    st0R = safe_cell(r, 'states_heave_R', r.zero_wheel);
    if isempty(st0R), st0R = mirror_state(st0L); end

    shL = interp_state(r.states_heave, fz);
    ssL = interp_state(r.states_steer, fr);
    srL = interp_state(safe_field(r, 'states_roll_L'), fl);
    stL = combine_state(st0L, shL, ssL, srL);

    shR = interp_state(safe_field(r, 'states_heave_R'), fz); if isempty(shR), shR = mirror_state(shL); end
    ssR = interp_state(safe_field(r, 'states_steer_R'), fr); if isempty(ssR), ssR = mirror_state(ssL); end
    srR = interp_state(safe_field(r, 'states_roll_R'),  fl); if isempty(srR), srR = mirror_state(srL); end
    stR = combine_state(st0R, shR, ssR, srR);

    rk0L = safe_cell(r, 'rocker_heave', r.zero_wheel);
    rk0R = safe_cell(r, 'rocker_heave_R', r.zero_wheel);
    rkL  = combine_struct(rk0L, interp_struct(safe_field(r, 'rocker_heave'), fz), ...
                                interp_struct(safe_field(r, 'rocker_roll_L'), fl));
    rkR  = combine_struct(rk0R, interp_struct(safe_field(r, 'rocker_heave_R'), fz), ...
                                interp_struct(safe_field(r, 'rocker_roll_R'), fl));

    arb0 = safe_cell(r, 'arb_heave', r.zero_wheel);
    arb_st = combine_struct(arb0, interp_struct(safe_field(r, 'arb_heave'), fz), ...
                                  interp_struct(safe_field(r, 'arb_roll'), fl));

    if isfield(r, 'RC_heave') && ~isempty(r.RC_heave)
        rc_pt = interp_vec(r.RC_heave, fz);
    else
        rc_pt = [st0L.CP(1), 0, interp_val(r.RC_Z, fz)];
    end
end

function v = interp_val(arr, fi)
    n = numel(arr);
    fi = max(1, min(n, fi));
    i0 = floor(fi); i1 = min(n, i0 + 1); t = fi - i0;
    v = (1 - t) * arr(i0) + t * arr(i1);
end

function v = interp_vec(mat, fi)
    n = size(mat, 1);
    fi = max(1, min(n, fi));
    i0 = floor(fi); i1 = min(n, i0 + 1); t = fi - i0;
    v = (1 - t) * mat(i0, :) + t * mat(i1, :);
end

function c = safe_field(s, fn)
    if isfield(s, fn), c = s.(fn); else, c = {}; end
end

function v = safe_cell(s, fn, idx)
    v = [];
    if isfield(s, fn) && ~isempty(s.(fn)) && idx >= 1 && idx <= numel(s.(fn))
        v = s.(fn){idx};
    end
end

function st = mirror_state(s)
    st = s;
    if isempty(s), return; end
    st.C_cur(:,2) = -s.C_cur(:,2);
    st.K_cur(:,2) = -s.K_cur(:,2);
    st.WC(2)      = -s.WC(2);
    st.CP(2)      = -s.CP(2);
    if isfield(s, 'front_ic') && numel(s.front_ic) == 3
        st.front_ic = [s.front_ic(1), -s.front_ic(2), s.front_ic(3)];
    end
    if isfield(s, 'side_ic') && numel(s.side_ic) == 3
        st.side_ic = [s.side_ic(1), -s.side_ic(2), s.side_ic(3)];
    end
    st.R          = diag([1 -1 1]) * s.R * diag([1 -1 1]);
end

function st = interp_state(cells, fi)
    st = [];
    if isempty(cells), return; end
    n = numel(cells);
    fi = max(1, min(n, fi));
    i0 = floor(fi); i1 = min(n, i0 + 1); t = fi - i0;
    s0 = cells{i0}; s1 = cells{i1};
    if isempty(s0) || ~s0.ok, st = s1; return; end
    if isempty(s1) || ~s1.ok || t < 1e-6, st = s0; return; end
    st = s0;
    st.C_cur = (1 - t) * s0.C_cur + t * s1.C_cur;
    st.K_cur = (1 - t) * s0.K_cur + t * s1.K_cur;
    st.WC    = (1 - t) * s0.WC    + t * s1.WC;
    st.CP    = (1 - t) * s0.CP    + t * s1.CP;
    if isfield(s0, 'front_ic') && isfield(s1, 'front_ic')
        st.front_ic = (1 - t) * s0.front_ic + t * s1.front_ic;
    end
    if isfield(s0, 'side_ic') && isfield(s1, 'side_ic')
        st.side_ic = (1 - t) * s0.side_ic + t * s1.side_ic;
    end
    [U, ~, V] = svd((1 - t) * s0.R + t * s1.R);
    st.R = U * V';
end

function st = combine_state(s0, sh, ss, sr)
    st = s0;
    if isempty(s0), return; end
    if ~isempty(sh) && sh.ok
        st.C_cur = st.C_cur + (sh.C_cur - s0.C_cur);
        st.K_cur = st.K_cur + (sh.K_cur - s0.K_cur);
        st.WC    = st.WC    + (sh.WC    - s0.WC);
        st.CP    = st.CP    + (sh.CP    - s0.CP);
        if isfield(st, 'front_ic') && isfield(sh, 'front_ic') && all(isfinite(sh.front_ic))
            st.front_ic = st.front_ic + (sh.front_ic - s0.front_ic);
        end
        if isfield(st, 'side_ic') && isfield(sh, 'side_ic') && all(isfinite(sh.side_ic))
            st.side_ic = st.side_ic + (sh.side_ic - s0.side_ic);
        end
        st.R     = sh.R * (s0.R' * st.R);
    end
    if ~isempty(ss) && ss.ok
        st.C_cur = st.C_cur + (ss.C_cur - s0.C_cur);
        st.K_cur = st.K_cur + (ss.K_cur - s0.K_cur);
        st.WC    = st.WC    + (ss.WC    - s0.WC);
        st.CP    = st.CP    + (ss.CP    - s0.CP);
        if isfield(st, 'front_ic') && isfield(ss, 'front_ic') && all(isfinite(ss.front_ic))
            st.front_ic = st.front_ic + (ss.front_ic - s0.front_ic);
        end
        if isfield(st, 'side_ic') && isfield(ss, 'side_ic') && all(isfinite(ss.side_ic))
            st.side_ic = st.side_ic + (ss.side_ic - s0.side_ic);
        end
        st.R     = ss.R * (s0.R' * st.R);
    end
    if ~isempty(sr) && sr.ok
        st.C_cur = st.C_cur + (sr.C_cur - s0.C_cur);
        st.K_cur = st.K_cur + (sr.K_cur - s0.K_cur);
        st.WC    = st.WC    + (sr.WC    - s0.WC);
        st.CP    = st.CP    + (sr.CP    - s0.CP);
        if isfield(st, 'front_ic') && isfield(sr, 'front_ic') && all(isfinite(sr.front_ic))
            st.front_ic = st.front_ic + (sr.front_ic - s0.front_ic);
        end
        if isfield(st, 'side_ic') && isfield(sr, 'side_ic') && all(isfinite(sr.side_ic))
            st.side_ic = st.side_ic + (sr.side_ic - s0.side_ic);
        end
        st.R     = sr.R * (s0.R' * st.R);
    end
end

function out = interp_struct(cells, fi)
    out = [];
    if isempty(cells), return; end
    n = numel(cells);
    fi = max(1, min(n, fi));
    i0 = floor(fi); i1 = min(n, i0 + 1); t = fi - i0;
    s0 = cells{i0}; s1 = cells{i1};
    if isempty(s0), out = s1; return; end
    if isempty(s1) || t < 1e-6, out = s0; return; end
    out = s0;
    fns = fieldnames(s0);
    for k = 1:numel(fns)
        out.(fns{k}) = (1 - t) * s0.(fns{k}) + t * s1.(fns{k});
    end
end

function out = combine_struct(s0, sh, sr)
    out = s0;
    if isempty(s0), return; end
    fns = fieldnames(s0);
    if ~isempty(sh)
        for k = 1:numel(fns), out.(fns{k}) = out.(fns{k}) + (sh.(fns{k}) - s0.(fns{k})); end
    end
    if ~isempty(sr)
        for k = 1:numel(fns), out.(fns{k}) = out.(fns{k}) + (sr.(fns{k}) - s0.(fns{k})); end
    end
end

function [items, def4] = get_curve_options(out, settings)
    anti_lbl = 'Anti-Dive (Heave)';
    if strcmpi(settings.AntiPitchMode, 'squat'), anti_lbl = 'Anti-Squat (Heave)'; end

    items = {'Camber (Heave)', 'Toe (Heave)', 'Roll Center Z (Heave)', anti_lbl, ...
             'Camber (Steer)', 'Toe (Steer)', 'KPI (Steer)', 'Caster (Steer)', ...
             'Mechanical Trail (Steer)', 'Scrub Radius (Steer)', 'Ackermann (Steer)', 'Ackermann OptimumG ref. (Steer)', ...
             'Camber (Roll)', 'Toe (Roll)', ...
             'Rocker Motion Ratio (Heave)', 'Wheel Rate (Heave)', 'Ride Frequency (Heave)', 'Rocker Angle (Heave)', ...
             'ARB Motion Ratio (Heave)', 'ARB Wheel Rate (Heave)', 'ARB Blade Angle (Heave)', 'ARB Erőátadási Szög (Heave)'};

    switch out.stage
        case 'Rocker'
            def4 = {'Rocker Motion Ratio (Heave)', 'Wheel Rate (Heave)', 'Ride Frequency (Heave)', 'Rocker Angle (Heave)'};
        case 'ARB'
            def4 = {'ARB Motion Ratio (Heave)', 'ARB Wheel Rate (Heave)', 'ARB Blade Angle (Heave)', 'ARB Erőátadási Szög (Heave)'};
        otherwise
            def4 = {'Camber (Heave)', 'Toe (Heave)', 'Roll Center Z (Heave)', anti_lbl};
    end
end

function draw_one_plot(ax, cname, out, tgt, settings, ack_mode)
    if nargin < 6 || isempty(ack_mode), ack_mode = 'Előjeles (Milliken)'; end
    cla(ax); hold(ax, 'on'); grid(ax, 'on');
    ri = out.res_init; ro = out.res_opt;
    x = []; yi = []; yo = []; xt = []; yt = []; xl = ''; yl = '';

    switch cname
        case 'Camber (Heave)'
            x = ro.dz; yi = ri.Camber; yo = ro.Camber; xl = 'Rugóút Z [mm]'; yl = 'Camber [deg]';
            [xt, yt] = get_t(tgt, 'Camber');
        case 'Toe (Heave)'
            x = ro.dz; yi = ri.Toe; yo = ro.Toe; xl = 'Rugóút Z [mm]'; yl = 'Toe [deg]';
            [xt, yt] = get_t(tgt, 'Toe');
        case 'Roll Center Z (Heave)'
            x = ro.dz; yi = ri.RC_Z; yo = ro.RC_Z; xl = 'Rugóút Z [mm]'; yl = 'RC Z [mm]';
            [xt, yt] = get_t(tgt, 'RC_Z');
        case {'Anti-Dive (Heave)', 'Anti-Squat (Heave)'}
            x = ro.dz; yi = ri.AntiPitch; yo = ro.AntiPitch; xl = 'Rugóút Z [mm]'; yl = cname;
            nm = 'AntiDive'; if strcmpi(settings.AntiPitchMode, 'squat'), nm = 'AntiSquat'; end
            [xt, yt] = get_t(tgt, nm);
        case 'Camber (Steer)'
            x = ro.dy; yi = ri.Camber_Steer; yo = ro.Camber_Steer; xl = 'Kormánymű Y [mm]'; yl = 'Camber [deg]';
            [xt, yt] = get_t(tgt, 'Camber_Steer');
        case 'Toe (Steer)'
            x = ro.dy; yi = ri.Toe_Steer; yo = ro.Toe_Steer; xl = 'Kormánymű Y [mm]'; yl = 'Toe [deg]';
            [xt, yt] = get_t(tgt, 'Toe_Steer');
        case 'KPI (Steer)'
            x = ro.dy; yi = ri.KPI; yo = ro.KPI; xl = 'Kormánymű Y [mm]'; yl = 'KPI [deg]';
            [xt, yt] = get_t(tgt, 'KPI');
        case 'Caster (Steer)'
            x = ro.dy; yi = ri.Caster; yo = ro.Caster; xl = 'Kormánymű Y [mm]'; yl = 'Caster [deg]';
            [xt, yt] = get_t(tgt, 'Caster');
        case 'Mechanical Trail (Steer)'
            x = ro.dy; yi = ri.MechTrail; yo = ro.MechTrail; xl = 'Kormánymű Y [mm]'; yl = 'Trail [mm]';
            [xt, yt] = get_t(tgt, 'MechTrail');
        case 'Scrub Radius (Steer)'
            x = ro.dy; yi = ri.Scrub; yo = ro.Scrub; xl = 'Kormánymű Y [mm]'; yl = 'Scrub [mm]';
            [xt, yt] = get_t(tgt, 'Scrub');
        case 'Ackermann (Steer)'
            x = ro.dy; xl = 'Kormánymű Y [mm]';
            if strcmp(ack_mode, 'OptimumKinematics')
                yl = 'Ackermann (OptimumKinematics) [%]';
                if isfield(ri, 'Ackermann_OptG'), yi = ri.Ackermann_OptG; end
                if isfield(ro, 'Ackermann_OptG'), yo = ro.Ackermann_OptG; end
            else
                yi = ri.Ackermann; yo = ro.Ackermann;
                yl = 'Ackermann (Előjeles / Milliken) [%]';
                [xt, yt] = get_t(tgt, 'Ackermann');
            end
        case 'Ackermann OptimumG ref. (Steer)'
            x = ro.dy; xl = 'Kormánymű Y [mm]'; yl = 'Ackermann (OptimumKinematics) [%]';
            if isfield(ri, 'Ackermann_OptG'), yi = ri.Ackermann_OptG; end
            if isfield(ro, 'Ackermann_OptG'), yo = ro.Ackermann_OptG; end
        case 'Camber (Roll)'
            x = ro.droll; yi = ri.Camber_Roll; yo = ro.Camber_Roll; xl = 'Roll [deg]'; yl = 'Camber [deg]';
            [xt, yt] = get_t(tgt, 'Camber_Roll');
        case 'Toe (Roll)'
            x = ro.droll; yi = ri.Toe_Roll; yo = ro.Toe_Roll; xl = 'Roll [deg]'; yl = 'Toe [deg]';
            [xt, yt] = get_t(tgt, 'Toe_Roll');
        case 'Rocker Motion Ratio (Heave)'
            x = ro.dz; yi = ri.MR; yo = ro.MR; xl = 'Rugóút Z [mm]'; yl = 'Motion Ratio [-]';
            [xt, yt] = get_t(tgt, 'Motion_Ratio');
        case 'Wheel Rate (Heave)'
            x = ro.dz; yi = ri.WheelRate; yo = ro.WheelRate; xl = 'Rugóút Z [mm]'; yl = 'Wheel Rate [N/mm]';
        case 'Ride Frequency (Heave)'
            x = ro.dz; yi = ri.RideFreq; yo = ro.RideFreq; xl = 'Rugóút Z [mm]'; yl = 'Ride Freq [Hz]';
        case 'Rocker Angle (Heave)'
            x = ro.dz; yi = ri.RockerAngle; yo = ro.RockerAngle; xl = 'Rugóút Z [mm]'; yl = 'Rocker szög [deg]';
        case 'ARB Motion Ratio (Heave)'
            x = ro.dz; yi = ri.ARB_MR; yo = ro.ARB_MR; xl = 'Rugóút Z [mm]'; yl = 'ARB MR [mm/mm]';
            [xt, yt] = get_t(tgt, 'ARB_Motion_Ratio');
        case 'ARB Wheel Rate (Heave)'
            x = ro.dz; xl = 'Rugóút Z [mm]';
            k_bar = 0;
            if isfield(settings, 'ARBStiffness') && settings.ARBStiffness > 0
                k_bar = settings.ARBStiffness;
            end
            if k_bar > 0
                yl = 'ARB Wheel Rate [N/mm]';
                if isfield(ri, 'ARB_WheelRate'), yi = ri.ARB_WheelRate; else, yi = k_bar ./ (ri.ARB_MR.^2); end
                if isfield(ro, 'ARB_WheelRate'), yo = ro.ARB_WheelRate; else, yo = k_bar ./ (ro.ARB_MR.^2); end
            else
                yl = 'Relatív ARB Wheel Rate (1/MR^2)';
                if isfield(ri, 'ARB_WheelRate'), yi = ri.ARB_WheelRate; else, yi = 1 ./ (ri.ARB_MR.^2); end
                if isfield(ro, 'ARB_WheelRate'), yo = ro.ARB_WheelRate; else, yo = 1 ./ (ro.ARB_MR.^2); end
            end
            [xt, y_mr] = get_t(tgt, 'ARB_Motion_Ratio');
            if ~isempty(y_mr)
                if k_bar > 0, yt = k_bar ./ (y_mr.^2); else, yt = 1 ./ (y_mr.^2); end
            end
        case 'ARB Blade Angle (Heave)'
            x = ro.dz; yi = ri.ARB_Angle; yo = ro.ARB_Angle; xl = 'Rugóút Z [mm]'; yl = 'ARB Blade [deg]';
        case 'ARB Erőátadási Szög (Heave)'
            x = ro.dz; xl = 'Rugóút Z [mm]'; yl = '3D Erőátadási szög [deg]';
            if isfield(ri, 'ARB_TransAngle'), yi = ri.ARB_TransAngle; end
            if isfield(ro, 'ARB_TransAngle'), yo = ro.ARB_TransAngle; end
            if isfield(settings, 'ARBMinTransAngle') && isfinite(settings.ARBMinTransAngle)
                yline(ax, settings.ARBMinTransAngle, 'k--', 'LineWidth', 1.4, 'DisplayName', 'Min. korlát');
            end
    end

    if ~isempty(xt) && ~isempty(yt)
        plot(ax, xt, yt, 'k--', 'LineWidth', 1.8, 'DisplayName', 'Cél');
    end
    if ~isempty(yi) && any(isfinite(yi))
        plot(ax, x, yi, 'b-', 'LineWidth', 1.4, 'DisplayName', 'Kezdeti');
    end
    if ~isempty(yo) && any(isfinite(yo))
        plot(ax, x, yo, 'r-', 'LineWidth', 2.0, 'DisplayName', 'Optimalizált');
    end
    xlabel(ax, xl); ylabel(ax, yl); title(ax, cname, 'FontSize', 11, 'FontWeight', 'bold');
    legend(ax, 'Location', 'best');
end

function [xt, yt] = get_t(tgt, field)
    xt = []; yt = [];
    if ~isempty(tgt) && isfield(tgt, 'curves') && isfield(tgt.curves, field)
        xt = tgt.curves.(field).x;
        yt = tgt.curves.(field).y;
    end
end
