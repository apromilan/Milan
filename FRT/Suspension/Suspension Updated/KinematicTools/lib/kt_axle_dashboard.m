function [fig, api] = kt_axle_dashboard(res, parent_container, opts)
%KT_AXLE_DASHBOARD Tengely eredmenyek megjelenitese tobb oldalas uifigure-ben
%   (vagy egy megadott szulo kontenerben). Teljesen csendes.
%   opts.idx / opts.tab : kezdo csuszka-allapot es kivalasztott ful (ujraepiteskor).
%   api.get_state()     : az aktualis allapot (idx, tab) lekerdezese.

    if nargin < 3 || isempty(opts), opts = struct(); end

    if ~isfield(res, 'tables') || isempty(res.tables)
        res.tables = kt_build_result_tables(res);
    end

    st = res.settings;
    wt = res.wheel_travel_range; sr = res.steering_range; rr = res.roll_range;

    % Interpolaciohoz: a racs es az elore permutalt pozicio-tombok ([nW nS nR nP 3]).
    Dintp = struct('wt', wt(:), 'steer', sr(:), 'roll', rr(:));
    posL_perm = permute(res.L.positions, [3 4 5 1 2]);
    posR_perm = permute(res.R.positions, [3 4 5 1 2]);
    P_all = [reshape(permute(res.L.positions, [1 3 4 5 2]), [], 3); ...
             reshape(permute(res.R.positions, [1 3 4 5 2]), [], 3); reshape(res.arb_hist, [], 3)];
    WC_all = [reshape(res.L.wheel_center, [], 3); reshape(res.R.wheel_center, [], 3)];
    [xl, yl, zl] = kt_auto_axis_limits(P_all, WC_all, st.wheel_radius, st.tire_width);
    [Xf, Yf] = meshgrid(linspace(xl(1), xl(2), 12), linspace(yl(1), yl(2), 12));

    if strcmp(res.model, 'DAA'), mdl = 'Double A-arm'; else, mdl = 'Multilink'; end
    if nargin < 2 || isempty(parent_container)
        fig = uifigure('Name', sprintf('%s – %s tengely (%s), bal + jobb oldal', res.name, mdl, res.axle), ...
            'WindowState', 'maximized');
        host = fig;
    else
        fig = ancestor(parent_container, 'figure');
        host = parent_container;
    end

    gl_main = uigridlayout(host, [2, 1]);
    gl_main.RowHeight = {'1x', 190};
    gl_main.Padding = [4 4 4 4]; gl_main.RowSpacing = 4;

    tg = uitabgroup(gl_main);
    tg.Layout.Row = 1; tg.Layout.Column = 1;

    pnl_ctrl = uipanel(gl_main, 'BorderType', 'line');
    pnl_ctrl.Layout.Row = 2; pnl_ctrl.Layout.Column = 1;

    % --- 1. FUL: 3D NEZET ---
    tab3d = uitab(tg, 'Title', '3D nézet (Bal + Jobb)');
    g3d = uigridlayout(tab3d, [1, 3]);
    g3d.ColumnWidth = {240, '1x', 240};
    g3d.Padding = [6 6 6 6]; g3d.ColumnSpacing = 6;

    gl_left = uigridlayout(g3d, [2, 1]);
    gl_left.Layout.Row = 1; gl_left.Layout.Column = 1;
    gl_left.RowHeight = {58, '1x'}; gl_left.Padding = [0 0 0 0];
    lbl_rc = uilabel(gl_left, 'Text', 'Roll Center Height: -', 'FontSize', 13, ...
        'FontWeight', 'bold', 'BackgroundColor', [0.92 0.94 0.98], 'HorizontalAlignment', 'center');
    lbl_rc.Layout.Row = 1; lbl_rc.Layout.Column = 1;
    tbl_L = uitable(gl_left, 'ColumnName', {'LEFT Paraméter', 'Érték'}, 'ColumnWidth', {'6x', '5x'}, 'RowName', {});
    tbl_L.Layout.Row = 2; tbl_L.Layout.Column = 1;

    gl_ax_host = uigridlayout(g3d, [2, 1]);
    gl_ax_host.Layout.Row = 1; gl_ax_host.Layout.Column = 2;
    gl_ax_host.RowHeight = {30, '1x'}; gl_ax_host.Padding = [0 0 0 0]; gl_ax_host.RowSpacing = 2;

    gl_vbar = uigridlayout(gl_ax_host, [1, 5]);
    gl_vbar.Layout.Row = 1; gl_vbar.Layout.Column = 1;
    gl_vbar.ColumnWidth = {'1x', 65, 65, 65, 65}; gl_vbar.Padding = [0 0 0 0]; gl_vbar.ColumnSpacing = 4;
    uilabel(gl_vbar, 'Text', '3D Nézet:', 'FontSize', 12, 'FontWeight', 'bold');
    btn_top   = uibutton(gl_vbar, 'push', 'Text', 'Top',   'FontSize', 11, 'FontWeight', 'bold');
    btn_side  = uibutton(gl_vbar, 'push', 'Text', 'Side',  'FontSize', 11, 'FontWeight', 'bold');
    btn_front = uibutton(gl_vbar, 'push', 'Text', 'Front', 'FontSize', 11, 'FontWeight', 'bold');
    btn_3d    = uibutton(gl_vbar, 'push', 'Text', '3D',    'FontSize', 11, 'FontWeight', 'bold');

    ax = uiaxes(gl_ax_host);
    ax.Layout.Row = 2; ax.Layout.Column = 1;
    hold(ax, 'on'); grid(ax, 'on'); axis(ax, 'equal');
    xlabel(ax, 'X [mm]'); ylabel(ax, 'Y [mm]'); zlabel(ax, 'Z [mm]');
    xlim(ax, xl); ylim(ax, yl); zlim(ax, zl);
    kt_setup_3d_view(ax, [120, 22]);
    btn_top.ButtonPushedFcn   = @(~, ~) view(ax, [0, 90]);
    btn_side.ButtonPushedFcn  = @(~, ~) view(ax, [0, 0]);
    btn_front.ButtonPushedFcn = @(~, ~) view(ax, [90, 0]);
    btn_3d.ButtonPushedFcn    = @(~, ~) view(ax, [120, 22]);
    lighting(ax, 'gouraud'); material(ax, 'dull');
    light('Parent', ax, 'Position', [1 1 1], 'Style', 'infinite');
    surf(ax, Xf, Yf, zeros(size(Xf)), 'FaceColor', [0.92 0.94 0.98], 'EdgeColor', 'none', 'FaceAlpha', 0.45, ...
        'HandleVisibility', 'off', 'PickableParts', 'none');
    sc_ax = kt_scene(ax);

    tbl_R = uitable(g3d, 'ColumnName', {'RIGHT Paraméter', 'Érték'}, 'ColumnWidth', {'6x', '5x'}, 'RowName', {});
    tbl_R.Layout.Row = 1; tbl_R.Layout.Column = 3;

    % --- 2-6. FUL: GORBEK ---
    upd_curves = kt_curve_tabs(tg, res, {'L', 'R'});

    % --- 7. FUL: 3x3 TABLAZATOK (BAL & JOBB) ---
    tab_3x3 = uitab(tg, 'Title', '3x3 Táblázatok (L & R)');
    g3 = uigridlayout(tab_3x3, [1, 2]); g3.Padding = [8 8 8 8]; g3.ColumnSpacing = 10;
    p3L = uipanel(g3, 'Title', 'Bal kerék (Left) 3x3', 'FontWeight', 'bold');
    p3L.Layout.Row = 1; p3L.Layout.Column = 1;
    g3L = uigridlayout(p3L, [1, 1]); g3L.Padding = [4 4 4 4];
    uitable(g3L, 'Data', kt_fmt3(res.tables.matrix_3x3_L), ...
        'ColumnName', {'Kormányzás', 'Paraméter', 'Compression', 'Static', 'Rebound'}, 'RowName', {});

    p3R = uipanel(g3, 'Title', 'Jobb kerék (Right) 3x3', 'FontWeight', 'bold');
    p3R.Layout.Row = 1; p3R.Layout.Column = 2;
    g3R = uigridlayout(p3R, [1, 1]); g3R.Padding = [4 4 4 4];
    uitable(g3R, 'Data', kt_fmt3(res.tables.matrix_3x3_R), ...
        'ColumnName', {'Kormányzás', 'Paraméter', 'Compression', 'Static', 'Rebound'}, 'RowName', {});

    % --- 8. FUL: SAROKERTEKEK & ARB RIPORT ---
    tab_rep = uitab(tg, 'Title', 'Sarokértékek & ARB Riport');
    build_axle_report_tab(tab_rep, res);

    init_idx = [];
    if isfield(opts, 'idx'), init_idx = opts.idx; end
    ctl = kt_dashboard_controls(pnl_ctrl, res, @update_all, init_idx);
    if isfield(opts, 'tab') && opts.tab >= 1 && opts.tab <= numel(tg.Children)
        tg.SelectedTab = tg.Children(opts.tab);
    end
    ctl.refresh();

    api.get_state = @() struct('idx', ctl.get(), 'tab', find(tg.Children == tg.SelectedTab, 1));

    function update_all(iz, ir, iroll, is_preview)
        if nargin < 4, is_preview = false; end
        if is_preview
            % Huzas kozben: tort indexeket valodi ertekekre valtunk es trilinearisan
            % interpolalunk (sima mozgas), mint a Full Vehicle dashboard.
            wt_q = idx2val(wt, iz);
            st_q = idx2val(sr, ir);
            ro_q = idx2val(rr, iroll);
            istate = interp_state(wt_q, st_q, ro_q);
            lbl_rc.Text = sprintf('Roll Center Height:\n%.1f mm', istate.rc(3));

            sc_ax.begin();
            kt_draw_axle_state(sc_ax, res, round(iz), round(ir), round(iroll), istate);
            sc_ax.finish();
            title(ax, sprintf('%s %s | Travel %.1f mm | Rack %.1f mm | Roll %.1f°', res.axle, mdl, ...
                wt_q, st_q, ro_q));
        else
            rc = reshape(res.roll_center(iz, ir, iroll, :), 1, 3);
            lbl_rc.Text = sprintf('Roll Center Height:\n%.1f mm', rc(3));
            tbl_L.Data = side_rows(res.L, iz, ir, iroll, true);
            tbl_R.Data = side_rows(res.R, iz, ir, iroll, false);

            sc_ax.begin();
            kt_draw_axle_state(sc_ax, res, iz, ir, iroll);
            sc_ax.finish();
            title(ax, sprintf('%s %s | Travel %.1f mm | Rack %.1f mm | Roll %.1f°', res.axle, mdl, ...
                wt(iz), sr(ir), rr(iroll)));
            upd_curves(iz, ir, iroll);
        end
    end

    function v = idx2val(vec, fi)
        % Tort racs-index -> valodi ertek linearis interpolacioval.
        nv = numel(vec);
        fi = max(1, min(nv, fi));
        i0 = floor(fi); i1 = min(nv, i0 + 1); t = fi - i0;
        v = (1 - t) * vec(i0) + t * vec(i1);
    end

    function istate = interp_state(wt_q, st_q, ro_q)
        % Elore kiszamolt interpolalt allapot a huzas kozbeni rajzhoz.
        nP = size(res.L.positions, 1);
        istate.P_L = reshape(kt_interp_state(posL_perm, Dintp, wt_q, st_q, ro_q), nP, 3);
        istate.P_R = reshape(kt_interp_state(posR_perm, Dintp, wt_q, st_q, ro_q), nP, 3);
        istate.n_L = interp_normal(res.L, wt_q, st_q, ro_q);
        istate.n_R = interp_normal(res.R, wt_q, st_q, ro_q);
        istate.cp_L  = reshape(kt_interp_state(res.L.contact_patch, Dintp, wt_q, st_q, ro_q), 1, 3);
        istate.cp_R  = reshape(kt_interp_state(res.R.contact_patch, Dintp, wt_q, st_q, ro_q), 1, 3);
        istate.fic_L = reshape(kt_interp_state(res.L.front_ic, Dintp, wt_q, st_q, ro_q), 1, 3);
        istate.fic_R = reshape(kt_interp_state(res.R.front_ic, Dintp, wt_q, st_q, ro_q), 1, 3);
        istate.rc = reshape(kt_interp_state(res.roll_center, Dintp, wt_q, st_q, ro_q), 1, 3);
        istate.arb = []; istate.D_L = []; istate.D_R = [];
        if res.has_arb
            Parb = reshape(kt_interp_state(res.arb_hist, Dintp, wt_q, st_q, ro_q), 6, 3);
            if all(isfinite(Parb(:)))
                istate.arb = Parb;
                istate.D_L = Parb(1, :);
                istate.D_R = Parb(4, :);
            end
        end
    end

    function n = interp_normal(S, wt_q, st_q, ro_q)
        % Interpolalt forgatasi matrix SVD-vel ujra-ortonormalizalva (mint a vehicle dash).
        R_raw = kt_interp_state(S.R_hist, Dintp, wt_q, st_q, ro_q);
        [U, ~, V] = svd(R_raw);
        Rm = U * V';
        if det(Rm) < 0
            U(:, 3) = -U(:, 3);
            Rm = U * V';
        end
        n = Rm * S.initial_normal; n = n / max(norm(n), 1e-12);
    end

    function rows = side_rows(S, iz, ir, iroll, with_twist)
        cp = reshape(S.contact_patch(iz, ir, iroll, :), 1, 3);
        rows = {
            'Camber',     sprintf('%.2f°', S.camber(iz, ir, iroll));
            'Toe',        sprintf('%.2f°', S.toe(iz, ir, iroll));
            'KPI',        sprintf('%.2f°', S.kpi(iz, ir, iroll));
            'Caster',     sprintf('%.2f°', S.caster(iz, ir, iroll));
            'Scrub',      sprintf('%.1f mm', S.scrub_radius(iz, ir, iroll));
            'Trail',      sprintf('%.1f mm', S.mechanical_trail(iz, ir, iroll));
            'Damper',     sprintf('%.1f mm', S.damper_length(iz, ir, iroll));
            'Rocker',     sprintf('%.2f°', S.rocker_angle(iz, ir, iroll));
            'Half-track', sprintf('%.1f mm', S.half_track(iz, ir, iroll));
            'Contact patch', sprintf('[%.1f, %.1f, %.1f]', cp(1), cp(2), cp(3))};
        if res.has_arb
            rows(end+1, :) = {'ARB blade', sprintf('%.2f°', S.arb_phi(iz, ir, iroll))}; %#ok<AGROW>
            if with_twist
                rows(end+1, :) = {sprintf('ARB twist (%s)', res.arb.type), sprintf('%.2f°', res.arb_twist(iz, ir, iroll))}; %#ok<AGROW>
            end
        end
    end

    function rows = side_rows_interp(S, wt_q, st_q, ro_q, with_twist)
        % Ugyanaz, mint side_rows, de interpolalt skalar metrikakkal (huzas kozben).
        g = @(f) kt_interp_state(S.(f), Dintp, wt_q, st_q, ro_q);
        cp = reshape(kt_interp_state(S.contact_patch, Dintp, wt_q, st_q, ro_q), 1, 3);
        rows = {
            'Camber',     sprintf('%.2f°', g('camber'));
            'Toe',        sprintf('%.2f°', g('toe'));
            'KPI',        sprintf('%.2f°', g('kpi'));
            'Caster',     sprintf('%.2f°', g('caster'));
            'Scrub',      sprintf('%.1f mm', g('scrub_radius'));
            'Trail',      sprintf('%.1f mm', g('mechanical_trail'));
            'Damper',     sprintf('%.1f mm', g('damper_length'));
            'Rocker',     sprintf('%.2f°', g('rocker_angle'));
            'Half-track', sprintf('%.1f mm', g('half_track'));
            'Contact patch', sprintf('[%.1f, %.1f, %.1f]', cp(1), cp(2), cp(3))};
        if res.has_arb
            rows(end+1, :) = {'ARB blade', sprintf('%.2f°', g('arb_phi'))}; %#ok<AGROW>
            if with_twist
                rows(end+1, :) = {sprintf('ARB twist (%s)', res.arb.type), ...
                    sprintf('%.2f°', kt_interp_state(res.arb_twist, Dintp, wt_q, st_q, ro_q))}; %#ok<AGROW>
            end
        end
    end
