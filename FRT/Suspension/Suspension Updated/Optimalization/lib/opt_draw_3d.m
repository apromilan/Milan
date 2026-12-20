function opt_draw_3d(target, stL, stR, rkL, rkR, arb_state, rc_pt, model_type, settings, title_str, vis)
%OPT_DRAW_3D Teljes tengely (Bal + Jobb oldal) 3D rajza a KinematicTools megjelenitesevel.
%   target: kt_scene (gyors, villogasmentes frissites) vagy uiaxes (egyszeri rajz).
%   vis (opcionalis): show_front_ic (false), show_side_ic (false), show_coords (true).

    if nargin < 11 || isempty(vis), vis = struct(); end
    show_cp  = isfield(vis, 'show_cp')       && vis.show_cp;
    show_rc  = isfield(vis, 'show_rc')       && vis.show_rc;
    show_fic = isfield(vis, 'show_front_ic') && vis.show_front_ic;
    show_sic = isfield(vis, 'show_side_ic')  && vis.show_side_ic;
    show_crd = ~isfield(vis, 'show_coords')   || vis.show_coords;

    is_scene = isa(target, 'kt_scene');
    if is_scene
        sc = target;
        ax = sc.ax;
        sc.begin();
    else
        ax = target;
        sc = ax;
        had_children = ~isempty(ax.Children);
        if had_children
            [cur_az, cur_el] = view(ax);
        else
            cur_az = 120; cur_el = 22;
        end
        cla(ax);
        hold(ax, 'on');
        grid(ax, 'on');
        axis(ax, 'equal');
        xlabel(ax, 'X [mm]'); ylabel(ax, 'Y [mm]'); zlabel(ax, 'Z [mm]');
    end

    if isempty(stL) || ~stL.ok
        if is_scene, sc.finish(); end
        return;
    end

    use_kt = exist('kt_draw_tire_simple', 'file') == 2 && exist('kt_gplot3', 'file') == 2;

    if nargin < 3 || isempty(stR) || ~stR.ok
        stR = stL;
        stR.C_cur(:,2) = -stL.C_cur(:,2);
        stR.K_cur(:,2) = -stL.K_cur(:,2);
        stR.WC(2)      = -stL.WC(2);
        stR.CP(2)      = -stL.CP(2);
        if isfield(stL, 'front_ic') && numel(stL.front_ic) == 3
            stR.front_ic = [stL.front_ic(1), -stL.front_ic(2), stL.front_ic(3)];
        end
        if isfield(stL, 'side_ic') && numel(stL.side_ic) == 3
            stR.side_ic = [stL.side_ic(1), -stL.side_ic(2), stL.side_ic(3)];
        end
        stR.R          = diag([1 -1 1]) * stL.R * diag([1 -1 1]);
    end

    sides = {stL, stR};
    rks   = {rkL, rkR};
    side_tag = {'L', 'R'};
    side_hu  = {'Bal', 'Jobb'};
    coll_pairs = {};
    rod_col = [0.2 0.6 1.0];
    use_rod = exist('kt_draw_rod', 'file') == 2 && exist('kt_draw_tire', 'file') == 2;
    has_seg = exist('kt_segment_distance', 'file') == 2 && exist('kt_segment_cylinder_distance', 'file') == 2 && exist('kt_segment_rim_distance', 'file') == 2;
    for s_idx = 1:2
        st = sides{s_idx};
        rk = rks{s_idx};
        C  = st.C_cur;
        K  = st.K_cur;
        WC = st.WC;
        n_vec = (st.R * [0; 1; 0]);
        if s_idx == 2, n_vec = (st.R * [0; -1; 0]); end
        n_vec = n_vec / max(norm(n_vec), 1e-12);

        % --- Fő rudak 3D hengerként + összeérés-színezés (kék -> piros) ---
        pm = '';
        if isfield(settings, 'PushrodMount') && ~isempty(settings.PushrodMount)
            pm = lower(strrep(strtrim(char(string(settings.PushrodMount))), ' ', ''));
        end
        r_u = 10; if isfield(settings, 'RodDiamUpper'),   r_u = settings.RodDiamUpper / 2; end
        r_l = 10; if isfield(settings, 'RodDiamLower'),   r_l = settings.RodDiamLower / 2; end
        r_t = 6;  if isfield(settings, 'RodDiamTie'),     r_t = settings.RodDiamTie / 2; end
        r_p = 8;  if isfield(settings, 'RodDiamPushrod'), r_p = settings.RodDiamPushrod / 2; end
        if strcmpi(model_type, 'DAA')
            C_main = [C(1,:); C(2,:); C(3,:); C(4,:); C(5,:)];
            K_main = [K(1,:); K(1,:); K(2,:); K(2,:); K(3,:)];
            r_main = [r_u, r_u, r_l, r_l, r_t];
            rod_names = {'UCA első', 'UCA hátsó', 'LCA első', 'LCA hátsó', 'Tie rod'};
            skip_p = [1 2; 3 4];
            if any(strcmp(pm, {'', 'upper', 'upperarm', 'upper_arm', 'uca', 'felso', 'felső'}))
                skip_p = [skip_p; 1 6; 2 6];
            elseif any(strcmp(pm, {'lower', 'lowerarm', 'lower_arm', 'lca', 'also', 'alsó'}))
                skip_p = [skip_p; 3 6; 4 6];
            end
        else
            C_main = C(1:5, :);
            K_main = K(1:5, :);
            r_main = [r_u, r_u, r_l, r_l, r_t];
            rod_names = {'Link 1', 'Link 2', 'Link 3', 'Link 4', 'Tie rod'};
            skip_p = zeros(0, 2);
            if ~isempty(pm) && ~strcmp(pm, 'upright')
                pl = sscanf(pm, 'link%d');
                if ~isempty(pl) && pl >= 1 && pl <= 5
                    skip_p = [pl, 6];
                end
            end
        end
        if ~isempty(rk)
            C_main = [C_main; rk.P9]; %#ok<AGROW>
            K_main = [K_main; rk.P10]; %#ok<AGROW>
            r_main = [r_main, r_p]; %#ok<AGROW>
            rod_names{end+1} = 'Pushrod'; %#ok<AGROW>
        end
        n_m = size(C_main, 1);
        coll_flag = false(1, n_m);
        if has_seg
            min_clr = 3;     if isfield(settings, 'MinClearance'),   min_clr = settings.MinClearance; end
            mot_r   = 48;    if isfield(settings, 'MotorRadius'),    mot_r   = settings.MotorRadius; end
            mot_l   = 160.2; if isfield(settings, 'MotorLength'),    mot_l   = settings.MotorLength; end
            mot_off = -63.4; if isfield(settings, 'MotorOffset'),    mot_off = settings.MotorOffset; end
            rim_in  = 119;   if isfield(settings, 'RimInnerRadius'), rim_in  = settings.RimInnerRadius; end
            rim_out = 124.5; if isfield(settings, 'RimOuterRadius'), rim_out = settings.RimOuterRadius; end
            rim_w   = 195;   if isfield(settings, 'RimWidth'),       rim_w   = settings.RimWidth; end
            rim_off = 0;     if isfield(settings, 'RimOffset'),      rim_off = settings.RimOffset; end
            mot_c = WC(:) + mot_off * n_vec(:);
            rim_c = WC(:) + rim_off * n_vec(:);
            for i = 1:n_m
                for j = i+1:n_m
                    if ~isempty(skip_p) && any(skip_p(:,1) == i & skip_p(:,2) == j), continue; end
                    d_rr = kt_segment_distance(C_main(i,:), K_main(i,:), C_main(j,:), K_main(j,:));
                    if d_rr < (r_main(i) + r_main(j) + min_clr)
                        coll_flag(i) = true; coll_flag(j) = true;
                        coll_pairs{end+1} = sprintf('[%s] %s <-> %s (d=%.3f mm)', side_hu{s_idx}, rod_names{i}, rod_names{j}, d_rr); %#ok<AGROW>
                    end
                end
                d_mot = kt_segment_cylinder_distance(C_main(i,:), K_main(i,:), mot_c, n_vec(:), mot_r, mot_l);
                if d_mot < (r_main(i) + min_clr)
                    coll_flag(i) = true;
                    coll_pairs{end+1} = sprintf('[%s] %s <-> Motor (d=%.3f mm)', side_hu{s_idx}, rod_names{i}, d_mot); %#ok<AGROW>
                end
                d_rim = kt_segment_rim_distance(C_main(i,:), K_main(i,:), rim_c, n_vec(:), rim_in, rim_out, rim_w);
                if d_rim < (r_main(i) + min_clr)
                    coll_flag(i) = true;
                    coll_pairs{end+1} = sprintf('[%s] %s <-> Felni (d=%.3f mm)', side_hu{s_idx}, rod_names{i}, d_rim); %#ok<AGROW>
                end
            end
        end
        for i = 1:n_m
            col = rod_col; if coll_flag(i), col = [1 0 0]; end
            if use_rod
                kt_draw_rod(sc, C_main(i,:), K_main(i,:), r_main(i), col, 0.95);
            else
                draw_line(sc, use_kt, [C_main(i,1) K_main(i,1)], [C_main(i,2) K_main(i,2)], [C_main(i,3) K_main(i,3)], '-', 'Color', col, 'LineWidth', 3);
            end
        end

        % --- Upright & Rocker 3D rudak (kék) ---
        if strcmpi(model_type, 'DAA')
            up_pairs = [1 2; 1 3; 2 3];
        else
            up_pairs = [1 2; 2 3; 3 4; 4 5; 5 1];
        end
        for q = 1:size(up_pairs, 1)
            p1 = K(up_pairs(q,1), :); p2 = K(up_pairs(q,2), :);
            if use_rod
                kt_draw_rod(sc, p1, p2, 4, rod_col, 0.95);
            else
                draw_line(sc, use_kt, [p1(1) p2(1)], [p1(2) p2(2)], [p1(3) p2(3)], '-', 'Color', rod_col, 'LineWidth', 2);
            end
        end
        if ~isempty(rk) && use_rod
            kt_draw_rod(sc, rk.A, rk.C, 4, rod_col, 0.95);
            kt_draw_rod(sc, rk.C, rk.P9, 4, rod_col, 0.95);
            kt_draw_rod(sc, rk.C, rk.P13, 4, rod_col, 0.95);
            kt_draw_rod(sc, rk.P13, rk.P14, 5, rod_col, 0.95);
            if ~isempty(arb_state)
                if s_idx == 1, D_pt = arb_state.DL; else, D_pt = arb_state.DR; end
                kt_draw_rod(sc, rk.C, D_pt, 4, rod_col, 0.95);
            end
        end
        all_j = [C; K];
        draw_line(sc, use_kt, all_j(:,1), all_j(:,2), all_j(:,3), 'o', 'MarkerSize', 5, ...
            'MarkerFaceColor', [1 0.85 0.1], 'MarkerEdgeColor', 'k', 'LineStyle', 'none');

        % --- Kerékagymotor henger ---
        if exist('kt_draw_cylinder', 'file') == 2
            mot_r_d = 48;    if isfield(settings, 'MotorRadius'), mot_r_d = settings.MotorRadius; end
            mot_l_d = 160.2; if isfield(settings, 'MotorLength'), mot_l_d = settings.MotorLength; end
            mot_o_d = -63.4; if isfield(settings, 'MotorOffset'), mot_o_d = settings.MotorOffset; end
            mot_a_d = 1.0;   if isfield(settings, 'MotorAlpha'),  mot_a_d = settings.MotorAlpha; end
            kt_draw_cylinder(sc, WC(:) + mot_o_d * n_vec(:), n_vec(:), mot_r_d, mot_l_d, [0.4 0.4 0.4], mot_a_d);
        end

        % --- Kerek + gumi + felni (Full Vehicle 3D tire) ---
        if use_rod
            kt_draw_tire(sc, WC, n_vec, settings.WheelRadius, settings.RimDiameter, settings.TireWidth, settings.TireAlpha, settings.RimAlpha, 'low');
        elseif use_kt
            kt_draw_tire_simple(sc, WC, n_vec, settings.WheelRadius, settings.TireWidth, settings.TireAlpha, settings.RimDiameter);
        end

        % --- Kontaktfolt ---
        cp = st.CP;
        if show_cp
            draw_line(sc, use_kt, cp(1), cp(2), cp(3), 'p', 'MarkerEdgeColor', 'k', 'MarkerFaceColor', [1 0.85 0.1], 'MarkerSize', 12, 'LineStyle', 'none');
            if show_crd && all(isfinite(cp))
                draw_text(sc, use_kt, cp(1) + 12, cp(2) + 12, cp(3) + 12, ...
                    sprintf('%s CP (%.3f, %.3f, %.3f)', side_tag{s_idx}, cp(1), cp(2), cp(3)), ...
                    'Color', [0.45 0.30 0.0], 'FontSize', 9, 'FontWeight', 'bold');
            end
        end

        % --- Front IC / Side IC (valaszthato) ---
        if show_fic && isfield(st, 'front_ic') && numel(st.front_ic) == 3
            lbl = ''; if show_crd, lbl = [side_tag{s_idx} ' Front IC']; end
            draw_ic(sc, use_kt, cp, st.front_ic, [0.85 0.1 0.1], lbl);
        end
        if show_sic && isfield(st, 'side_ic') && numel(st.side_ic) == 3
            lbl = ''; if show_crd, lbl = [side_tag{s_idx} ' Side IC']; end
            draw_ic(sc, use_kt, cp, st.side_ic, [0.05 0.35 0.85], lbl);
        end
    end

    % --- ARB (3D kék rudak) ---
    if ~isempty(arb_state) && use_rod
        Parb = [arb_state.DL; arb_state.BL; arb_state.TL; arb_state.DR; arb_state.BR; arb_state.TR];
        kt_draw_rod(sc, Parb(1,:), Parb(2,:), 3, rod_col, 0.95);
        kt_draw_rod(sc, Parb(4,:), Parb(5,:), 3, rod_col, 0.95);
        kt_draw_rod(sc, Parb(2,:), Parb(3,:), 4, rod_col, 0.95);
        kt_draw_rod(sc, Parb(5,:), Parb(6,:), 4, rod_col, 0.95);
        kt_draw_rod(sc, Parb(3,:), Parb(6,:), 5, rod_col, 0.95);
        draw_line(sc, use_kt, Parb(:,1), Parb(:,2), Parb(:,3), 'o', 'MarkerSize', 5, ...
            'MarkerFaceColor', [1 0.85 0.1], 'MarkerEdgeColor', 'k', 'LineStyle', 'none');
    elseif ~isempty(arb_state) && use_kt
        Parb = [arb_state.DL; arb_state.BL; arb_state.TL; arb_state.DR; arb_state.BR; arb_state.TR];
        kt_draw_arb(sc, Parb);
    end

    % --- Roll Center ---
    if show_rc && nargin >= 7 && ~isempty(rc_pt) && all(isfinite(rc_pt))
        draw_line(sc, use_kt, rc_pt(1), rc_pt(2), rc_pt(3), 'p', 'MarkerFaceColor', 'm', 'MarkerEdgeColor', 'k', 'MarkerSize', 16);
        draw_line(sc, use_kt, [rc_pt(1) rc_pt(1)], [rc_pt(2) rc_pt(2)], [0 rc_pt(3)], 'm--', 'LineWidth', 1.5);
        if show_crd
            draw_text(sc, use_kt, rc_pt(1) + 12, rc_pt(2) + 12, rc_pt(3) + 18, ...
                sprintf('RC (%.3f, %.3f, %.3f)', rc_pt(1), rc_pt(2), rc_pt(3)), ...
                'Color', [0.65 0.0 0.65], 'FontSize', 10, 'FontWeight', 'bold');
        end
    end

    if is_scene
        sc.finish();
        if nargin >= 10 && ~isempty(title_str)
            ax.Title.String = title_str;
        end
    else
        x0 = stL.WC(1); y_lim = max(abs(stL.WC(2)), 650) + settings.TireWidth;
        [Xf, Yf] = meshgrid(linspace(x0 - 450, x0 + 450, 8), linspace(-y_lim, y_lim, 8));
        surf(ax, Xf, Yf, zeros(size(Xf)), 'FaceColor', [0.85 0.88 0.94], 'EdgeColor', 'none', 'FaceAlpha', 0.30, ...
            'HandleVisibility', 'off', 'PickableParts', 'none');
        if nargin >= 10 && ~isempty(title_str)
            title(ax, title_str, 'FontWeight', 'bold');
        end
        opt_setup_3d_view(ax, [cur_az, cur_el]);
    end
    if isempty(coll_pairs)
        subtitle(ax, '');
    else
        subtitle(ax, ['ÜTKÖZÉS: ' strjoin(coll_pairs, ' | ')], 'Color', [0.85 0 0], 'FontWeight', 'bold', 'FontSize', 10);
    end
