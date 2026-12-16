function [fig, api] = kt_quarter_dashboard(res, parent_container, opts)
%KT_QUARTER_DASHBOARD Negyedauto eredmenyek megjelenitese tobb oldalas uifigure-ben
%   (vagy egy megadott szulo kontenerben). Teljesen csendes (nem ir a konzolra).
%   opts.idx / opts.tab : kezdo csuszka-allapot es kivalasztott ful (ujraepiteskor).
%   api.get_state()     : az aktualis allapot (idx, tab) lekerdezese.

    if nargin < 3 || isempty(opts), opts = struct(); end

    if ~isfield(res, 'tables') || isempty(res.tables)
        res.tables = kt_build_result_tables(res);
    end

    S = res.L; spec = res.draw; st = res.settings;
    zw = res.zero_wheel; zs = res.zero_steer;
    wt = res.wheel_travel_range; sr = res.steering_range; rr = res.roll_range;
    n0 = S.initial_normal;

    % Interpolaciohoz: elore permutalt pozicio-tomb ([nW nS nR nP 3]) es a racs.
    Dintp = struct('wt', wt(:), 'steer', sr(:), 'roll', rr(:));
    pos_perm = permute(S.positions, [3 4 5 1 2]);  % [nW nS (1) nP 3]
    ro_static = rr(1);                              % negyedautonal a roll fix

    WC0 = S.positions(spec.wc, :, zw, zs);
    allP = reshape(permute(S.positions, [1 3 4 5 2]), [], 3);
    lim.x = WC0(1) + [-500 500];
    lim.y = [0, max([800, ceil(max(allP(:, 2)) + 50), ceil(WC0(2) + st.tire_width/2 + 100)])];
    lim.z = [-50, max(700, ceil(max(allP(:, 3)) + 50))];
    lim.floor_x = WC0(1) + [-450 450];
    lim.floor_y = [-150, lim.y(2) - 50];

    if strcmp(res.model, 'DAA'), mdl = 'Double A-arm'; else, mdl = 'Multilink'; end
    if nargin < 2 || isempty(parent_container)
        fig = uifigure('Name', sprintf('%s – %s negyedautó (%s)', res.name, mdl, res.axle), ...
            'WindowState', 'maximized');
        host = fig;
    else
        fig = ancestor(parent_container, 'figure');
        host = parent_container;
    end

    gl_main = uigridlayout(host, [2, 1]);
    gl_main.RowHeight = {'1x', 132};
    gl_main.Padding = [4 4 4 4]; gl_main.RowSpacing = 4;

    tg = uitabgroup(gl_main);
    tg.Layout.Row = 1; tg.Layout.Column = 1;

    pnl_ctrl = uipanel(gl_main, 'BorderType', 'line');
    pnl_ctrl.Layout.Row = 2; pnl_ctrl.Layout.Column = 1;

    % --- 1. FUL: 3D NEZETEK + ELO ERTEKEK + UTKOZESVIZSGALAT ---
    tab3d = uitab(tg, 'Title', '3D nézet & Élő értékek');
    gl_3d = uigridlayout(tab3d, [1, 2]);
    gl_3d.ColumnWidth = {'2.2x', '1x'};
    gl_3d.Padding = [6 6 6 6]; gl_3d.ColumnSpacing = 8;

    gl_views = uigridlayout(gl_3d, [2, 2]);
    gl_views.Layout.Row = 1; gl_views.Layout.Column = 1;
    gl_views.Padding = [2 2 2 2]; gl_views.RowSpacing = 4; gl_views.ColumnSpacing = 4;

    vview = {[135 10], [0 90], [180 0], [90 0]};
    vname = {'3D view', 'Top view', 'Side view', 'Front view'};
    ax3 = gobjects(4, 1);
    for k = 1:4
        ax3(k) = uiaxes(gl_views);
        ax3(k).Layout.Row = ceil(k / 2);
        ax3(k).Layout.Column = mod(k - 1, 2) + 1;
        hold(ax3(k), 'on'); grid(ax3(k), 'on'); axis(ax3(k), 'equal');
        xlim(ax3(k), lim.x); ylim(ax3(k), lim.y); zlim(ax3(k), lim.z);
        xlabel(ax3(k), 'X [mm]'); ylabel(ax3(k), 'Y [mm]'); zlabel(ax3(k), 'Z [mm]');
        view(ax3(k), vview{k}(1), vview{k}(2)); box(ax3(k), 'on');
        lighting(ax3(k), 'gouraud'); material(ax3(k), 'dull');
        title(ax3(k), vname{k});
    end
    [Xfl, Yfl] = meshgrid(linspace(lim.floor_x(1), lim.floor_x(2), 30), linspace(lim.floor_y(1), lim.floor_y(2), 30));
    sc3 = cell(4, 1);
    for k = 1:4
        surf(ax3(k), Xfl, Yfl, zeros(size(Xfl)), 'FaceColor', [0.92 0.94 0.98], 'EdgeColor', 'none', ...
            'FaceAlpha', 0.45, 'FaceLighting', 'gouraud', 'HandleVisibility', 'off', 'PickableParts', 'none');
        light('Parent', ax3(k), 'Position', [1 1 1], 'Style', 'infinite');
        light('Parent', ax3(k), 'Position', [-1 -1 1], 'Style', 'infinite');
        sc3{k} = kt_scene(ax3(k));
    end

    gl_side = uigridlayout(gl_3d, [2, 1]);
    gl_side.Layout.Row = 1; gl_side.Layout.Column = 2;
    gl_side.RowHeight = {'1.35x', '1x'};
    gl_side.Padding = [2 2 2 2]; gl_side.RowSpacing = 6;

    pnl_state = uipanel(gl_side, 'Title', 'Aktuális kerékállás és pontkoordináták', 'FontWeight', 'bold');
    pnl_state.Layout.Row = 1; pnl_state.Layout.Column = 1;
    gs1 = uigridlayout(pnl_state, [1, 1]); gs1.Padding = [4 4 4 4];
    tbl_state = uitable(gs1, 'ColumnName', {'Paraméter / Pont', 'Érték'}, ...
        'ColumnWidth', {'6x', '5x'}, 'RowName', {});

    pnl_coll = uipanel(gl_side, 'Title', 'Összeérés-vizsgálat (aktuális állapot)', 'FontWeight', 'bold');
    pnl_coll.Layout.Row = 2; pnl_coll.Layout.Column = 1;
    gs2 = uigridlayout(pnl_coll, [1, 1]); gs2.Padding = [4 4 4 4];
    tbl_coll = uitable(gs2, 'ColumnName', {'Rúd', 'd_motor [mm]', 'd_felni [mm]', 'Állapot'}, ...
        'ColumnWidth', {65, 95, 95, '1x'}, 'RowName', {});

    % --- 2-6. FUL: GORBEK ---
    upd_curves = kt_curve_tabs(tg, res, {'L'});

    % --- 7. FUL: INSTANT AXIS ---
    tab_ia = uitab(tg, 'Title', 'Instant axis');
    gl_ia = uigridlayout(tab_ia, [1, 1]); gl_ia.Padding = [8 8 8 8];
    ax_ia = uiaxes(gl_ia);
    hold(ax_ia, 'on'); grid(ax_ia, 'on');
    axis(ax_ia, 'equal'); view(ax_ia, [-35, 20]);
    xlabel(ax_ia, 'X (mm)'); ylabel(ax_ia, 'Y (mm)'); zlabel(ax_ia, 'Z (mm)');
    xlim(ax_ia, WC0(1) + [-1000, 1000]); ylim(ax_ia, [-200, 1500]); zlim(ax_ia, [-100, 1000]);
    light('Parent', ax_ia, 'Position', [1 1 1], 'Style', 'infinite');
    sc_ia = kt_scene(ax_ia);

    % --- 8. FUL: 3x3 TABLAZATOK (EXCEL HELYETT) ---
    tab_3x3 = uitab(tg, 'Title', '3x3 Táblázat');
    g3 = uigridlayout(tab_3x3, [1, 1]); g3.Padding = [10 10 10 10];
    uitable(g3, 'Data', res.tables.matrix_3x3_L, ...
        'ColumnName', {'Kormányzás', 'Paraméter', 'Compression', 'Static', 'Rebound'}, ...
        'RowName', {}, 'FontSize', 12);

    % --- 9. FUL: SAROKERTEKEK & RIPORTOK ---
    tab_rep = uitab(tg, 'Title', 'Sarokértékek & Riportok');
    build_corner_and_report_tab(tab_rep, res, false);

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
            % Huzas kozben: tort indexeket valodi kerekut/kormany ertekre valtunk
            % es trilinearisan interpolalunk (sima mozgas), mint a Full Vehicle.
            wt_q = idx2val(wt, iz);
            st_q = idx2val(sr, ir);
            P = reshape(kt_interp_state(pos_perm, Dintp, wt_q, st_q, ro_static), size(S.positions, 1), 3);
            n = interp_normal(wt_q, st_q, ro_static);
            cc = [];
            for kk = 1:4
                sc3{kk}.begin();
                cc_tmp = kt_draw_quarter_view(sc3{kk}, P, n, res, lim);
                sc3{kk}.finish();
                if kk == 1, cc = cc_tmp; end
            end
            update_state_tables_interp(wt_q, st_q, P, cc);
            upd_curves(round(iz), round(ir), 1);
            draw_instant_axis_interp(wt_q, st_q, P, n);
        else
            % Veglegesitett allapot: pontos racs-indexeles.
            P = S.positions(:, :, iz, ir);
            R = reshape(S.R_hist(iz, ir, 1, :, :), 3, 3);
            n = R * n0; n = n / norm(n);
            cc = [];
            for kk = 1:4
                sc3{kk}.begin();
                cc_tmp = kt_draw_quarter_view(sc3{kk}, P, n, res, lim);
                sc3{kk}.finish();
                if kk == 1, cc = cc_tmp; end
            end
            update_state_tables(iz, ir, P, cc);
            upd_curves(iz, ir, 1);
            draw_instant_axis(iz, ir, P, n);
        end
    end

    function v = idx2val(vec, fi)
        % Tort racs-index -> valodi ertek linearis interpolacioval.
        nv = numel(vec);
        fi = max(1, min(nv, fi));
        i0 = floor(fi); i1 = min(nv, i0 + 1); t = fi - i0;
        v = (1 - t) * vec(i0) + t * vec(i1);
    end

    function n = interp_normal(wt_q, st_q, ro_q)
        % Interpolalt forgatasi matrix SVD-vel ujra-ortonormalizalva (mint a vehicle dash).
        R_raw = kt_interp_state(S.R_hist, Dintp, wt_q, st_q, ro_q);
        [U, ~, V] = svd(R_raw);
        Rm = U * V';
        if det(Rm) < 0
            U(:, 3) = -U(:, 3);
            Rm = U * V';
        end
        n = Rm * n0; n = n / max(norm(n), 1e-12);
    end

    function update_state_tables_interp(wt_q, st_q, P, cc)
        % Interpolalt elo-ertekek huzas kozben (a skalar metrikakat is interpolaljuk).
        base = @(f) S.(f)(zw, zs);
        d = @(f) kt_interp_state(S.(f), Dintp, wt_q, st_q, ro_static) - base(f);
        cp = reshape(kt_interp_state(S.contact_patch, Dintp, wt_q, st_q, ro_static), 1, 3);
        c = P(spec.wc, :); r = st.wheel_radius;
        rows = {
            'Wheel Travel',            sprintf('%.1f mm', wt_q);
            'Rack Displacement',       sprintf('%.1f mm', st_q);
            'Camber change',           sprintf('%.4f °', d('camber'));
            'Toe change',              sprintf('%.4f °', d('toe'));
            'Mechanical trail change', sprintf('%.4f mm', d('mechanical_trail'));
            'Caster angle change',     sprintf('%.4f °', d('caster'));
            'Scrub radius change',     sprintf('%.4f mm', d('scrub_radius'));
            'KPI change',              sprintf('%.4f °', d('kpi'));
            'Wheel upper',             sprintf('[%.2f, %.2f, %.2f]', c + [0 0 r]);
            'Wheel lower',             sprintf('[%.2f, %.2f, %.2f]', c - [0 0 r]);
            'Wheel left',              sprintf('[%.2f, %.2f, %.2f]', c - [r 0 0]);
            'Wheel right',             sprintf('[%.2f, %.2f, %.2f]', c + [r 0 0]);
            'Contact patch',           sprintf('[%.2f, %.2f, %.2f]', cp)};
        for i = 1:size(P, 1)
            rows(end+1, :) = {res.point_names{i}, sprintf('[%.2f, %.2f, %.2f]', P(i,1), P(i,2), P(i,3))}; %#ok<AGROW>
        end
        tbl_state.Data = rows;

        c_rows = cell(numel(cc), 4);
        for i = 1:numel(cc)
            if cc(i).collided
                st_str = ['ÜTKÖZÉS: ' strjoin(cc(i).reasons, ', ')];
            else
                st_str = 'OK';
            end
            c_rows(i, :) = {sprintf('Link %d', i), sprintf('%.1f', cc(i).d_motor), sprintf('%.1f', cc(i).d_rim), st_str};
        end
        tbl_coll.Data = c_rows;
    end

    function update_state_tables(iz, ir, P, cc)
        d = @(f) S.(f)(iz, ir) - S.(f)(zw, zs);
        cp = reshape(S.contact_patch(iz, ir, 1, :), 1, 3);
        c = P(spec.wc, :); r = st.wheel_radius;
        rows = {
            'Wheel Travel',            sprintf('%.1f mm', wt(iz));
            'Rack Displacement',       sprintf('%.1f mm', sr(ir));
            'Camber change',           sprintf('%.4f °', d('camber'));
            'Toe change',              sprintf('%.4f °', d('toe'));
            'Mechanical trail change', sprintf('%.4f mm', d('mechanical_trail'));
            'Caster angle change',     sprintf('%.4f °', d('caster'));
            'Scrub radius change',     sprintf('%.4f mm', d('scrub_radius'));
            'KPI change',              sprintf('%.4f °', d('kpi'));
            'Wheel upper',             sprintf('[%.2f, %.2f, %.2f]', c + [0 0 r]);
            'Wheel lower',             sprintf('[%.2f, %.2f, %.2f]', c - [0 0 r]);
            'Wheel left',              sprintf('[%.2f, %.2f, %.2f]', c - [r 0 0]);
            'Wheel right',             sprintf('[%.2f, %.2f, %.2f]', c + [r 0 0]);
            'Contact patch',           sprintf('[%.2f, %.2f, %.2f]', cp)};
        for i = 1:size(P, 1)
            rows(end+1, :) = {res.point_names{i}, sprintf('[%.2f, %.2f, %.2f]', P(i,1), P(i,2), P(i,3))}; %#ok<AGROW>
        end
        tbl_state.Data = rows;

        c_rows = cell(numel(cc), 4);
        for i = 1:numel(cc)
            if cc(i).collided
                st_str = ['ÜTKÖZÉS: ' strjoin(cc(i).reasons, ', ')];
            else
                st_str = 'OK';
            end
            c_rows(i, :) = {sprintf('Link %d', i), sprintf('%.1f', cc(i).d_motor), sprintf('%.1f', cc(i).d_rim), st_str};
        end
        tbl_coll.Data = c_rows;
    end

    function draw_instant_axis(iz, ir, P, n)
        cp  = reshape(S.contact_patch(iz, ir, 1, :), 1, 3);
        fic = reshape(S.front_ic(iz, ir, 1, :), 1, 3);
        sic = reshape(S.side_ic(iz, ir, 1, :), 1, 3);
        ia_p = reshape(S.ia_point(iz, ir, 1, :), 1, 3);
        ia_d = reshape(S.ia_dir(iz, ir, 1, :), 1, 3);
        draw_instant_axis_core(P, n, cp, fic, sic, ia_p, ia_d, wt(iz), sr(ir));
    end

    function draw_instant_axis_interp(wt_q, st_q, P, n)
        % Huzas: a kontaktfolt / IC-k / pillanatnyi tengely interpolalt ertekei.
        cp  = reshape(kt_interp_state(S.contact_patch, Dintp, wt_q, st_q, ro_static), 1, 3);
        fic = reshape(kt_interp_state(S.front_ic,      Dintp, wt_q, st_q, ro_static), 1, 3);
        sic = reshape(kt_interp_state(S.side_ic,       Dintp, wt_q, st_q, ro_static), 1, 3);
        ia_p = reshape(kt_interp_state(S.ia_point,     Dintp, wt_q, st_q, ro_static), 1, 3);
        ia_d = reshape(kt_interp_state(S.ia_dir,       Dintp, wt_q, st_q, ro_static), 1, 3);
        draw_instant_axis_core(P, n, cp, fic, sic, ia_p, ia_d, wt_q, st_q);
    end

    function draw_instant_axis_core(P, n, cp, fic, sic, ia_p, ia_d, wt_label, sr_label)
        ax = sc_ia;
        ax.begin();
        for k2 = 1:numel(spec.ia_lines)
            L = spec.ia_lines(k2);
            kt_gplot3(ax, P(L.idx, 1), P(L.idx, 2), P(L.idx, 3), '-', 'Color', L.color, 'LineWidth', L.width);
        end
        kt_gscatter(ax, P(:, 1), P(:, 2), P(:, 3), 40, [0 0 0]);
        kt_draw_tire(ax, P(spec.wc, :), n, st.wheel_radius, st.rim_diameter, st.tire_width, ...
            st.tire_alpha, st.rim_alpha, 'low');
        kt_gplot3(ax, cp(1), cp(2), cp(3), 'p', 'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'y', 'MarkerSize', 12);
        if norm(fic) >= 1e5, fic = nan(1, 3); end
        kt_gplot3(ax, fic(1), fic(2), fic(3), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 8);
        kt_gtext(ax, fic(1) + 20, fic(2) + 20, fic(3) + 20, 'Front IC', 'Color', 'r', 'FontSize', 10);
        kt_gplot3(ax, [cp(1) fic(1)], [cp(2) fic(2)], [cp(3) fic(3)], 'r--', 'LineWidth', 1);
        if norm(sic) >= 1e5, sic = nan(1, 3); end
        kt_gplot3(ax, sic(1), sic(2), sic(3), 'bo', 'MarkerFaceColor', 'b', 'MarkerSize', 8);
        kt_gtext(ax, sic(1) + 20, sic(2) + 20, sic(3) + 20, 'Side IC', 'Color', 'b', 'FontSize', 10);
        kt_gplot3(ax, [cp(1) sic(1)], [cp(2) sic(2)], [cp(3) sic(3)], 'b--', 'LineWidth', 1);
        pa = nan(1, 3); pb = nan(1, 3);
        if norm(ia_d) > 1e-6 && norm(ia_p) < 1e5
            L_axis = 1500;
            pa = ia_p - L_axis * ia_d; pb = ia_p + L_axis * ia_d;
        end
        kt_gplot3(ax, [pa(1) pb(1)], [pa(2) pb(2)], [pa(3) pb(3)], 'm-.', 'LineWidth', 2);
        ax.finish();
        title(ax_ia, sprintf('Pillanatnyi forgástengely | Wheel Travel: %.1f mm | Rack: %.1f mm', wt_label, sr_label));
    end
end

function build_corner_and_report_tab(tab, res, has_right)
    g = uigridlayout(tab, [1, 2]);
    g.ColumnWidth = {'1.4x', '1x'};
    g.Padding = [10 10 10 10]; g.ColumnSpacing = 10;

    pnl_c = uipanel(g, 'Title', 'Sarokérték táblázatok (Berugózás / Kirugózás × Kormányzás)', 'FontWeight', 'bold');
    pnl_c.Layout.Row = 1; pnl_c.Layout.Column = 1;
    gc = uigridlayout(pnl_c, [2, 1]); gc.RowHeight = {36, '1x'}; gc.Padding = [6 6 6 6];

    gbar = uigridlayout(gc, [1, 4]);
    gbar.Layout.Row = 1; gbar.Layout.Column = 1;
    gbar.ColumnWidth = {90, 180, 70, 120}; gbar.Padding = [0 0 0 0];
    uilabel(gbar, 'Text', 'Paraméter:', 'FontWeight', 'bold');
    corners_L = res.tables.corner_L;
    dd_p = uidropdown(gbar, 'Items', {corners_L.name}, 'Value', corners_L(1).name);
    uilabel(gbar, 'Text', 'Oldal:', 'FontWeight', 'bold');
    if has_right
        dd_s = uidropdown(gbar, 'Items', {'Bal (L)', 'Jobb (R)'}, 'Value', 'Bal (L)');
    else
        dd_s = uidropdown(gbar, 'Items', {'Bal (L)'}, 'Value', 'Bal (L)', 'Enable', 'off');
    end

    tbl_c = uitable(gc, 'ColumnName', corners_L(1).cols, 'RowName', corners_L(1).rows, 'FontSize', 13);
    tbl_c.Layout.Row = 2; tbl_c.Layout.Column = 1;

    dd_p.ValueChangedFcn = @(~, ~) refresh_c();
    dd_s.ValueChangedFcn = @(~, ~) refresh_c();
    refresh_c();

    pnl_r = uipanel(g, 'Title', 'Szimulációs diagnosztika és riportok', 'FontWeight', 'bold');
    pnl_r.Layout.Row = 1; pnl_r.Layout.Column = 2;
    gr = uigridlayout(pnl_r, [1, 1]); gr.Padding = [6 6 6 6];
    lines = {};
    if isfield(res, 'reports') && isstruct(res.reports)
        rep = res.reports;
        if isfield(rep, 'static_residual')
            lines{end+1} = sprintf('Statikus residual norma: %.3e', rep.static_residual);
        end
        if isfield(rep, 'static_residual_L')
            lines{end+1} = sprintf('Statikus residual norma (L / R): %.3e / %.3e', rep.static_residual_L, rep.static_residual_R);
        end
        if isfield(rep, 'static_summary')
            lines{end+1} = rep.static_summary;
        end
        if isfield(rep, 'arb_report') && isstruct(rep.arb_report)
            lines{end+1} = rep.arb_report.summary;
        end
        if isfield(rep, 'rc_diag') && isfield(rep.rc_diag, 'RC')
            dg = rep.rc_diag;
            lines{end+1} = '--- 3D Roll Center Diagnosztika (Statikus) ---';
            lines{end+1} = sprintf('Left Plane Normal (N_L) : [%.6f, %.6f, %.6f]', dg.N_L);
            lines{end+1} = sprintf('Right Plane Normal (N_R): [%.6f, %.6f, %.6f]', dg.N_R);
            lines{end+1} = sprintf('Intersect Line Dir (d)  : [%.6f, %.6f, %.6f]', dg.d);
            lines{end+1} = sprintf('Point on Line (P0)      : [%.3f, %.3f, %.3f]', dg.P0);
            lines{end+1} = sprintf('Vertical Plane (x_RC)   : %.3f', dg.x_RC);
            lines{end+1} = sprintf('Kinematic Roll Center   : [%.3f, %.3f, %.3f]', dg.RC);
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
        if strcmp(dd_s.Value, 'Jobb (R)') && has_right
            clist = res.tables.corner_R;
        else
            clist = res.tables.corner_L;
        end
        idx = find(strcmp({clist.name}, dd_p.Value), 1);
        if ~isempty(idx)
            tbl_c.Data = round(clist(idx).values, 4);
        end
    end
end
