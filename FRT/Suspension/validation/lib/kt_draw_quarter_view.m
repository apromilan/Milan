function cc = kt_draw_quarter_view(ax, P, unit_normal, res, lim)
%KT_DRAW_QUARTER_VIEW Negyedauto 3D rajz egy nezetben: rudak osszeeres-szinezessel,
%   motor- es felnihenger, rocker/damper rudak, kerek, talaj (csendes, visszaadja cc-t).
%   ax lehet uiaxes (teljes ujrarajzolas) vagy kt_scene (gyors frissites; a talajt
%   es a fenyeket ilyenkor a hivo hozza letre egyszer).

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
    kt_gplot3(ax, P(:,1), P(:,2), P(:,3), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 5, 'LineStyle', 'none');
    kt_gplot3(ax, cp(1), cp(2), cp(3), 'p', 'MarkerEdgeColor', 'k', 'MarkerFaceColor', 'y', 'MarkerSize', 12, 'LineStyle', 'none');
    kt_draw_cylinder(ax, WC(:) + coll.motor_y_offset * n, n, coll.motor_radius, coll.motor_length, [0.4 0.4 0.4], 0.6);
    kt_draw_cylinder(ax, WC(:) + coll.rim_y_offset * n, n, coll.rim_inner_radius, coll.rim_width, [0.7 0.7 0.7], 0.4);

    cc = kt_collision_check(P, n, spec, coll);
    for i = 1:numel(cc)
        col = [0.2 0.6 1.0];
        if cc(i).collided
            col = [1 0 0];
        end
        kt_draw_rod(ax, cc(i).C, cc(i).K, cc(i).radius, col, 1.0);
    end

    for k = 1:numel(spec.extra_rods)
        e = spec.extra_rods(k);
        if max(e.i, e.j) <= size(P, 1)
            kt_draw_rod(ax, P(e.i, :), P(e.j, :), e.radius, e.color, e.alpha);
        end
    end

    kt_draw_tire(ax, WC, n, st.wheel_radius, st.rim_diameter, st.tire_width, st.tire_alpha, st.rim_alpha, 'high');
end