end

function draw_line(sc, use_kt, x, y, z, varargin)
    if use_kt
        kt_gplot3(sc, x, y, z, varargin{:});
    else
        plot3(sc, x, y, z, varargin{:});
    end
end

function draw_text(sc, use_kt, x, y, z, str, varargin)
    if use_kt && exist('kt_gtext', 'file') == 2
        kt_gtext(sc, x, y, z, str, varargin{:});
    else
        text(sc, x, y, z, str, varargin{:});
    end
end

function draw_ic(sc, use_kt, cp, ic, col, lbl)
    if use_kt && exist('kt_draw_ic_line', 'file') == 2
        kt_draw_ic_line(sc, cp, ic, col, lbl);
        return;
    end
    cp = cp(:)'; ic = ic(:)';
    if ~all(isfinite(cp)) || ~all(isfinite(ic)), return; end
    d = norm(ic - cp);
    if d > 1e4
        e = cp + ((ic - cp) / max(d, 1e-12)) * 2500;
        icm = nan(1, 3);
        txt_pos = e;
        txt_str = sprintf(' %s (\\infty)', lbl);
    else
        e = ic;
        icm = ic;
        txt_pos = ic;
        txt_str = sprintf(' %s\n (%.3f, %.3f, %.3f)', lbl, ic(1), ic(2), ic(3));
    end
    draw_line(sc, use_kt, [cp(1) e(1)], [cp(2) e(2)], [cp(3) e(3)], '--', 'Color', col, 'LineWidth', 1.5);
    draw_line(sc, use_kt, icm(1), icm(2), icm(3), 'o', 'MarkerFaceColor', col, 'MarkerEdgeColor', 'k', 'MarkerSize', 7, 'Color', col);
    if ~isempty(lbl)
        draw_text(sc, use_kt, txt_pos(1), txt_pos(2), txt_pos(3), txt_str, 'Color', col, 'FontSize', 9, 'FontWeight', 'bold');
    end
end