end

function build_axle_report_tab(tab, res)
    g = uigridlayout(tab, [1, 2]);
    g.ColumnWidth = {'1.4x', '1x'};
    g.Padding = [10 10 10 10]; g.ColumnSpacing = 10;

    pnl_c = uipanel(g, 'Title', 'Sarokérték táblázatok (Bal / Jobb)', 'FontWeight', 'bold');
    pnl_c.Layout.Row = 1; pnl_c.Layout.Column = 1;
    gc = uigridlayout(pnl_c, [2, 1]); gc.RowHeight = {36, '1x'}; gc.Padding = [6 6 6 6];

    gbar = uigridlayout(gc, [1, 4]);
    gbar.Layout.Row = 1; gbar.Layout.Column = 1;
    gbar.ColumnWidth = {90, 180, 70, 120}; gbar.Padding = [0 0 0 0];
    uilabel(gbar, 'Text', 'Paraméter:', 'FontWeight', 'bold');
    corners_L = res.tables.corner_L;
    dd_p = uidropdown(gbar, 'Items', {corners_L.name}, 'Value', corners_L(1).name);
    uilabel(gbar, 'Text', 'Oldal:', 'FontWeight', 'bold');
    dd_s = uidropdown(gbar, 'Items', {'Bal (L)', 'Jobb (R)'}, 'Value', 'Bal (L)');

    tbl_c = uitable(gc, 'ColumnName', corners_L(1).cols, 'RowName', corners_L(1).rows, 'FontSize', 13);
    tbl_c.Layout.Row = 2; tbl_c.Layout.Column = 1;

    dd_p.ValueChangedFcn = @(~, ~) refresh_c();
    dd_s.ValueChangedFcn = @(~, ~) refresh_c();
    refresh_c();

    pnl_r = uipanel(g, 'Title', 'Tengely & ARB Riport', 'FontWeight', 'bold');
    pnl_r.Layout.Row = 1; pnl_r.Layout.Column = 2;
    gr = uigridlayout(pnl_r, [1, 1]); gr.Padding = [6 6 6 6];
    lines = {};
    if isfield(res, 'reports') && isstruct(res.reports)
        rep = res.reports;
        if isfield(rep, 'static_residual_L')
            lines{end+1} = sprintf('Statikus residual norma (L / R): %.3e / %.3e', rep.static_residual_L, rep.static_residual_R);
        end
        if isfield(rep, 'static_summary')
            lines{end+1} = rep.static_summary;
        end
        if isfield(rep, 'arb_report') && isstruct(rep.arb_report)
            lines{end+1} = rep.arb_report.summary;
        end
        if isfield(rep, 'warnings') && ~isempty(rep.warnings)
            lines{end+1} = '--- Figyelmeztetések ---';
            for w = 1:numel(rep.warnings)
                lines{end+1} = ['! ' rep.warnings{w}]; %#ok<AGROW>
            end
        end
    end
    if isempty(lines)
        lines = {'Nincs külön figyelmeztetés.'};
    end
    uitextarea(gr, 'Value', lines, 'Editable', 'off', 'FontSize', 12);

    function refresh_c()
        if strcmp(dd_s.Value, 'Jobb (R)')
            clist = res.tables.corner_R;
        else
            clist = res.tables.corner_L;
        end
        idx = find(strcmp({clist.name}, dd_p.Value), 1);
        if ~isempty(idx)
            tbl_c.Data = kt_fmt3(clist(idx).values);
        end
    end
end
