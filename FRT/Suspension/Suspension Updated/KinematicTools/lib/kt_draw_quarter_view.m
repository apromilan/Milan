function cc = kt_draw_quarter_view(ax, P, unit_normal, res, lim, vis)
%KT_DRAW_QUARTER_VIEW Negyedauto 3D rajz egy nezetben: rudak osszeeres-szinezessel,
%   motor- es felnihenger, rocker/damper rudak, kerek, talaj (csendes, visszaadja cc-t).
%   ax lehet uiaxes (teljes ujrarajzolas) vagy kt_scene (gyors frissites; a talajt
%   es a fenyeket ilyenkor a hivo hozza letre egyszer).
%   vis (opcionalis struktura): show_front_ic, show_side_ic, show_coords, fic, sic, rc.

    if nargin < 6 || isempty(vis), vis = struct(); end
    show_fic = isfield(vis, 'show_front_ic') && vis.show_front_ic;
    show_sic = isfield(vis, 'show_side_ic')  && vis.show_side_ic;
    show_cp  = isfield(vis, 'show_cp')       && vis.show_cp;
    show_rc  = isfield(vis, 'show_rc')       && vis.show_rc;
    show_crd = ~isfield(vis, 'show_coords')   || vis.show_coords;

    st = res.settings; spec = res.draw; coll = st.collision;
    if ~isa(ax, 'kt_scene')
        cla(ax);
        hold(ax, 'on');
        [X, Y] = meshgrid(linspace(lim.floor_x(1), lim.floor_x(2), 30), linspace(lim.floor_y(1), lim.floor_y(2), 30));
        h_floor = surf(ax, X, Y, zeros(size(X)), 'FaceColor', [0.92 0.94 0.98], 'EdgeColor', 'none', ...
            'FaceAlpha', 0.45, 'FaceLighting', 'gouraud');
        set(h_floor, 'HandleVisibility', 'off');
        light('Parent', ax, 'Position', [1 1 1], 'Style', 'infinite');
        light('Parent', ax, 'Position', [-1 -1 1], 'Style', 'infinite');
    end

    n = unit_normal(:) / norm(unit_normal);
    WC = P(spec.wc, :);
    cp = kt_contact_patch(WC, n);
    kt_gplot3(ax, P(:,1), P(:,2), P(:,3), 'o', 'MarkerFaceColor', [1 0.85 0.1], 'MarkerEdgeColor', 'k', 'MarkerSize', 5, 'LineStyle', 'none');
    if show_cp
        kt_gplot3(ax, cp(1), cp(2), cp(3), 'p', 'MarkerEdgeColor', 'k', 'MarkerFaceColor', [1 0.85 0.1], 'MarkerSize', 12, 'LineStyle', 'none');
        if show_crd && all(isfinite(cp))
            kt_gtext(ax, cp(1) + 12, cp(2) + 12, cp(3) + 12, ...
                sprintf('CP (%.3f, %.3f, %.3f)', cp(1), cp(2), cp(3)), ...
                'Color', [0.45 0.30 0.0], 'FontSize', 9, 'FontWeight', 'bold');
        end
    end
    mot_a = 1.0; if isfield(st, 'motor_alpha'), mot_a = st.motor_alpha; end
    kt_draw_cylinder(ax, WC(:) + coll.motor_y_offset * n, n, coll.motor_radius, coll.motor_length, [0.4 0.4 0.4], mot_a);
    kt_draw_cylinder(ax, WC(:) + coll.rim_y_offset * n, n, coll.rim_inner_radius, coll.rim_width, [0.7 0.7 0.7], 0.4);

    rod_col = [0.2 0.6 1.0];
    cc = kt_collision_check(P, n, spec, coll);
    for i = 1:numel(cc)
        col = rod_col;
        if cc(i).collided
            col = [1 0 0];
        end
        kt_draw_rod(ax, cc(i).C, cc(i).K, cc(i).radius, col, 0.95);
    end

    for k = 1:numel(spec.extra_rods)
        e = spec.extra_rods(k);
        if max(e.i, e.j) <= size(P, 1)
            kt_draw_rod(ax, P(e.i, :), P(e.j, :), e.radius, rod_col, 0.95);
        end
    end

    kt_draw_tire(ax, WC, n, st.wheel_radius, st.rim_diameter, st.tire_width, st.tire_alpha, st.rim_alpha, 'low');

    if show_fic && isfield(vis, 'fic') && ~isempty(vis.fic)
        lbl = ''; if show_crd, lbl = 'Front IC'; end
        kt_draw_ic_line(ax, cp, vis.fic, [0.85 0.1 0.1], lbl);
    end
    if show_rc && isfield(vis, 'rc') && ~isempty(vis.rc) && all(isfinite(vis.rc))
        rc = vis.rc(:)';
        kt_gplot3(ax, rc(1), rc(2), rc(3), 'p', 'MarkerFaceColor', 'm', 'MarkerEdgeColor', 'k', 'MarkerSize', 14);
        kt_gplot3(ax, [rc(1) rc(1)], [rc(2) rc(2)], [0 rc(3)], 'm--', 'LineWidth', 1.3);
        if show_crd
            kt_gtext(ax, rc(1) + 12, rc(2) + 12, rc(3) + 12, ...
                sprintf('RC (%.3f, %.3f, %.3f)', rc(1), rc(2), rc(3)), ...
                'Color', [0.65 0.0 0.65], 'FontSize', 9, 'FontWeight', 'bold');
        end
    end
    if show_sic && isfield(vis, 'sic') && ~isempty(vis.sic)
        lbl = ''; if show_crd, lbl = 'Side IC'; end
        kt_draw_ic_line(ax, cp, vis.sic, [0.05 0.35 0.85], lbl);
    end
end
